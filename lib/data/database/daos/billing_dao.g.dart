// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_dao.dart';

// ignore_for_file: type=lint
mixin _$BillingDaoMixin on DatabaseAccessor<AppDatabase> {
  $PropertiesTable get properties => attachedDatabase.properties;
  $RoomsTable get rooms => attachedDatabase.rooms;
  $TenantsTable get tenants => attachedDatabase.tenants;
  $OccupanciesTable get occupancies => attachedDatabase.occupancies;
  $BillsTable get bills => attachedDatabase.bills;
  $PaymentsTable get payments => attachedDatabase.payments;
  $ElectricityRatesTable get electricityRates =>
      attachedDatabase.electricityRates;
  $MeterPhotosTable get meterPhotos => attachedDatabase.meterPhotos;
  BillingDaoManager get managers => BillingDaoManager(this);
}

class BillingDaoManager {
  final _$BillingDaoMixin _db;
  BillingDaoManager(this._db);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db.attachedDatabase, _db.properties);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db.attachedDatabase, _db.rooms);
  $$TenantsTableTableManager get tenants =>
      $$TenantsTableTableManager(_db.attachedDatabase, _db.tenants);
  $$OccupanciesTableTableManager get occupancies =>
      $$OccupanciesTableTableManager(_db.attachedDatabase, _db.occupancies);
  $$BillsTableTableManager get bills =>
      $$BillsTableTableManager(_db.attachedDatabase, _db.bills);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db.attachedDatabase, _db.payments);
  $$ElectricityRatesTableTableManager get electricityRates =>
      $$ElectricityRatesTableTableManager(
        _db.attachedDatabase,
        _db.electricityRates,
      );
  $$MeterPhotosTableTableManager get meterPhotos =>
      $$MeterPhotosTableTableManager(_db.attachedDatabase, _db.meterPhotos);
}
