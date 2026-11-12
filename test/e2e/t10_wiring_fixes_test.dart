/// T10 — Regression tests for the wiring-bug fixes (B1, B3, B2, B9, B7):
/// the contracts the fixed UI code depends on, verified against the real
/// stack. UI-only wiring (stale sheets, invalidations) is covered by the
/// wiring-trace audit and T9's live-update tests.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/data/database/app_database.dart'
    show FamilyMembersCompanion;
import 'package:rent_khata/data/database/tables/family_member_table.dart'
    show FamilyRelationship;
import 'package:rent_khata/application/providers/occupancy_providers.dart';
import 'package:rent_khata/application/providers/tenant_providers.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/message_template.dart';
import 'package:rent_khata/domain/entities/payment.dart';

import 'harness.dart';

void main() {
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  group('T10/B1: payment ordering contract (receipt must use newest)', () {
    test('getPaymentsForBill returns newest-first', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1001',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Ordering');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 12000,
      );
      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 12000,
      );

      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 3000,
        paymentMode: PaymentMode.upi,
        paymentDate: DateTime(2026, 1, 5),
      );
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 9000,
        paymentMode: PaymentMode.cash,
        paymentDate: DateTime(2026, 1, 20),
      );

      final payments = await app.billingRepo.getPaymentsForBill(billId);
      expect(payments, hasLength(2));
      expect(payments.first.amount, 9000,
          reason: 'DESC ordering: FIRST is the newest payment — the fixed '
              'receipt code (payments.first) must receive the latest one');
      expect(payments.last.amount, 3000);
    });
  });

  group('T10/B3: electricity charges stay in lockstep with amount on edit', () {
    test('updateBill persists charges == amount after an edit', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1002',
        hasElectricityMeter: true,
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Charges');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 9000,
      );
      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.electricity,
        billingMonth: 1,
        billingYear: 2026,
        amount: 700,
        electricityPrevReading: 100,
        electricityCurrReading: 200,
        electricityRateAtBilling: 7.0,
        electricityCharges: 700,
      );

      // Simulate the fixed edit path: new readings + recomputed charges that
      // match the new amount (what edit_bill_sheet now sends).
      final bill = (await app.billingRepo.getBillById(billId))!;
      final edited = bill.copyWith(
        amount: 1050,
        electricityPrevReading: 100,
        electricityCurrReading: 250,
        electricityRateAtBilling: 7.0,
        electricityCharges: 1050,
      );
      expect(await app.billingRepo.updateBill(edited), isTrue);

      final reread = (await app.billingRepo.getBillById(billId))!;
      expect(reread.electricityCharges, 1050,
          reason: 'stale charges would make the detail card contradict the '
              'total — charges must round-trip through updateBill');
      expect(reread.amount, 1050);
    });
  });

  group('T10/B2: family-member history provider (was structurally empty)', () {
    test('history provider finds members of a RETURNING tenant; '
        'the active-occupancy provider does not', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1003',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Returning');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2025, 1, 1),
        agreedRent: 5000,
      );
      await app.db.tenantDao.insertFamilyMember(
        FamilyMembersCompanion.insert(
          occupancyId: occupancyId,
          name: 'Wife',
          relationship: FamilyRelationship.spouse,
        ),
      );

      // (inserted below via raw companion — see helper)
      final ended = await app.tenantRepo.endOccupancy(
        occupancyId,
        DateTime(2025, 12, 31),
      );
      expect(ended, isTrue);

      // Hold listeners: autoDispose providers get disposed during loading
      // if nobody listens (same pattern the UI uses with ref.watch).
      final sub1 = app.container.listen(
        familyMembersForTenantProvider(tenantId),
        (_, __) {},
      );
      addTearDown(sub1.close);
      final activeMembers =
          await app.container.read(familyMembersForTenantProvider(tenantId).future);
      expect(activeMembers, isEmpty);

      // The NEW provider — history is reachable.
      final sub2 = app.container.listen(
        familyMemberHistoryForTenantProvider(tenantId),
        (_, __) {},
      );
      addTearDown(sub2.close);
      final history =
          await app.container.read(familyMemberHistoryForTenantProvider(tenantId).future);
      expect(history.map((m) => m.name), contains('Wife'),
          reason: 'move-in picker must be able to show returning members');
    });

    test('historical members deduplicate across multiple stays', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1004',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Twice');
      final occ1 = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2024, 1, 1),
        agreedRent: 5000,
      );
      await app.db.tenantDao.insertFamilyMember(
        FamilyMembersCompanion.insert(
          occupancyId: occ1,
          name: 'Wife',
          relationship: FamilyRelationship.spouse,
        ),
      );
      await app.tenantRepo.endOccupancy(occ1, DateTime(2024, 12, 31));

      final occ2 = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2025, 1, 1),
        agreedRent: 5000,
      );
      await app.db.tenantDao.insertFamilyMember(
        FamilyMembersCompanion.insert(
          occupancyId: occ2,
          name: 'Wife',
          relationship: FamilyRelationship.spouse,
        ),
      );
      await app.tenantRepo.endOccupancy(occ2, DateTime(2025, 12, 31));

      final sub = app.container.listen(
        familyMemberHistoryForTenantProvider(tenantId),
        (_, __) {},
      );
      addTearDown(sub.close);
      final history =
          await app.container.read(familyMemberHistoryForTenantProvider(tenantId).future);
      expect(history.where((m) => m.name == 'Wife'), hasLength(1),
          reason: 'the same person across stays must appear once');
    });
  });

  group('T10/B9: move-out settlement transactionality', () {
    test('voidBill refuses paid bills (callers must check)', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1005',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Paid Bill');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 8000,
      );
      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 8000,
      );
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 8000,
        paymentMode: PaymentMode.cash,
      );

      final voided = await app.billingRepo.voidBill(
        billId,
        'Voided during move-out settlement',
      );
      expect(voided, isFalse,
          reason: 'the fixed move-out flow must treat false as a hard '
              'failure inside its transaction, not ignore it');
      expect((await app.billingRepo.getBillById(billId))!.status,
          BillStatus.paid, reason: 'a refused void must not change the bill');
    });

    test('a failure mid-settlement rolls back everything (transaction)',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1006',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Rollback');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 8000,
      );
      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 8000,
      );

      // The same pattern the fixed move-out screen uses: void → pay →
      // endOccupancy inside one db.transaction; a throw anywhere rolls back.
      await expectLater(
        app.db.transaction(() async {
          await app.billingRepo.recordPayment(
            billId: billId,
            amount: 8000,
            paymentMode: PaymentMode.other,
            notes: 'settled via deposit',
          );
          throw StateError('simulated mid-settlement failure');
        }),
        throwsA(isA<StateError>()),
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, isNot(BillStatus.paid),
          reason: 'the payment must have been rolled back');
      expect(await app.billingRepo.getTotalPaidForBill(billId), 0);
      final occ = (await app.tenantRepo.getOccupancyById(occupancyId))!;
      expect(occ.isActive, isTrue,
          reason: 'occupancy must stay active when settlement aborts');
    });
  });

  group('T10/B7: template default creation contract', () {
    test('createMessageTemplate(isDefault) is findable by getDefaultTemplate',
        () async {
      // Delete every template of one type (simulates the edge case where the
      // default row is missing) and verify the fixed else-branch contract:
      // creating a new default row makes it discoverable again.
      final templates = await app.billingRepo.getTemplatesByType(
        TemplateType.receipt,
      );
      for (final t in templates) {
        await app.billingRepo.deleteMessageTemplate(t.id);
      }
      expect(
        await app.billingRepo.getDefaultTemplate(TemplateType.receipt),
        isNull,
      );

      final id = await app.billingRepo.createMessageTemplate(
        templateType: TemplateType.receipt,
        name: 'Default receipt',
        body: 'Restored body',
        isDefault: true,
      );
      expect(id, greaterThan(0));

      final restored = await app.billingRepo.getDefaultTemplate(
        TemplateType.receipt,
      );
      expect(restored, isNotNull);
      expect(restored!.body, 'Restored body');
      expect(restored.isDefault, isTrue);
    });
  });

  group('T10/B8: occupancy detail carries real payment dates', () {
    test('lastPaymentDateByBillId maps settled bills to their latest payment',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '1007',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'PaidOn');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 8000,
      );
      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 8000,
      );
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 3000,
        paymentMode: PaymentMode.upi,
        paymentDate: DateTime(2026, 1, 5),
      );
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 5000,
        paymentMode: PaymentMode.cash,
        paymentDate: DateTime(2026, 1, 25),
      );

      final sub = app.container.listen(occupancyDetailProvider(occupancyId), (_, __) {});
      addTearDown(sub.close);
      final detail = (await app.container.read(occupancyDetailProvider(occupancyId).future))!;

      final paidOn = detail.lastPaymentDateByBillId[billId];
      expect(paidOn, isNotNull);
      expect(_day(paidOn!), DateTime(2026, 1, 25),
          reason: '"Paid on" must show the LAST payment date — never the '
              'due date, and never DateTime.now()');
    });
  });
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
