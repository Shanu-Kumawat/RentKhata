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
    for (final version in [1, 5, 10, 13, 16, 18, 19, 20]) {
      test('v$version → v21 migrates and validates cleanly', () async {
        final schema = await verifier.schemaAt(version);
        // ignore: avoid_print
        print('T13: schemaAt($version) ok, opening AppDatabase');
        try {
          final db = AppDatabase.forTesting(schema.newConnection().executor);
          // Runs every onUpgrade step from v$version to 19 and then checks
          // the final schema against the v19 expectation.
          // ignore: avoid_print
          print('T13: v$version starting migrateAndValidate');
          await verifier.migrateAndValidate(db, 21);
          // ignore: avoid_print
          print('T13: v$version migrated OK');
          await db.close();
        } finally {
          schema.close();
        }
      });
    }

    test('v20 → v21: legacy owes rows are backfilled from settlement notes',
        () async {
      final schema = await verifier.schemaAt(20);
      try {
        final raw = schema.rawDatabase;

        // A pre-v21 row: settled, refund clamped to 0, owes-figure only in
        // the notes text (exactly what the old move-out flow wrote).
        final epoch = DateTime(2026, 1, 1).millisecondsSinceEpoch ~/ 1000;
        raw.execute(
          "INSERT INTO properties (id, name, created_at) VALUES (1, 'P', $epoch)",
        );
        raw.execute(
          "INSERT INTO rooms (id, property_id, room_number, base_rent, "
          "has_electricity_meter, current_electricity_rate, created_at) "
          "VALUES (1, 1, '1', 10000.0, 0, 7.0, $epoch)",
        );
        raw.execute(
          "INSERT INTO tenants (id, name, is_police_verified, created_at) "
          "VALUES (1, 'T', 0, $epoch)",
        );
        raw.execute(
          "INSERT INTO occupancies (id, room_id, tenant_id, move_in_date, "
          "agreed_rent, security_deposit, is_active, deposit_status, "
          "is_settled, deposit_returned_amount, settlement_notes) "
          "VALUES (1, 1, 1, $epoch, 10000.0, 20000.0, 0, 'returned', 1, 0, "
          "'Bill Deductions: ₹ 27,000; Refund: ₹ -7,000')",
        );
        // A genuinely-zero-refund row must NOT be touched.
        raw.execute(
          "INSERT INTO occupancies (id, room_id, tenant_id, move_in_date, "
          "agreed_rent, security_deposit, is_active, deposit_status, "
          "is_settled, deposit_returned_amount, settlement_notes) "
          "VALUES (2, 1, 1, $epoch, 10000.0, 10000.0, 0, 'returned', 1, 0, "
          "'Bill Deductions: ₹ 10,000; Refund: ₹ 0')",
        );

        final db = AppDatabase.forTesting(schema.newConnection().executor);
        await verifier.migrateAndValidate(db, 21);

        final owes = await db.customSelect(
          'SELECT deposit_status, deposit_returned_amount FROM occupancies '
          'WHERE id = 1',
        ).getSingle();
        expect(owes.data['deposit_status'], 'owes',
            reason: 'the owes figure must become structured data');
        expect(owes.data['deposit_returned_amount'], -7000.0);

        final zero = await db.customSelect(
          'SELECT deposit_status, deposit_returned_amount FROM occupancies '
          'WHERE id = 2',
        ).getSingle();
        expect(zero.data['deposit_status'], 'returned',
            reason: 'genuinely-zero refunds must stay returned');
        expect(zero.data['deposit_returned_amount'], 0.0);

        await db.close();
      } finally {
        schema.close();
      }
    });

    test('v1 → v21: user data survives the full journey', () async {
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
      await verifier.migrateAndValidate(db, 21);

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
