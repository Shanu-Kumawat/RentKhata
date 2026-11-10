// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant_dao.dart';

// ignore_for_file: type=lint
mixin _$TenantDaoMixin on DatabaseAccessor<AppDatabase> {
  $TenantsTable get tenants => attachedDatabase.tenants;
  $CustomFieldsTable get customFields => attachedDatabase.customFields;
  $PropertiesTable get properties => attachedDatabase.properties;
  $RoomsTable get rooms => attachedDatabase.rooms;
  $OccupanciesTable get occupancies => attachedDatabase.occupancies;
  $FamilyMembersTable get familyMembers => attachedDatabase.familyMembers;
  TenantDaoManager get managers => TenantDaoManager(this);
}

class TenantDaoManager {
  final _$TenantDaoMixin _db;
  TenantDaoManager(this._db);
  $$TenantsTableTableManager get tenants =>
      $$TenantsTableTableManager(_db.attachedDatabase, _db.tenants);
  $$CustomFieldsTableTableManager get customFields =>
      $$CustomFieldsTableTableManager(_db.attachedDatabase, _db.customFields);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db.attachedDatabase, _db.properties);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db.attachedDatabase, _db.rooms);
  $$OccupanciesTableTableManager get occupancies =>
      $$OccupanciesTableTableManager(_db.attachedDatabase, _db.occupancies);
  $$FamilyMembersTableTableManager get familyMembers =>
      $$FamilyMembersTableTableManager(_db.attachedDatabase, _db.familyMembers);
}
