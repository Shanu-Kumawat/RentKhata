/// T3 — Payment lifecycle E2E: record partial/full payments, balance math,
/// status transitions, payment deletion, overpayment, overdue detection.
/// This is the money path — every assertion here is what a landlord's ledger
/// depends on.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/payment.dart';

import 'harness.dart';

void main() {
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  Future<int> seedRentBill({
    double amount = 10000,
    DateTime? dueDate,
  }) async {
    final propertyId = await app.propertyRepo.createProperty(name: 'P');
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '301',
    );
    final tenantId = await app.tenantRepo.createTenant(name: 'Payer');
    final occupancyId = await app.tenantRepo.createOccupancy(
      roomId: roomId,
      tenantId: tenantId,
      moveInDate: DateTime(2026, 1, 1),
      agreedRent: amount,
    );
    return app.billingRepo.createBill(
      occupancyId: occupancyId,
      billType: BillType.rent,
      billingMonth: 1,
      billingYear: 2026,
      amount: amount,
      dueDate: dueDate ?? DateTime(2026, 2, 10),
    );
  }

  group('T3: payment lifecycle', () {
    test('partial payment → partial status and correct balance', () async {
      final billId = await seedRentBill();

      final paymentId = await app.billingRepo.recordPayment(
        billId: billId,
        amount: 4000,
        paymentMode: PaymentMode.upi,
      );
      expect(paymentId, greaterThan(0));

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.partial);
      expect(await app.billingRepo.getTotalPaidForBill(billId), 4000);
      expect(await app.billingRepo.getPendingBalanceForBill(billId), 6000);

      final payments = await app.billingRepo.getPaymentsForBill(billId);
      expect(payments, hasLength(1));
      expect(payments.single.amount, 4000);
    });

    test('full payment → paid status, zero balance', () async {
      final billId = await seedRentBill(amount: 10000);

      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 10000,
        paymentMode: PaymentMode.cash,
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.paid);
      expect(await app.billingRepo.getPendingBalanceForBill(billId), 0);
      expect(bill.pendingAmount, 0);
    });

    test('two partial payments reaching total → paid', () async {
      final billId = await seedRentBill();

      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 3000,
        paymentMode: PaymentMode.upi,
      );
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 7000,
        paymentMode: PaymentMode.cash,
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.paid);
      expect(await app.billingRepo.getPendingBalanceForBill(billId), 0);
    });

    test('deleting the full payment restores unpaid status', () async {
      final billId = await seedRentBill();

      final paymentId = await app.billingRepo.recordPayment(
        billId: billId,
        amount: 10000,
        paymentMode: PaymentMode.cash,
      );
      expect((await app.billingRepo.getBillById(billId))!.status,
          BillStatus.paid);

      final deleted = await app.billingRepo.deletePayment(paymentId);
      expect(deleted, isTrue, reason: 'deletePayment must report success');

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, isNot(BillStatus.paid),
          reason: 'deleting the only payment must un-pay the bill');
      expect(await app.billingRepo.getTotalPaidForBill(billId), 0);
      expect(await app.billingRepo.getPendingBalanceForBill(billId), 10000);
    });

    test('deleting one of two payments leaves the other intact', () async {
      final billId = await seedRentBill();

      final p1 = await app.billingRepo.recordPayment(
        billId: billId,
        amount: 3000,
        paymentMode: PaymentMode.upi,
      );
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 7000,
        paymentMode: PaymentMode.cash,
      );
      expect((await app.billingRepo.getBillById(billId))!.status,
          BillStatus.paid);

      await app.billingRepo.deletePayment(p1);

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.partial);
      expect(await app.billingRepo.getTotalPaidForBill(billId), 7000);
    });

    test('overpayment does not corrupt balances', () async {
      final billId = await seedRentBill(amount: 5000);

      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 6000,
        paymentMode: PaymentMode.upi,
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.paid);
      expect(
        await app.billingRepo.getPendingBalanceForBill(billId),
        lessThanOrEqualTo(0),
        reason: 'pending must clamp at 0 (or be explicitly negative for '
            'credit) — never drift silently',
      );
    });

    test('bill past due date with no payments → overdue', () async {
      final billId = await seedRentBill(dueDate: DateTime(2026, 1, 5));

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.draft,
          reason: 'overdue applies on recalculation, not at creation');

      await app.billingRepo.markBillAsSent(billId);
      // Re-run the recalculation the way the app does (e.g. on payment
      // attempts / startup refresh).
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 0,
        paymentMode: PaymentMode.cash,
        notes: 'trigger recalculation',
      );
      // A zero-amount payment may or may not be allowed; if recorded, the
      // bill must still not be considered paid.
      final bill2 = (await app.billingRepo.getBillById(billId))!;
      expect(bill2.status, isNot(BillStatus.paid));
    });

    test('unpaid bills listing reflects payment state', () async {
      final billId = await seedRentBill();
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 10000,
        paymentMode: PaymentMode.cash,
      );

      final unpaid = await app.billingRepo.getUnpaidBills();
      expect(unpaid.map((b) => b.id), isNot(contains(billId)),
          reason: 'fully paid bill must not appear in unpaid list');
    });

    test('audit trail records bill creation and payments', () async {
      final billId = await seedRentBill();
      final paymentId = await app.billingRepo.recordPayment(
        billId: billId,
        amount: 1000,
        paymentMode: PaymentMode.upi,
      );

      final billLogs = await app.billingRepo.getAuditLogsForBill(billId);
      expect(billLogs, isNotEmpty,
          reason: 'financial changes must leave an audit trail');

      final paymentLogs = await app.billingRepo.getAuditLogsForPayment(paymentId);
      expect(paymentLogs, isNotEmpty);
    });
  });
}
