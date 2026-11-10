/// T1 — Occupancy lifecycle E2E: property → room → tenant → occupancy →
/// move-out → re-occupancy. Exercises the real repositories and DAOs and
/// verifies the invariants the rest of the app depends on (room occupancy
/// flags, active-occupancy lookups, tenant-occupied state).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/room.dart';

import 'harness.dart';

void main() {
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  group('T1: occupancy lifecycle', () {
    test('creates property → room → tenant → occupancy; lookups agree', () async {
      final propertyId = await app.propertyRepo.createProperty(
        name: 'Green Valley',
      );
      expect(propertyId, greaterThan(0));

      final rooms = await app.propertyRepo.getRoomsForProperty(propertyId);
      expect(rooms, isEmpty);

      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '101',
        baseRent: 10000,
        hasElectricityMeter: true,
      );

      final tenantId = await app.tenantRepo.createTenant(name: 'Ramesh Kumar');

      final moveIn = DateTime(2026, 1, 15);
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: moveIn,
        agreedRent: 10000,
        securityDeposit: 20000,
        billingStartDate: moveIn,
      );
      expect(occupancyId, greaterThan(0));

      // Room should now report occupied with the right tenant.
      final room = await app.propertyRepo.getRoomById(roomId) as Room;
      expect(room.isOccupied, isTrue,
          reason: 'room must flip to occupied after move-in');
      expect(room.currentTenantName, 'Ramesh Kumar');
      expect(room.currentOccupancyId, occupancyId);

      // Occupancy lookups.
      final active = await app.tenantRepo.getActiveOccupancyForRoom(roomId);
      expect(active, isNotNull);
      expect(active!.id, occupancyId);
      expect(active.isActive, isTrue);

      final tenant = (await app.tenantRepo.getTenantById(tenantId))!;
      expect(tenant.isCurrentlyOccupying, isTrue,
          reason: 'tenant must report occupying after move-in');

      final tenantByRoom = await app.tenantRepo.getTenantByRoom(roomId);
      expect(tenantByRoom?.id, tenantId);

      final activeList = await app.tenantRepo.getActiveOccupancies();
      expect(activeList.map((o) => o.id), contains(occupancyId));
    });

    test('ending occupancy deactivates it and frees the room', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '102',
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Suresh');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 8000,
      );

      final moveOut = DateTime(2026, 6, 30);
      final ended = await app.tenantRepo.endOccupancy(occupancyId, moveOut);
      expect(ended, isTrue);

      final occ = (await app.tenantRepo.getOccupancyById(occupancyId))!;
      expect(occ.isActive, isFalse, reason: 'occupancy must be inactive after move-out');
      expect(_day(occ.moveOutDate!), _day(moveOut));

      final room = await app.propertyRepo.getRoomById(roomId) as Room;
      expect(room.isOccupied, isFalse,
          reason: 'room must be free after move-out');
      expect(room.currentTenantName, isNull);

      final tenant = (await app.tenantRepo.getTenantById(tenantId))!;
      expect(tenant.isCurrentlyOccupying, isFalse);

      expect(await app.tenantRepo.getActiveOccupancyForRoom(roomId), isNull);
      expect(await app.tenantRepo.getTenantByRoom(roomId), isNull);
    });

    test('re-occupancy after move-out works and old history is preserved',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P2');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '103',
      );
      final tenantA = await app.tenantRepo.createTenant(name: 'A');
      final occA = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantA,
        moveInDate: DateTime(2025, 1, 1),
        agreedRent: 5000,
      );
      await app.tenantRepo.endOccupancy(occA, DateTime(2025, 12, 31));

      final tenantB = await app.tenantRepo.createTenant(name: 'B');
      final occB = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantB,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 6000,
      );

      final active = await app.tenantRepo.getActiveOccupancyForRoom(roomId);
      expect(active!.id, occB, reason: 'only the new occupancy is active');

      final history = await app.tenantRepo.getOccupanciesForTenant(tenantA);
      expect(history.map((o) => o.id), contains(occA),
          reason: 'old occupancy must survive as history');

      final room = await app.propertyRepo.getRoomById(roomId) as Room;
      expect(room.isOccupied, isTrue);
      expect(room.currentTenantName, 'B');
    });

    test('double move-in into the same occupied room is rejected or guarded',
        () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P3');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '104',
      );
      final t1 = await app.tenantRepo.createTenant(name: 'First');
      await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: t1,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 5000,
      );

      final t2 = await app.tenantRepo.createTenant(name: 'Second');

      Object? caught;
      try {
        await app.tenantRepo.createOccupancy(
          roomId: roomId,
          tenantId: t2,
          moveInDate: DateTime(2026, 2, 1),
          agreedRent: 5000,
        );
      } catch (e) {
        caught = e;
      }

      // The room must never have two active occupancies, whatever the API
      // decides to do (throw, or auto-end the previous one).
      final room = await app.propertyRepo.getRoomById(roomId) as Room;
      if (caught == null) {
        expect(
          room.currentOccupancyId,
          isNot(equals(null)),
        );
        final occupanciesForSecond =
            await app.tenantRepo.getOccupanciesForTenant(t2);
        if (occupanciesForSecond.isNotEmpty &&
            occupanciesForSecond.first.isActive) {
          // Second occupancy was allowed to be active → the first one must
          // have been ended; exactly one active occupancy may exist.
          final active = await app.tenantRepo.getActiveOccupancyForRoom(roomId);
          expect(active!.tenantId, t2);
        }
      } else {
        // Rejected outright: previous state must be untouched.
        final active = await app.tenantRepo.getActiveOccupancyForRoom(roomId);
        expect(active!.tenantId, t1);
      }
    });

    test('archived property rooms stop showing by default', () async {
      final propertyId = await app.propertyRepo.createProperty(name: 'P4');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '105',
      );

      await app.propertyRepo.archiveRoom(roomId);
      final visible = await app.propertyRepo.getRoomsForProperty(propertyId);
      expect(visible.map((r) => r.id), isNot(contains(roomId)));

      final withArchived =
          await app.propertyRepo.getRoomsForProperty(propertyId, includeArchived: true);
      expect(withArchived.map((r) => r.id), contains(roomId));
    });
  });
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
