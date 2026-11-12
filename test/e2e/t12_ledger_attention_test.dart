/// T12 — Ledger statement generation and billing-attention decisions
/// (the data that drives unpaid-bill notifications). Runs through the real
/// providers so stream dependencies behave exactly like the app.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/application/providers/billing_cycle_providers.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/billing_status.dart';
import 'package:rent_khata/domain/entities/ledger.dart';
import 'package:rent_khata/services/billing_cycle_service.dart';
import 'package:rent_khata/services/ledger_service.dart';
import 'package:rent_khata/domain/entities/payment.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  group('T12: ledger statement generation', () {
    test('entries, running balance, and totals are internally consistent',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'Ledger H');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1201',
      );
      final tenantId = await app.tenantRepo.createTenant(
        name: 'Ledger Tenant',
        phone: '9876500000',
      );
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 10000,
      );

      final rentBill = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 10000,
        dueDate: DateTime(2026, 1, 10),
      );
      await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.electricity,
        billingMonth: 1,
        billingYear: 2026,
        amount: 500,
      );
      final voidBillId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.other,
        billingMonth: 1,
        billingYear: 2026,
        amount: 999,
      );
      await app.billingRepo.voidBill(voidBillId, 'test void');

      await app.billingRepo.recordPayment(
        billId: rentBill,
        amount: 4000,
        paymentMode: PaymentMode.upi,
        paymentDate: DateTime(2026, 1, 8),
      );

      final sub = app.container.listen(ledgerStatementProvider(occupancyId), (_, __) {});
      addTearDown(sub.close);
      final statement =
          (await app.container.read(ledgerStatementProvider(occupancyId).future))!;

      // Voided bill contributes nothing.
      expect(statement.totalBilled, 10500,
          reason: 'voided bill (999) must be excluded from the ledger');
      expect(statement.totalPaid, 4000);
      expect(statement.currentBalance, 6500);

      // Chronological ordering with a correct running balance.
      DateTime? previous;
      for (final entry in statement.entries) {
        if (previous != null) {
          expect(
            entry.date.isBefore(previous),
            isFalse,
            reason: 'ledger entries must be chronological',
          );
        }
        previous = entry.date;
      }
      final last = statement.entries.last;
      expect(last.balance, statement.currentBalance,
          reason: 'final running balance must equal currentBalance');

      // The balance math must reconcile line by line.
      var recomputed = 0.0;
      for (final entry in statement.entries) {
        recomputed += entry.debit - entry.credit;
        expect(entry.balance, recomputed);
      }

      // Bill and payment entries are all present.
      expect(
        statement.entries.where((e) => e.type == LedgerEntryType.billGenerated),
        hasLength(2),
      );
      expect(
        statement.entries.where((e) => e.type == LedgerEntryType.paymentReceived),
        hasLength(1),
      );

      // Statement header data.
      expect(statement.tenantName, 'Ledger Tenant');
      expect(statement.roomNumber, '1201');
    });

    test('statement survives an occupancy with no bills at all', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1202',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Fresh Tenant');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 11, 1),
        agreedRent: 8000,
      );

      final sub = app.container.listen(ledgerStatementProvider(occupancyId), (_, __) {});
      addTearDown(sub.close);
      final statement =
          await app.container.read(ledgerStatementProvider(occupancyId).future);

      expect(statement, isNotNull);
      expect(statement!.entries, isEmpty);
      expect(statement.totalBilled, 0);
      expect(statement.currentBalance, 0);
    });
  });

  group('T12: billing attention decisions (feeds notifications)', () {
    test('ended unbilled cycle shows as overdue; current cycle not overdue',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1203',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Overdue Guy');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        // ~2 months back: cycle 0 has ended, current cycle is running.
        moveInDate: DateTime.now().subtract(const Duration(days: 55)),
        agreedRent: 5000,
      );
      // No bills created → attention list must flag.

      final sub = app.container.listen(billingAttentionListProvider, (_, __) {});
      addTearDown(sub.close);
      final attention =
          await app.container.read(billingAttentionListProvider.future);

      expect(attention, isNotEmpty);
      expect(
        attention.any((i) => i.status == BillingCycleStatus.overdue),
        isTrue,
        reason: 'a cycle that ended without a bill is overdue — this is '
            'what the reminder system acts on',
      );
      expect(
        attention.where((i) => i.occupancyId == occupancyId),
        isNotEmpty,
      );
    });

    test('a bill covering the ended cycle removes it from attention',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1204',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Diligent');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime.now().subtract(const Duration(days: 55)),
        agreedRent: 5000,
      );

      // Cycle 0 = moveIn .. moveIn+1month-1day. Cover it with a bill.
      final cycle0 = BillingCycleService.getCycleByNumber(
        DateTime.now().subtract(const Duration(days: 55)),
        0,
      );
      await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: cycle0.start.month,
        billingYear: cycle0.start.year,
        amount: 5000,
        periodStartDate: cycle0.start,
        periodEndDate: cycle0.end,
      );

      final sub = app.container.listen(billingAttentionListProvider, (_, __) {});
      addTearDown(sub.close);
      final attention =
          await app.container.read(billingAttentionListProvider.future);

      // Filter to RENT: electricity also has date-to-date enabled by
      // default and its cycles are legitimately unbilled here.
      expect(
        attention
            .where((i) => i.occupancyId == occupancyId)
            .where((i) => i.billType == BillType.rent)
            .where((i) => i.status == BillingCycleStatus.overdue),
        isEmpty,
        reason: 'the billed rent cycle must no longer be flagged overdue',
      );
    });
  });
}
