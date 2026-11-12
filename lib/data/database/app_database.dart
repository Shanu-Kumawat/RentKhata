/// Main Drift database definition for RentKhata.
library;

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

// Tables
import 'tables/landlord_table.dart';
import 'tables/property_table.dart';
import 'tables/room_table.dart';
import 'tables/tenant_table.dart';
import 'tables/custom_field_table.dart';
import 'tables/occupancy_table.dart';
import 'tables/bill_table.dart';
import 'tables/payment_table.dart';
import 'tables/electricity_rate_table.dart';
import 'tables/family_member_table.dart';
import 'tables/deposit_transaction_table.dart';
import 'tables/meter_photo_table.dart';
import 'tables/auto_bill_setting_table.dart';
import 'tables/notification_setting_table.dart';
import 'tables/audit_log_table.dart';
import 'tables/message_template_table.dart';
import 'tables/bill_settings_table.dart';
import 'tables/document_table.dart';
import 'tables/biometric_settings_table.dart';
import 'tables/expense_table.dart';
import '../../domain/entities/occupancy.dart';
import '../../domain/entities/document.dart';

// DAOs
import 'daos/landlord_dao.dart';
import 'daos/property_dao.dart';
import 'daos/tenant_dao.dart';
import 'daos/billing_dao.dart';
import 'daos/document_dao.dart';
import 'daos/expense_dao.dart';

part 'app_database.g.dart';

/// The main database for RentKhata.
@DriftDatabase(
  tables: [
    Landlords,
    Properties,
    Rooms,
    Tenants,
    CustomFields,
    Occupancies,
    Bills,
    Payments,
    ElectricityRates,
    FamilyMembers,
    DepositTransactions,
    MeterPhotos,
    AutoBillSettings,
    NotificationSettings,
    AuditLogs,
    MessageTemplates,
    BillSettings,
    Documents,
    BiometricSettings,
    Expenses,
  ],
  daos: [
    LandlordDao,
    PropertyDao,
    TenantDao,
    BillingDao,
    DocumentDao,
    ExpenseDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// For testing with a custom executor
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 21;

  /// Adds [column] to [table] only when it doesn't already exist.
  ///
  /// Migration steps create tables with the CURRENT table definitions, so a
  /// later addColumn for a column that definition already contains would
  /// throw "duplicate column name" — e.g. a v1 database upgrading straight
  /// to the latest version creates family_members with age/gender at step
  /// 2, which step 4 would otherwise re-add and crash the upgrade.
  Future<void> _addColumnIfAbsent(
    Migrator m,
    TableInfo table,
    GeneratedColumn<Object> column,
  ) async {
    final cols =
        await customSelect('PRAGMA table_info(${table.actualTableName})').get();
    final exists = cols.any((row) => row.data['name'] == column.name);
    if (!exists) {
      await m.addColumn(table, column);
    }
  }

  /// Returns true when [column] exists on [table].
  Future<bool> _hasColumn(String tableName, String columnName) async {
    final cols = await customSelect('PRAGMA table_info($tableName)').get();
    return cols.any((row) => row.data['name'] == columnName);
  }

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        // Insert default electricity rate
        await into(electricityRates).insert(
          ElectricityRatesCompanion.insert(
            ratePerUnit: 7.0,
            effectiveFrom: DateTime.now(),
          ),
        );
        // Insert default bill settings
        await into(billSettings).insert(BillSettingsCompanion.insert());
        // Insert default message templates
        await into(messageTemplates).insert(
          MessageTemplatesCompanion.insert(
            templateType: TemplateType.invoice,
            name: 'Default Invoice',
            body: '''Dear {tenantName},

Your {billType} bill for {period} is ready.

Bill #: {billNumber}
Amount: ₹{amount}
Due Date: {dueDate}

Please make the payment at your earliest convenience.

Thank you,
{landlordName}''',
            isDefault: const Value(true),
          ),
        );
        await into(messageTemplates).insert(
          MessageTemplatesCompanion.insert(
            templateType: TemplateType.receipt,
            name: 'Default Receipt',
            body: '''Dear {tenantName},

Payment Received!

Bill: {billType} - {period}
Amount: ₹{amount}
Payment Mode: {paymentMode}

Thank you for your payment.

{landlordName}''',
            isDefault: const Value(true),
          ),
        );
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // Add new tables
          await m.createTable(familyMembers);
          await m.createTable(depositTransactions);
          await m.createTable(meterPhotos);
          await m.createTable(autoBillSettings);
          await m.createTable(notificationSettings);

          // Add new columns to bills
          await _addColumnIfAbsent(m, bills, bills.periodStartDate);
          await _addColumnIfAbsent(m, bills, bills.periodEndDate);

          // Add new columns to occupancies
          await _addColumnIfAbsent(m, occupancies, occupancies.depositStatus);
          await _addColumnIfAbsent(m, occupancies, occupancies.depositReceivedDate);
          await _addColumnIfAbsent(m, occupancies, occupancies.depositReturnedDate);
          await _addColumnIfAbsent(m, occupancies, occupancies.depositReturnedAmount);
        }
        if (from < 3) {
          // Add new tenant profile columns
          await _addColumnIfAbsent(m, tenants, tenants.fatherName);
          await _addColumnIfAbsent(m, tenants, tenants.age);
          await _addColumnIfAbsent(m, tenants, tenants.gender);
          await _addColumnIfAbsent(m, tenants, tenants.secondaryPhone);
          await _addColumnIfAbsent(m, tenants, tenants.permanentAddressLine);
          await _addColumnIfAbsent(m, tenants, tenants.permanentCity);
          await _addColumnIfAbsent(m, tenants, tenants.permanentState);
          await _addColumnIfAbsent(m, tenants, tenants.permanentPincode);
          await _addColumnIfAbsent(m, tenants, tenants.companyName);
          await _addColumnIfAbsent(m, tenants, tenants.officeAddress);
          await _addColumnIfAbsent(m, tenants, tenants.aadhaarFrontPhotoPath);
          await _addColumnIfAbsent(m, tenants, tenants.aadhaarBackPhotoPath);
          await _addColumnIfAbsent(m, tenants, tenants.introducerName);
          await _addColumnIfAbsent(m, tenants, tenants.introducerAddress);
          await _addColumnIfAbsent(m, tenants, tenants.introducerPhone);

          // Add new family member columns
          await _addColumnIfAbsent(m, familyMembers, familyMembers.age);
          await _addColumnIfAbsent(m, familyMembers, familyMembers.gender);
        }
        if (from < 4) {
          // Migrate family_members from tenant-linked to occupancy-linked.
          // This is a major schema change for occupancy-centric architecture.
          //
          // Only v2/v3 databases carry the tenant-linked layout: v1 predates
          // the table entirely (step 2 just created it occupancy-linked with
          // the current definition) and >=v4 is already occupancy-linked.
          // Running this against either would reference fm.tenant_id, which
          // does not exist there, and crash the whole upgrade.
          final isTenantLinkedLayout =
              await _hasColumn('family_members', 'tenant_id') &&
              !await _hasColumn('family_members', 'occupancy_id');

          if (isTenantLinkedLayout) {
          // Step 1: Create new table with occupancyId
          await customStatement('''
            CREATE TABLE family_members_new (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              occupancy_id INTEGER NOT NULL REFERENCES occupancies(id),
              name TEXT NOT NULL,
              relationship TEXT NOT NULL,
              phone TEXT,
              aadhar_number TEXT,
              age INTEGER,
              gender TEXT,
              created_at INTEGER NOT NULL DEFAULT (strftime('%s', 'now') * 1000)
            )
          ''');

          // Step 2: Migrate existing data - link family members to tenant's
          // most recent (preferably active) occupancy
          await customStatement('''
            INSERT INTO family_members_new 
              (id, occupancy_id, name, relationship, phone, aadhar_number, age, gender, created_at)
            SELECT 
              fm.id,
              COALESCE(
                (SELECT o.id FROM occupancies o 
                 WHERE o.tenant_id = fm.tenant_id 
                 ORDER BY o.is_active DESC, o.move_in_date DESC 
                 LIMIT 1),
                0
              ) as occupancy_id,
              fm.name,
              fm.relationship,
              fm.phone,
              fm.aadhar_number,
              fm.age,
              fm.gender,
              fm.created_at
            FROM family_members fm
            WHERE EXISTS (
              SELECT 1 FROM occupancies o WHERE o.tenant_id = fm.tenant_id
            )
          ''');

          // Step 3: Drop old table and rename new one
          await customStatement('DROP TABLE family_members');
          await customStatement(
            'ALTER TABLE family_members_new RENAME TO family_members',
          );
          }
        }
        if (from < 5) {
          // Add settlement columns to occupancies
          await _addColumnIfAbsent(m, occupancies, occupancies.deductionAmount);
          await _addColumnIfAbsent(m, occupancies, occupancies.deductionReason);
          await _addColumnIfAbsent(m, occupancies, occupancies.settlementNotes);
          await _addColumnIfAbsent(m, occupancies, occupancies.isSettled);
        }
        if (from < 6) {
          // Create new billing system tables
          await m.createTable(auditLogs);
          await m.createTable(messageTemplates);
          await m.createTable(billSettings);

          // Add new columns to bills
          await _addColumnIfAbsent(m, bills, bills.billNumber);
          await _addColumnIfAbsent(m, bills, bills.status);

          // payments.created_at carries a non-constant default
          // (currentDateAndTime); SQLite rejects that in ALTER TABLE ADD
          // COLUMN, so recreate the table when the column is missing —
          // TableMigration preserves every existing payment row.
          if (!await _hasColumn('payments', 'created_at')) {
            await m.alterTable(
              TableMigration(payments, newColumns: [
                payments.createdAt,
                payments.updatedAt,
                payments.originalAmount,
              ]),
            );
          }

          // Insert default bill settings
          await into(billSettings).insert(BillSettingsCompanion.insert());

          // Insert default message templates
          await into(messageTemplates).insert(
            MessageTemplatesCompanion.insert(
              templateType: TemplateType.invoice,
              name: 'Default Invoice',
              body: '''Dear {tenantName},

Your {billType} bill for {period} is ready.

Bill #: {billNumber}
Amount: ₹{amount}
Due Date: {dueDate}

Please make the payment at your earliest convenience.

Thank you,
{landlordName}''',
              isDefault: const Value(true),
            ),
          );

          await into(messageTemplates).insert(
            MessageTemplatesCompanion.insert(
              templateType: TemplateType.receipt,
              name: 'Default Receipt',
              body: '''Dear {tenantName},

Payment Received!

Bill: {billType} - {period}
Amount: ₹{amount}
Payment Mode: {paymentMode}

Thank you for your payment.

{landlordName}''',
              isDefault: const Value(true),
            ),
          );

          // Generate bill numbers for existing bills
          await customStatement('''
            UPDATE bills 
            SET bill_number = 'INV-' || 
              substr('0000' || billing_year, -4) || 
              substr('00' || billing_month, -2) || '-' ||
              substr('0000' || id, -4),
            status = CASE 
              WHEN id IN (
                SELECT b.id FROM bills b
                LEFT JOIN payments p ON p.bill_id = b.id
                GROUP BY b.id
                HAVING COALESCE(SUM(p.amount), 0) >= b.amount
              ) THEN 'paid'
              WHEN id IN (
                SELECT b.id FROM bills b
                LEFT JOIN payments p ON p.bill_id = b.id
                GROUP BY b.id
                HAVING COALESCE(SUM(p.amount), 0) > 0
              ) THEN 'partial'
              ELSE 'draft'
            END
            WHERE bill_number IS NULL
          ''');
        }
        if (from < 7) {
          // Add new BillSettings columns for date_to_date billing
          await _addColumnIfAbsent(m, billSettings, billSettings.dueSoonThresholdDays);
          await _addColumnIfAbsent(m, billSettings, billSettings.rentUsesDateToDate);
          await _addColumnIfAbsent(m, 
            billSettings,
            billSettings.electricityUsesDateToDate,
          );
          await _addColumnIfAbsent(m, billSettings, billSettings.waterUsesDateToDate);
          await _addColumnIfAbsent(m, 
            billSettings,
            billSettings.maintenanceUsesDateToDate,
          );
          await _addColumnIfAbsent(m, billSettings, billSettings.otherUsesDateToDate);
        }
        if (from < 8) {
          // Add billingStartDate to occupancies for existing tenant support
          await _addColumnIfAbsent(m, occupancies, occupancies.billingStartDate);
        }
        if (from < 9) {
          // Add notification_hour column to notification_settings table.
          // Guarded: step 2 creates the table with the current definition,
          // which already contains this column for v1 upgraders.
          await _addColumnIfAbsent(
            m,
            notificationSettings,
            notificationSettings.notificationHour,
          );
        }
        if (from < 10) {
          // Add signature_path to landlords table
          await _addColumnIfAbsent(m, landlords, landlords.signaturePath);
        }
        if (from < 12) {
          // Add Documents table for tenant document management
          await m.createTable(documents);
        }
        if (from < 13) {
          // Add biometric settings table for app lock
          await m.createTable(biometricSettings);
          // Insert default settings (disabled)
          await into(
            biometricSettings,
          ).insert(BiometricSettingsCompanion.insert());
        }
        if (from < 14) {
          // Add agreementEndDate to occupancies
          await _addColumnIfAbsent(m, occupancies, occupancies.agreementEndDate);
        }
        if (from < 15) {
          // Add Expense Tracking table (initial migration)
          try {
            await m.createTable(expenses);
          } catch (_) {
            // Table may already exist from a prior schema - handled in v16
          }
        }
        if (from < 16) {
          // Recreate expenses table with correct schema
          // (previous v15 may have had a different column layout)
          await customStatement('DROP TABLE IF EXISTS expenses');
          await m.createTable(expenses);
        }
        if (from < 17) {
          // Clear old message templates to migrate to the new 2-template system
          await customStatement('DELETE FROM message_templates');
        }
        if (from < 18) {
          // Rename anniversary billing columns to date-to-date. Only
          // v10-v17 databases carry the anniversary names: older ones got
          // the date-to-date names directly (step 7 uses the current
          // definition) and >=v18 already renamed them. Renaming a column
          // that does not exist crashes the upgrade.
          Future<void> renameIfPresent(
              String fromCol,
              GeneratedColumn<Object> toCol,
            ) async {
            if (await _hasColumn('bill_settings', fromCol)) {
              await m.renameColumn(billSettings, fromCol, toCol);
            }
          }
          await renameIfPresent('rent_uses_anniversary', billSettings.rentUsesDateToDate);
          await renameIfPresent('electricity_uses_anniversary', billSettings.electricityUsesDateToDate);
          await renameIfPresent('water_uses_anniversary', billSettings.waterUsesDateToDate);
          await renameIfPresent('maintenance_uses_anniversary', billSettings.maintenanceUsesDateToDate);
          await renameIfPresent('other_uses_anniversary', billSettings.otherUsesDateToDate);
        }
        if (from < 19) {
          // Add isArchived columns
          await _addColumnIfAbsent(m, properties, properties.isArchived);
          await _addColumnIfAbsent(m, rooms, rooms.isArchived);
          await _addColumnIfAbsent(m, tenants, tenants.isArchived);
        }
        if (from < 20) {
          // The water date-to-date default in the table definition changed
          // from false to true, but SQLite cannot ALTER a column DEFAULT.
          // Databases upgraded from <=v18 carry DEFAULT 0 while fresh
          // installs get DEFAULT 1. Recreate the table so the DDL matches
          // the current definition — TableMigration preserves every
          // existing row/value (a user's explicit water toggle survives).
          await m.alterTable(TableMigration(billSettings));
        }
        if (from < 21) {
          // One-time conversion of B6: before v21 a negative settlement
          // (tenant owes) was stored as depositReturnedAmount=0 with the
          // owed figure living ONLY inside the free-text settlement notes
          // ("...; Refund: ₹-N"). Backfill the structured columns from
          // those notes once, so the UI can stop parsing free text.
          final rows = await customSelect(
            "SELECT id, settlement_notes FROM occupancies "
            "WHERE is_settled = 1 "
            "AND (deposit_returned_amount IS NULL OR deposit_returned_amount = 0) "
            "AND settlement_notes LIKE '%Refund:%'",
          ).get();
          final regex = RegExp(r'-\s*[\d][\d.,]*');
          for (final row in rows) {
            final notes = row.data['settlement_notes'] as String?;
            if (notes == null) continue;
            final match = regex.firstMatch(notes.split('Refund:').last);
            if (match == null) continue;
            final owed =
                double.tryParse(match.group(0)!.replaceAll(',', '')) ?? 0;
            if (owed >= 0) continue;
            await customStatement(
              'UPDATE occupancies SET deposit_status = ?, '
              'deposit_returned_amount = ? WHERE id = ?',
              [DepositStatus.owes.name, owed, row.data['id']],
            );
          }
        }
      },
    );
  }

  /// Get the database file path
  static Future<String> getDatabasePath() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    return p.join(dbFolder.path, 'rent_khata.db');
  }
}

/// Open the database connection.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbPath = await AppDatabase.getDatabasePath();
    final file = File(dbPath);
    return NativeDatabase.createInBackground(file);
  });
}
