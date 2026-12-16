/// Service-layer E2E harness.
///
/// Runs the REAL production stack headlessly: a real Drift database on a real
/// file (same schema + migrations), the real repositories, and the real
/// services, wired exactly as `repository_providers.dart` wires them in the
/// app. The only overrides are environmental: paths point into an isolated
/// temp directory so nothing on the host is touched.
///
/// NOTE: the legacy tests under `test/core` and `test/services` are stale and
/// not trusted. This suite re-derives expected behavior from production code
/// paths only.
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:rent_khata/application/providers/database_provider.dart';
import 'package:rent_khata/core/constants/app_constants.dart';
import 'package:rent_khata/data/database/app_database.dart';
import 'package:rent_khata/data/repositories/billing_repository_impl.dart';
import 'package:rent_khata/data/repositories/expense_repository_impl.dart';
import 'package:rent_khata/data/repositories/landlord_repository_impl.dart';
import 'package:rent_khata/data/repositories/property_repository_impl.dart';
import 'package:rent_khata/data/repositories/tenant_repository_impl.dart';
import 'package:rent_khata/services/backup_service.dart';
import 'package:rent_khata/services/image_service.dart';
import 'package:rent_khata/services/invoice_pdf_service.dart';

/// Fake path_provider that keeps every service inside [root].
class _FakePathProvider extends PathProviderPlatform {
  final String root;
  _FakePathProvider(this.root);

  @override
  Future<String> getApplicationDocumentsPath() async => root;

  @override
  Future<String> getApplicationSupportPath() async => '$root/support';

  @override
  Future<String> getTemporaryPath() async => '$root/tmp';

  @override
  Future<String> getDownloadsPath() async => '$root/downloads';

  @override
  Future<String> getExternalStoragePath() async => '$root/external';

  @override
  Future<List<String>> getExternalStoragePaths({
    dynamic type,
  }) async =>
      ['$root/external'];

  @override
  Future<List<String>?> getExternalCachePaths() async => ['$root/external_cache'];

  @override
  Future<String> getLibraryPath() async => '$root/library';
}

/// An isolated, fully-real instance of the app's data layer.
class E2eApp {
  ProviderContainer? _container;
  AppDatabase? _db;
  Directory? _dir;

  /// Directory playing the role of the app's documents directory.
  Directory get appDir => _dir!;

  ProviderContainer get container => _container!;
  AppDatabase get db => _db!;

  /// Boots a fresh, empty environment.
  Future<void> start() async {
    _dir = await Directory.systemTemp.createTemp('rentkhata_e2e_');

    // All platform paths resolve inside the temp dir, so services that use
    // path_provider (BackupService, InvoicePdfService, ImageService) see the
    // same world the repositories see.
    PathProviderPlatform.instance = _FakePathProvider(appDir.path);
    // The real app dir always exists; pre-create the standard subdirs so
    // services writing into e.g. getTemporaryDirectory() never hit ENOENT.
    for (final sub in ['tmp', 'support', 'downloads', 'external']) {
      Directory('${appDir.path}/$sub').createSync(recursive: true);
    }
    ImageService.appDocumentDirPath = appDir.path;

    // The database file must live where BackupService expects it.
    final dbFile = File('${appDir.path}/${DbConstants.databaseName}');
    _db = AppDatabase.forTesting(NativeDatabase(dbFile));

    // Force open + onCreate migrations now (drift opens lazily).
    await _db!.customSelect('SELECT 1').getSingle();

    _container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(_db!)],
    );
  }

  // ── Repositories (constructed exactly like repository_providers.dart) ──

  PropertyRepositoryImpl get propertyRepo => PropertyRepositoryImpl(
        db.propertyDao,
        db.tenantDao,
      );

  TenantRepositoryImpl get tenantRepo =>
      TenantRepositoryImpl(db.tenantDao, db.propertyDao, db.documentDao);

  BillingRepositoryImpl get billingRepo => BillingRepositoryImpl(
        db.billingDao,
        db.tenantDao,
        db.propertyDao,
      );

  ExpenseRepositoryImpl get expenseRepo => ExpenseRepositoryImpl(db.expenseDao);

  LandlordRepositoryImpl get landlordRepo =>
      LandlordRepositoryImpl(db.landlordDao);

  // ── Services ──

  BackupService get backupService => BackupService(db);
  InvoicePdfService get invoicePdfService => InvoicePdfService();

  /// Closes a DB without deleting the environment (used by restore tests that
  /// re-open the same file).
  Future<void> closeDatabase() => _db!.close();

  /// Re-opens a database on the same file after a restore, and rebuilds the
  /// container on top of it.
  Future<void> reopenDatabase() async {
    final dbFile = File('${appDir.path}/${DbConstants.databaseName}');
    _db = AppDatabase.forTesting(NativeDatabase(dbFile));
    await _db!.customSelect('SELECT 1').getSingle();
    _container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(_db!)],
    );
  }

  /// Tears everything down and deletes the isolated environment.
  Future<void> stop() async {
    _container?.dispose();
    await _db?.close();
    final dir = _dir;
    _dir = null;
    if (dir != null && await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }
}
