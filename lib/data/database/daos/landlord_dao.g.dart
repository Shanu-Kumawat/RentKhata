// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'landlord_dao.dart';

// ignore_for_file: type=lint
mixin _$LandlordDaoMixin on DatabaseAccessor<AppDatabase> {
  $LandlordsTable get landlords => attachedDatabase.landlords;
  LandlordDaoManager get managers => LandlordDaoManager(this);
}

class LandlordDaoManager {
  final _$LandlordDaoMixin _db;
  LandlordDaoManager(this._db);
  $$LandlordsTableTableManager get landlords =>
      $$LandlordsTableTableManager(_db.attachedDatabase, _db.landlords);
}
