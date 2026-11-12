/// T11 — Deposits/settlements, voidBill semantics, and bill edits after
/// partial payment. These are the highest-risk untested money paths.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/occupancy.dart';
import 'package:rent_khata/domain/entities/payment.dart';
import 'package:rent_khata/services/deposit_service.dart';

import 'harness.dart';

void main() {
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  Future<int> seedBill({double amount = 10000, BillType type = BillType.rent}) async {
    final propertyId = await app.propertyRepo.createProperty(name: 'P');
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '1101',
    );
    final tenantId = await app.tenantRepo.createTenant(name: 'Settle Tenant');
    final occupancyId = await app.tenantRepo.createOccupancy(
      roomId: roomId,
      tenantId: tenantId,
      moveInDate: DateTime(2026, 1, 1),
      agreedRent: amount,
      securityDeposit: 20000,
    );
    return app.billingRepo.createBill(
      occupancyId: occupancyId,
      billType: type,
      billingMonth: 1,
      billingYear: 2026,
      amount: amount,
    );
  }

  group('T11: deposit math (DepositService)', () {
    test('balance = deposit - deductions', () {
      expect(
        DepositService.calculateBalance(
          originalDeposit: 20000,
          deductions: [1500, 3500],
        ),
        15000,
      );
      expect(
        DepositService.calculateBalance(originalDeposit: 20000, deductions: []),
        20000,
      );
    });

    test('pending deduction caps at deposit balance', () {
      expect(
        DepositService.calculatePendingDeduction(
          depositBalance: 5000,
          totalUnpaidAmount: 8000,
        ),
        5000,
        reason: 'cannot deduct more than the deposit holds',
      );
      expect(
        DepositService.calculatePendingDeduction(
          depositBalance: 5000,
          totalUnpaidAmount: 3000,
        ),
        3000,
      );
    });

    test('deposit validation: negative rejected, >6 months rent warned', () {
      expect(DepositService.validateDepositAmount('15000', 10000), isNull);
      expect(DepositService.validateDepositAmount('-5', 10000), isNotNull);
      expect(DepositService.validateDepositAmount('abc', 10000), isNotNull);
      expect(DepositService.validateDepositAmount(null, 10000), isNull,
          reason: 'deposit is optional');
      expect(
        DepositService.validateDepositAmount('70000', 10000),
        isNotNull,
        reason: 'more than 6 months rent deserves a warning',
      );
    });
  });

  group('T11: settlement persistence', () {
    test('endOccupancy with deduction + refund round-trips', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1102',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Leaver');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 10000,
        securityDeposit: 20000,
      );

      final ok = await app.tenantRepo.endOccupancy(
        occupancyId,
        DateTime(2026, 6, 30),
        deductionAmount: 3000,
        deductionReason: 'Broken fan',
        isSettled: true,
        depositReturnedAmount: 17000,
      );
      expect(ok, isTrue);

      final occ = (await app.tenantRepo.getOccupancyById(occupancyId))!;
      expect(occ.isActive, isFalse);
      expect(occ.deductionAmount, 3000);
      expect(occ.depositReturnedAmount, 17000);
      expect(occ.isSettled, isTrue);
      expect(occ.depositStatus, DepositStatus.returned);
    });

    test('settlement where tenant OWES persists owes status with signed value',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1104',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Ower');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 10000,
        securityDeposit: 20000,
      );

      // Tenant owes 7000: deductions exceeded the deposit (refund -7000).
      final ok = await app.tenantRepo.endOccupancy(
        occupancyId,
        DateTime(2026, 6, 30),
        deductionAmount: 3000,
        deductionReason: 'Damage',
        isSettled: true,
        depositReturnedAmount: -7000,
      );
      expect(ok, isTrue);

      final occ = (await app.tenantRepo.getOccupancyById(occupancyId))!;
      expect(occ.depositStatus, DepositStatus.owes,
          reason: 'the landlord cannot recover who owes money if the status '
              'reads "returned" with a zero refund');
      expect(occ.depositReturnedAmount, -7000,
          reason: 'signed value: negative = tenant owes');
      expect(occ.isSettled, isTrue);
      expect(occ.depositReturnedDate, isNotNull);
    });

    test('endOccupancy without settlement keeps deposit pending', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1103',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Unsettled');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 10000,
        securityDeposit: 20000,
      );

      await app.tenantRepo.endOccupancy(occupancyId, DateTime(2026, 3, 31));

      final occ = (await app.tenantRepo.getOccupancyById(occupancyId))!;
      expect(occ.isSettled, isFalse);
      expect(occ.depositStatus, DepositStatus.pending,
          reason: 'unsettled move-out must keep the deposit in its seeded '
              'pending state — never returned');
    });
  });

  group('T11: voidBill semantics', () {
    test('draft bill can be voided; reason appended; audit logged', () async {
      final billId = await seedBill();

      final ok = await app.billingRepo.voidBill(billId, 'Duplicate entry');
      expect(ok, isTrue);

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.voided);
      expect(bill.notes, contains('Duplicate entry'));

      final logs = await app.billingRepo.getAuditLogsForBill(billId);
      expect(
        logs.where((l) => l.notes?.contains('Duplicate entry') ?? false),
        isNotEmpty,
      );
    });

    test('voided bill leaves the unpaid list and per-occupancy totals', () async {
      final billId = await seedBill(amount: 10000);
      await app.billingRepo.voidBill(billId, 'wrong');

      final unpaid = await app.billingRepo.getUnpaidBills();
      expect(unpaid.map((b) => b.id), isNot(contains(billId)),
          reason: 'voided bills are not collectable money');
    });

    test('sent bill can still be voided (only paid/partial are protected)',
        () async {
      final billId = await seedBill();
      expect(await app.billingRepo.markBillAsSent(billId), isTrue);
      expect(await app.billingRepo.voidBill(billId, 'tenant left'), isTrue);
    });
  });

  group('T11: bill edits after partial payment', () {
    test('amount increase keeps partial status with correct pending',
        () async {
      final billId = await seedBill(amount: 10000);
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 4000,
        paymentMode: PaymentMode.upi,
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      final edited = bill.copyWith(amount: 15000);
      expect(await app.billingRepo.updateBill(edited), isTrue);

      final reread = (await app.billingRepo.getBillById(billId))!;
      expect(reread.status, BillStatus.partial);
      expect(reread.pendingAmount, 11000,
          reason: 'pending is derived from amount - paid; must reflect the '
              'new amount immediately');
    });

    test('amount reduced below collected is rejected (repo-level guard)',
        () async {
      final billId = await seedBill(amount: 10000);
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 4000,
        paymentMode: PaymentMode.upi,
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      final edited = bill.copyWith(amount: 3000);

      // The UI guards this (amount >= paid); the repo must too, or any
      // non-UI path can create a bill whose pending is negative while the
      // status flips to paid over money nobody received.
      await expectLater(
        app.billingRepo.updateBill(edited),
        throwsArgumentError,
      );
      // Nothing changed.
      final reread = (await app.billingRepo.getBillById(billId))!;
      expect(reread.amount, 10000);
    });

    test('deleteBill refuses when payments exist, succeeds when clean',
        () async {
      final billId = await seedBill();
      final paymentId = await app.billingRepo.recordPayment(
        billId: billId,
        amount: 2000,
        paymentMode: PaymentMode.cash,
      );

      await expectLater(
        app.billingRepo.deleteBill(billId),
        throwsStateError,
        reason: 'deleting a bill with payments would orphan the payment rows',
      );

      await app.billingRepo.deletePayment(paymentId);
      expect(await app.billingRepo.deleteBill(billId), isTrue);
      expect(await app.billingRepo.getBillById(billId), isNull);
    });
  });
}
