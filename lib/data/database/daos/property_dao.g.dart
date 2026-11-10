// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_dao.dart';

// ignore_for_file: type=lint
mixin _$PropertyDaoMixin on DatabaseAccessor<AppDatabase> {
  $PropertiesTable get properties => attachedDatabase.properties;
  $RoomsTable get rooms => attachedDatabase.rooms;
  $TenantsTable get tenants => attachedDatabase.tenants;
  $OccupanciesTable get occupancies => attachedDatabase.occupancies;
  PropertyDaoManager get managers => PropertyDaoManager(this);
}

class PropertyDaoManager {
  final _$PropertyDaoMixin _db;
  PropertyDaoManager(this._db);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db.attachedDatabase, _db.properties);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db.attachedDatabase, _db.rooms);
  $$TenantsTableTableManager get tenants =>
      $$TenantsTableTableManager(_db.attachedDatabase, _db.tenants);
  $$OccupanciesTableTableManager get occupancies =>
      $$OccupanciesTableTableManager(_db.attachedDatabase, _db.occupancies);
}
