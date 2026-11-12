/// T2 — Billing cycle date math E2E. Encodes the rental-billing contract the
/// whole app depends on (documented in BillingCycleService docstrings):
/// date-to-date cycles anchored on move-in day, clamping to month ends with
/// anchor-day recovery, inclusive end dates (end = next start - 1 day).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/services/billing_cycle_service.dart';

import 'harness.dart';

void main() {
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  BillingCycle cycleFor(String moveIn, String target) => BillingCycleService
      .getCycleForDate(DateTime.parse(moveIn), DateTime.parse(target));

  group('T2: pure date math', () {
    test('simple mid-month move-in produces clean month-long cycles', () {
      // Move in Jan 15 → cycle 0: Jan 15 – Feb 14, cycle 1: Feb 15 – Mar 14.
      final c0 = BillingCycleService.getCycleByNumber(
        DateTime(2026, 1, 15),
        0,
      );
      expect(_day(c0.start), DateTime(2026, 1, 15));
      expect(_day(c0.end), DateTime(2026, 2, 14));

      final c1 = BillingCycleService.getCycleByNumber(
        DateTime(2026, 1, 15),
        1,
      );
      expect(_day(c1.start), DateTime(2026, 2, 15));
      expect(_day(c1.end), DateTime(2026, 3, 14));

      // Cycles must tile the timeline without gaps or overlaps.
      expect(c1.start.difference(c0.end), const Duration(days: 1));
    });

    test('Jan 31 move-in: clamps to Feb end, recovers to 31st after', () {
      final c0 = BillingCycleService.getCycleByNumber(
        DateTime(2026, 1, 31),
        0,
      );
      expect(_day(c0.start), DateTime(2026, 1, 31));
      expect(_day(c0.end), DateTime(2026, 2, 27),
          reason: 'cycle 0 runs Jan 31 – Feb 27 (next cycle starts Feb 28)');

      final c1 = BillingCycleService.getCycleByNumber(
        DateTime(2026, 1, 31),
        1,
      );
      expect(_day(c1.start), DateTime(2026, 2, 28));
      // Anchor recovery: Mar 31, not Mar 28.
      expect(_day(c1.end), DateTime(2026, 3, 30));
    });

    test('leap year: Feb 29 exists in 2028, not in 2027', () {
      expect(BillingCycleService.isLeapYear(2028), isTrue);
      expect(BillingCycleService.isLeapYear(2027), isFalse);
      expect(BillingCycleService.isLeapYear(2000), isTrue);
      expect(BillingCycleService.isLeapYear(1900), isFalse);

      // Feb 29 move-in: day 29 exists in most months, so the anchor carries
      // forward as the 29th; cycle 0 = Feb 29 – Mar 28.
      final c0 = BillingCycleService.getCycleByNumber(
        DateTime(2028, 2, 29),
        0,
      );
      expect(_day(c0.start), DateTime(2028, 2, 29));
      expect(_day(c0.end), DateTime(2028, 3, 28));

      // In a non-leap year the Feb cycle starts on the clamped 28th; the
      // anchor-29 recovery puts the NEXT cycle start at Mar 29, so this
      // cycle runs Feb 28 – Mar 28.
      final marCycle =
          BillingCycleService.getCycleForDate(DateTime(2028, 2, 29), DateTime(2029, 3, 5));
      expect(_day(marCycle.start), DateTime(2029, 2, 28));
      expect(_day(marCycle.end), DateTime(2029, 3, 28));
    });

    test('cycle tiling: 12 consecutive cycles cover exactly one year',
        () async {
      final moveIn = DateTime(2025, 3, 20);
      var covered = 0;
      var previousEnd = DateTime(2025, 3, 19);
      for (var i = 0; i < 12; i++) {
        final c = BillingCycleService.getCycleByNumber(moveIn, i);
        expect(c.start.difference(previousEnd), const Duration(days: 1),
            reason: 'cycle $i must start the day after cycle ${i - 1} ends');
        expect(c.end.isBefore(c.start), isFalse);
        covered += c.end.difference(c.start).inDays + 1;
        previousEnd = c.end;
      }
      // 12 cycles must total ~365 days (366 across a leap day) — never
      // silently losing or duplicating rentable days.
      expect(covered, inInclusiveRange(365, 366),
          reason: 'a year of cycles lost $covered days; drift means missed rent');
    });

    test('daysInMonth handles regular, short, and leap Februaries', () {
      expect(BillingCycleService.daysInMonth(2026, 1), 31);
      expect(BillingCycleService.daysInMonth(2026, 4), 30);
      expect(BillingCycleService.daysInMonth(2026, 6), 30);
      expect(BillingCycleService.daysInMonth(2026, 2), 28);
      expect(BillingCycleService.daysInMonth(2025, 2), 28);
      expect(BillingCycleService.daysInMonth(2024, 2), 29);
      expect(BillingCycleService.daysInMonth(2028, 2), 29);
    });

    test('addRentalMonths: direct semantics (clamp + anchor recovery)',
        () async {
      // Regular and year-boundary adds.
      expect(
        BillingCycleService.addRentalMonths(DateTime(2026, 1, 15), 1),
        DateTime(2026, 2, 15),
      );
      expect(
        BillingCycleService.addRentalMonths(DateTime(2026, 11, 15), 3),
        DateTime(2027, 2, 15),
      );

      // Zero months is the identity.
      expect(
        BillingCycleService.addRentalMonths(DateTime(2026, 5, 15), 0),
        DateTime(2026, 5, 15),
      );

      // 31st clamps to Feb end, then recovers to 31st with the anchor.
      final jan31 = DateTime(2026, 1, 31);
      expect(BillingCycleService.addRentalMonths(jan31, 1), DateTime(2026, 2, 28));
      expect(BillingCycleService.addRentalMonths(jan31, 3), DateTime(2026, 4, 30));
      expect(
        BillingCycleService.addRentalMonths(
          DateTime(2026, 2, 28),
          1,
          originalAnchorDay: 31,
        ),
        DateTime(2026, 3, 31),
      );

      // Leap-year clamp to Feb 29.
      expect(
        BillingCycleService.addRentalMonths(DateTime(2024, 1, 31), 1),
        DateTime(2024, 2, 29),
      );

      // 30th and 29th anchors recover after February clamping.
      expect(
        BillingCycleService.addRentalMonths(
          DateTime(2026, 2, 28),
          1,
          originalAnchorDay: 30,
        ),
        DateTime(2026, 3, 30),
      );
      expect(
        BillingCycleService.addRentalMonths(
          DateTime(2026, 2, 28),
          1,
          originalAnchorDay: 29,
        ),
        DateTime(2026, 3, 29),
      );
    });

    test('getNextCycleAfter starts the day after the last cycle ended',
        () async {
      // Regular boundary and a year-boundary crossing.
      final next = BillingCycleService.getNextCycleAfter(
        DateTime(2026, 1, 15),
        DateTime(2026, 2, 14),
      );
      expect(next.start, DateTime(2026, 2, 15));
      expect(next.end, DateTime(2026, 3, 14));

      final yearBoundary = BillingCycleService.getNextCycleAfter(
        DateTime(2025, 12, 15),
        DateTime(2026, 1, 14),
      );
      expect(yearBoundary.start, DateTime(2026, 1, 15));
      expect(yearBoundary.end, DateTime(2026, 2, 14));
    });

    test('31st move-in: cycle numbers step through the clamped months',
        () async {
      final moveIn = DateTime(2026, 1, 31);
      expect(BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 2, 28)), 1);
      expect(BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 3, 31)), 2);

      // The chain keeps tiling: cycle 2 runs Mar 31 – Apr 29.
      final cycle2 = BillingCycleService.getCycleByNumber(moveIn, 2);
      expect(cycle2.start, DateTime(2026, 3, 31));
      expect(cycle2.end, DateTime(2026, 4, 29));
    });

    test('getCycleForDate finds the right cycle for arbitrary dates', () {
      expect(
        _day(cycleFor('2026-01-15', '2026-01-20').start),
        DateTime(2026, 1, 15),
      );
      expect(
        _day(cycleFor('2026-01-15', '2026-02-14').end),
        DateTime(2026, 2, 14),
      );
      expect(
        _day(cycleFor('2026-01-15', '2026-02-15').start),
        DateTime(2026, 2, 15),
      );
      expect(
        _day(cycleFor('2026-01-15', '2026-12-31').start),
        DateTime(2026, 12, 15),
      );
    });

    test('getCycleNumber counts complete cycles, 0 on move-in day', () {
      final moveIn = DateTime(2026, 1, 15);
      expect(BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 1, 15)),
          0);
      expect(BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 2, 14)),
          0, reason: 'still inside cycle 0');
      expect(BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 2, 15)),
          1);
      expect(BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 2, 20)),
          1);
      expect(
        BillingCycleService.getCycleNumber(moveIn, DateTime(2026, 1, 10)),
        0,
        reason: 'before move-in must not crash or go negative',
      );
    });
  });

  group('T2: cycle math through the real database', () {
    test('default electricity rate exists after a fresh schema', () async {
      final rate = await app.billingRepo.getCurrentElectricityRate();
      expect(rate, greaterThan(0),
          reason: 'fresh installs must seed a default rate (onCreate does)');
    });

    test('bill creation stamps period and number correctly', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '201',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Cycle Tester');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 15),
        agreedRent: 12000,
      );

      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 12000,
        dueDate: DateTime(2026, 2, 10),
        periodStartDate: DateTime(2026, 1, 15),
        periodEndDate: DateTime(2026, 2, 14),
      );

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, BillStatus.draft, reason: 'new bills start as draft');
      expect(bill.billNumber, startsWith('INV-202601'),
          reason: 'bill number format INV-YYYYMM-XXXX');
      expect(bill.pendingAmount, 12000);
      expect(bill.periodStartDate, isNotNull);
      expect(bill.periodEndDate, isNotNull);
    });

    test('getLastElectricityBill only considers electricity bills', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '202',
        hasElectricityMeter: true,
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Meter Tenant');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 9000,
      );

      // A rent bill must not count as the previous electricity reading.
      await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.rent,
        billingMonth: 1,
        billingYear: 2026,
        amount: 9000,
        electricityPrevReading: 999, // poison: rent bill must be ignored
      );

      final prev = await app.billingRepo.getLastElectricityBill(occupancyId);
      expect(prev, isNull,
          reason: 'no electricity bill yet — rent bill with a reading '
              'must not be picked as previous reading');
    });
  });
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
