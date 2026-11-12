/// T13 — Database migration tests: every historical schema (recovered from
/// git history via `drift_dev schema dump` in per-version worktrees) is
/// migrated to the current version and validated, plus a data-integrity
/// check proving user data survives the full v1 → v19 journey.
///
/// Schema dumps live in drift_schemas/*.json; the generated helper in
/// schema.dart instantiates each historical schema exactly as it shipped.
library;

import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/data/database/app_database.dart';

import 'schema.dart' as schema_helper;
import 'schema_v1.dart' as v1;

void main() {
  final verifier = SchemaVerifier(schema_helper.GeneratedHelper());

  group('T13: schema migrations', () {
    for (final version in [1, 5, 10, 13, 16, 18, 19]) {
      test('v$version → v20 migrates and validates cleanly', () async {
        final schema = await verifier.schemaAt(version);
        // ignore: avoid_print
        print('T13: schemaAt($version) ok, opening AppDatabase');
        try {
          final db = AppDatabase.forTesting(schema.newConnection().executor);
          // Runs every onUpgrade step from v$version to 19 and then checks
          // the final schema against the v19 expectation.
          // ignore: avoid_print
          print('T13: v$version starting migrateAndValidate');
          await verifier.migrateAndValidate(db, 20);
          // ignore: avoid_print
          print('T13: v$version migrated OK');
          await db.close();
        } finally {
          schema.close();
        }
      });
    }

    test('v1 → v20: user data survives the full journey', () async {
      final schema = await verifier.schemaAt(1);
      final epoch = DateTime(2026, 1, 1).millisecondsSinceEpoch ~/ 1000;
      final epoch2 = DateTime(2026, 1, 8).millisecondsSinceEpoch ~/ 1000;

      // Seed a realistic ledger through the v1 database's own API.
      final old = v1.DatabaseAtV1(schema.newConnection());
      await old.into(old.properties).insert(
            v1.PropertiesData(id: 1, name: 'Heritage Villa', createdAt: epoch),
          );
      await old.into(old.rooms).insert(
            v1.RoomsData(
              id: 1,
              propertyId: 1,
              roomNumber: '101',
              baseRent: 10000.0,
              hasElectricityMeter: 1,
              currentElectricityRate: 7.0,
              createdAt: epoch,
            ),
          );
      await old.into(old.tenants).insert(
            v1.TenantsData(
              id: 1,
              name: 'Migration Tenant',
              phone: '9876512345',
              isPoliceVerified: 0,
              createdAt: epoch,
            ),
          );
      await old.into(old.occupancies).insert(
            v1.OccupanciesData(
              id: 1,
              roomId: 1,
              tenantId: 1,
              moveInDate: epoch,
              agreedRent: 10000.0,
              securityDeposit: 20000.0,
              isActive: 1,
            ),
          );
      await old.into(old.bills).insert(
            v1.BillsData(
              id: 1,
              occupancyId: 1,
              billType: 'rent',
              billingMonth: 1,
              billingYear: 2026,
              amount: 10000.0,
              createdAt: epoch,
            ),
          );
      await old.into(old.payments).insert(
            v1.PaymentsData(
              id: 1,
              billId: 1,
              amount: 4000.0,
              paymentMode: 'upi',
              paymentDate: epoch2,
            ),
          );
      await old.close();

      // Migrate with the REAL app database class.
      final db = AppDatabase.forTesting(schema.newConnection().executor);
      await verifier.migrateAndValidate(db, 20);

      // Everything must still be here, unchanged.
      Future<int> count(String table) async {
        final row =
            await db.customSelect('SELECT COUNT(*) c FROM $table').getSingle();
        return row.data['c'] as int;
      }

      expect(await count('properties'), 1);
      expect(await count('rooms'), 1);
      expect(await count('tenants'), 1);
      expect(await count('occupancies'), 1);
      expect(await count('bills'), 1);
      expect(await count('payments'), 1);

      final property = await db
          .customSelect('SELECT name FROM properties WHERE id = 1')
          .getSingle();
      expect(property.data['name'], 'Heritage Villa');

      final tenant = await db
          .customSelect('SELECT name, phone FROM tenants WHERE id = 1')
          .getSingle();
      expect(tenant.data['name'], 'Migration Tenant');
      expect(tenant.data['phone'], '9876512345');

      final bill = await db
          .customSelect('SELECT amount, bill_type FROM bills WHERE id = 1')
          .getSingle();
      expect(bill.data['amount'], 10000.0);
      expect(bill.data['bill_type'], 'rent');

      final payment = await db
          .customSelect('SELECT amount, payment_mode FROM payments WHERE id = 1')
          .getSingle();
      expect(payment.data['amount'], 4000.0);
      expect(payment.data['payment_mode'], 'upi');

      final integrity =
          await db.customSelect('PRAGMA integrity_check').getSingle();
      expect(integrity.data.values.first, 'ok');

      await db.close();
    });
  });
}
