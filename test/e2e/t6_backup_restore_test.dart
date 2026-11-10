/// T6 — Backup/restore E2E: create a real backup zip of a real database,
/// mutate data after the backup, restore, and verify the ledger returns to
/// exactly the backed-up state. Also validates image roundtrip and backup
/// listing. This is the data-loss path — correctness here is critical.
library;

import 'dart:io';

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

  Future<int> seedOneBill({String property = 'Backup Villa'}) async {
    final propertyId = await app.propertyRepo.createProperty(name: property);
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '601',
    );
    final tenantId = await app.tenantRepo.createTenant(name: 'Backup Tenant');
    final occupancyId = await app.tenantRepo.createOccupancy(
      roomId: roomId,
      tenantId: tenantId,
      moveInDate: DateTime(2026, 1, 1),
      agreedRent: 11000,
    );
    return app.billingRepo.createBill(
      occupancyId: occupancyId,
      billType: BillType.rent,
      billingMonth: 1,
      billingYear: 2026,
      amount: 11000,
    );
  }

  group('T6: backup & restore', () {
    test('createBackup produces a zip containing the db file', () async {
      final billId = await seedOneBill();
      expect(billId, greaterThan(0));

      final backup = await app.backupService.createBackup();

      expect(backup.existsSync(), isTrue);
      expect(backup.path, endsWith('.zip'));
      expect(backup.lengthSync(), greaterThan(1000),
          reason: 'a sqlite db with real schema is at least tens of KB, '
              'zip-compressed still > 1KB');
      expect(await app.backupService.getLocalBackups(), hasLength(1));
    });

    test('restore returns ledger to backed-up state, discarding later changes',
        () async {
      final billId = await seedOneBill();
      final backup = await app.backupService.createBackup();

      // Mutate AFTER the backup: add a property + pay the bill.
      await app.propertyRepo.createProperty(name: 'Added Later');
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: 11000,
        paymentMode: PaymentMode.cash,
      );
      expect((await app.propertyRepo.getAllProperties()).length, 2);

      // Restore (this closes the db internally).
      await app.backupService.restoreBackup(backup);

      // Reopen the same file, like the app would on next launch.
      await app.reopenDatabase();

      final properties = await app.propertyRepo.getAllProperties();
      expect(
        properties.map((p) => p.name),
        isNot(contains('Added Later')),
        reason: 'data written after the backup must be GONE after restore — '
            'a leftover journal/WAL resurrecting it means restore is broken',
      );
      expect(properties, hasLength(1));

      final bill = (await app.billingRepo.getBillById(billId))!;
      expect(bill.status, isNot(BillStatus.paid),
          reason: 'payment made after backup must be rolled back');
      expect(await app.billingRepo.getTotalPaidForBill(billId), 0);
    });

    test('backup/restore roundtrip preserves images byte-for-byte', () async {
      await seedOneBill();

      final imagesDir = Directory('${app.appDir.path}/images')
        ..createSync(recursive: true);
      final imageFile = File('${imagesDir.path}/meter_photo_1.jpg')
        ..writeAsBytesSync(List.generate(2048, (i) => i % 251));

      final backup = await app.backupService.createBackup();
      imagesDir.deleteSync(recursive: true);
      expect(Directory('${app.appDir.path}/images').existsSync(), isFalse);

      await app.backupService.restoreBackup(backup);

      final restored = File('${app.appDir.path}/images/meter_photo_1.jpg');
      expect(restored.existsSync(), isTrue,
          reason: 'images captured in the backup must be restored');
      expect(restored.lengthSync(), 2048);
      expect(restored.readAsBytesSync(), imageFile.readAsBytesSync());
    });

    test('corrupt backup zip is rejected with a clear error', () async {
      final corrupt = File(
        '${app.appDir.path}/backups/rentkhata_backup_corrupt.zip',
      );
      await corrupt.parent.create(recursive: true);
      await corrupt.writeAsBytes(List.generate(64, (i) => i));

      await app.reopenDatabase(); // ensure db is fresh & open

      expect(
        () => app.backupService.restoreBackup(corrupt),
        throwsA(isA<Exception>()),
        reason: 'restore must fail loudly, never silently corrupt the db',
      );
    });

    test('restored database passes integrity check (no corruption)', () async {
      await seedOneBill();
      final backup = await app.backupService.createBackup();
      await app.propertyRepo.createProperty(name: 'Later');

      await app.backupService.restoreBackup(backup);
      await app.reopenDatabase();

      final result = await app.db
          .customSelect('PRAGMA integrity_check')
          .getSingle();
      expect(result.data.values.first, 'ok',
          reason: 'restored file must be a healthy sqlite db');
    });
  });
}
