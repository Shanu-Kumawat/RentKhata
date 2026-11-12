/// T4 — Electricity meter charges E2E: rate history, previous-reading
/// chaining across electricity bills, charge computation on the real stack.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/bill.dart';

import 'harness.dart';

void main() {
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  Future<int> seedRoomWithMeter() async {
    final propertyId = await app.propertyRepo.createProperty(name: 'Meter House');
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '401',
      hasElectricityMeter: true,
      currentElectricityRate: 7.0,
    );
    final tenantId = await app.tenantRepo.createTenant(name: 'Meter Tenant');
    return app.tenantRepo.createOccupancy(
      roomId: roomId,
      tenantId: tenantId,
      moveInDate: DateTime(2026, 1, 1),
      agreedRent: 9000,
    );
  }

  group('T4: electricity charges', () {
    test('electricity bill records readings and charges', () async {
      final occupancyId = await seedRoomWithMeter();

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

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.electricityPrevReading, 100);
      expect(bill.electricityCurrReading, 200);
      expect(bill.electricityRateAtBilling, 7.0);
      expect(bill.electricityCharges, 700);
      expect(bill.amount, 700);

      // (200 - 100) * 7.0 must equal the recorded charge — the UI computes
      // this; the DB record must agree with the math.
      final units = bill.electricityCurrReading! - bill.electricityPrevReading!;
      expect(units * bill.electricityRateAtBilling!, bill.electricityCharges);
    });

    test('previous-reading chaining: next bill picks up last electricity bill',
        () async {
      final occupancyId = await seedRoomWithMeter();

      await app.billingRepo.createBill(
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

      // Interleave a rent bill — must not disturb the reading chain.
      await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 2,
        billingYear: 2026,
        amount: 9000,
      );

      final last = await app.billingRepo.getLastElectricityBill(occupancyId);
      expect(last, isNotNull, reason: 'last electricity bill must be found');
      expect(last!.electricityCurrReading, 200,
          reason: 'previous reading must come from the LAST electricity bill');

      // February's electricity bill starts from 200.
      final febBillId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.electricity,
        billingMonth: 2,
        billingYear: 2026,
        amount: 560,
        electricityPrevReading: 200,
        electricityCurrReading: 280,
        electricityRateAtBilling: 7.0,
        electricityCharges: 560,
      );
      final febBill = (await app.billingRepo.getBillById(febBillId))!;
      expect(febBill.electricityPrevReading, 200);
    });

    test('meter rollover (new meter installed) — readings restart from low '
        'value; app must not compute negative charges silently', () async {
      final occupancyId = await seedRoomWithMeter();

      await app.billingRepo.createBill(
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

      // Meter replaced: current reading LOWER than previous. A naive
      // (50 - 200) * 7 computation would produce a NEGATIVE bill — the data
      // layer must refuse it (a negative bill would be instantly "paid").
      expect(
        () => app.billingRepo.createBill(
          occupancyId: occupancyId,
          billType: BillType.electricity,
          billingMonth: 2,
          billingYear: 2026,
          amount: -700,
          electricityPrevReading: 200,
          electricityCurrReading: 50,
          electricityRateAtBilling: 7.0,
          electricityCharges: -700,
        ),
        throwsArgumentError,
        reason: 'negative-amount bills poison payment-status math',
      );
    });

    test('rate takes effect only when its effective date arrives', () async {
      final before = await app.billingRepo.getCurrentElectricityRate();
      expect(before, greaterThan(0));

      // Future-dated rate: must NOT apply to bills until its day arrives.
      final newRate = before + 1.5;
      final added = await app.billingRepo.addElectricityRate(
        newRate,
        DateTime.now().add(const Duration(days: 1)),
      );
      expect(added, greaterThan(0));

      final after = await app.billingRepo.getCurrentElectricityRate();
      expect(after, before,
          reason: 'a future-dated rate must not become current immediately — '
              'it would silently change what new bills charge');
    });

    test('same-day rate correction: latest entry wins (deterministic)',
        () async {
      final before = await app.billingRepo.getCurrentElectricityRate();

      // Two corrections with the SAME effectiveFrom: the later insert must
      // win — the order is otherwise nondeterministic.
      final day = DateTime.now();
      final r1 = before + 1.0;
      final r2 = before + 2.0;
      await app.billingRepo.addElectricityRate(r1, day);
      await app.billingRepo.addElectricityRate(r2, day);

      final current = await app.billingRepo.getCurrentElectricityRate();
      expect(current, r2,
          reason: 'same-effectiveFrom tie must break by insertion order');
    });

    test('electricity bill without readings is allowed but has zero charge data',
        () async {
      final occupancyId = await seedRoomWithMeter();

      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.electricity,
        billingMonth: 1,
        billingYear: 2026,
        amount: 500,
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.electricityCharges, isNull);
      expect(bill.electricityPrevReading, isNull);
      expect(bill.amount, 500);
    });
  });
}
