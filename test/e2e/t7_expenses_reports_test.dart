/// T7/T8 — Expenses, month aggregation, and the billing "attention" data
/// that drives notifications. Uses the real Riverpod container so providers
/// run exactly as they do in the app.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/application/providers/billing_cycle_providers.dart';
import 'package:rent_khata/application/providers/billing_providers.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/expense.dart';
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

  group('T8: expenses', () {
    test('expense CRUD roundtrip through the real repository', () async {
      final id = await app.expenseRepo.addExpense(
        Expense(
          id: 0,
          amount: 1500,
          category: ExpenseCategory.maintenance,
          date: DateTime(2026, 1, 20),
          description: 'Plumbing fix',
          createdAt: DateTime(2026, 1, 20),
        ),
      );
      expect(id, greaterThan(0));

      final all = await app.expenseRepo.getAllExpenses();
      final stored = all.firstWhere((e) => e.id == id);
      expect(stored.amount, 1500);
      expect(stored.category, ExpenseCategory.maintenance);
      expect(stored.description, 'Plumbing fix');

      // Note: update/delete return types are inconsistent across repos
      // (bool for tenants/bills, row counts for expenses) — assert on state.
      final updated = stored.copyWith(amount: 2000, description: 'Plumbing + parts');
      await app.expenseRepo.updateExpense(updated);
      final reread = (await app.expenseRepo.getAllExpenses()).firstWhere(
        (e) => e.id == id,
      );
      expect(reread.amount, 2000);

      await app.expenseRepo.deleteExpense(id);
      expect(
        (await app.expenseRepo.getAllExpenses()).map((e) => e.id),
        isNot(contains(id)),
      );
    });

    test('expenses across months are all visible (no month filter surprises)',
        () async {
      await app.expenseRepo.addExpense(
        Expense(
          id: 0,
          amount: 100,
          category: ExpenseCategory.utilities,
          date: DateTime(2026, 1, 5),
          createdAt: DateTime(2026, 1, 5),
        ),
      );
      await app.expenseRepo.addExpense(
        Expense(
          id: 0,
          amount: 200,
          category: ExpenseCategory.utilities,
          date: DateTime(2026, 2, 5),
          createdAt: DateTime(2026, 2, 5),
        ),
      );
      expect((await app.expenseRepo.getAllExpenses()), hasLength(2));
    });
  });

  group('T7: billing attention data (drives notifications)', () {
    test('unpaidBillsProvider lists unpaid bills with pending amounts',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '701',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Tenant X');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 8000,
      );
      final unpaidBillId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 8000,
      );
      final paidBillId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 2,
        billingYear: 2026,
        amount: 8000,
      );
      await app.billingRepo.recordPayment(
        billId: paidBillId,
        amount: 8000,
        paymentMode: PaymentMode.cash,
      );

      final unpaid = await app.container.read(unpaidBillsProvider.future);
      expect(unpaid.map((b) => b.id), contains(unpaidBillId));
      expect(unpaid.map((b) => b.id), isNot(contains(paidBillId)));
    });

    test('billing attention list marks unbilled past cycles as needing action',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '702',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Tenant Y');
      await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2025, 10, 1),
        agreedRent: 5000,
      );
      // No bills created at all → attention list must flag it.

      // Keep an active listener so the autoDispose provider stays alive.
      final sub = app.container.listen(billingAttentionListProvider, (_, __) {});
      addTearDown(sub.close);
      final attention =
          await app.container.read(billingAttentionListProvider.future);
      expect(attention, isNotEmpty,
          reason: 'an occupancy with unbilled past cycles must appear in the '
              'attention list (this feeds unpaid-bill reminders)');
    });

    test('billsForOccupancyStream emits on new bills (live updates)', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '703',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Tenant Z');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 6000,
      );

      // Drift streams are single-subscription: hold ONE listener open and
      // read its snapshots, exactly like the UI does with ref.watch.
      final sub = app.container.listen(
        billsForOccupancyStreamProvider(occupancyId),
        (_, __) {},
      );
      addTearDown(sub.close);

      final initial =
          await app.container.read(billsForOccupancyStreamProvider(occupancyId).future);
      expect(initial, isEmpty);

      await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 6000,
      );

      // Wait for the stream to push the update.
      List<Bill> updated = initial;
      for (var i = 0; i < 50 && updated.length == initial.length; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        updated =
            await app.container.read(billsForOccupancyStreamProvider(occupancyId).future);
      }
      expect(updated, hasLength(1),
          reason: 'watch streams must push updates without polling');
    });
  });
}
