// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Room {

 int get id; int get propertyId; String get roomNumber; double get baseRent; bool get hasElectricityMeter; double get currentElectricityRate; DateTime get createdAt; String? get propertyName; String? get currentTenantName; int? get currentOccupancyId; bool get isOccupied; bool get isArchived;
/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomCopyWith<Room> get copyWith => _$RoomCopyWithImpl<Room>(this as Room, _$identity);

  /// Serializes this Room to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Room;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Room&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.propertyId, _this.propertyId) || other.propertyId == _this.propertyId)&&(identical(other.roomNumber, _this.roomNumber) || other.roomNumber == _this.roomNumber)&&(identical(other.baseRent, _this.baseRent) || other.baseRent == _this.baseRent)&&(identical(other.hasElectricityMeter, _this.hasElectricityMeter) || other.hasElectricityMeter == _this.hasElectricityMeter)&&(identical(other.currentElectricityRate, _this.currentElectricityRate) || other.currentElectricityRate == _this.currentElectricityRate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.currentTenantName, _this.currentTenantName) || other.currentTenantName == _this.currentTenantName)&&(identical(other.currentOccupancyId, _this.currentOccupancyId) || other.currentOccupancyId == _this.currentOccupancyId)&&(identical(other.isOccupied, _this.isOccupied) || other.isOccupied == _this.isOccupied)&&(identical(other.isArchived, _this.isArchived) || other.isArchived == _this.isArchived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Room;
  return Object.hash(runtimeType,_this.id,_this.propertyId,_this.roomNumber,_this.baseRent,_this.hasElectricityMeter,_this.currentElectricityRate,_this.createdAt,_this.propertyName,_this.currentTenantName,_this.currentOccupancyId,_this.isOccupied,_this.isArchived);
}

@override
String toString() {
  final _this = this as Room;
  return 'Room(id: ${_this.id}, propertyId: ${_this.propertyId}, roomNumber: ${_this.roomNumber}, baseRent: ${_this.baseRent}, hasElectricityMeter: ${_this.hasElectricityMeter}, currentElectricityRate: ${_this.currentElectricityRate}, createdAt: ${_this.createdAt}, propertyName: ${_this.propertyName}, currentTenantName: ${_this.currentTenantName}, currentOccupancyId: ${_this.currentOccupancyId}, isOccupied: ${_this.isOccupied}, isArchived: ${_this.isArchived})';
}


}

/// @nodoc
abstract mixin class $RoomCopyWith<$Res>  {
  factory $RoomCopyWith(Room value, $Res Function(Room) _then) = _$RoomCopyWithImpl;
@useResult
$Res call({
 int id, int propertyId, String roomNumber, double baseRent, bool hasElectricityMeter, double currentElectricityRate, DateTime createdAt, String? propertyName, String? currentTenantName, int? currentOccupancyId, bool isOccupied, bool isArchived
});




}
/// @nodoc
class _$RoomCopyWithImpl<$Res>
    implements $RoomCopyWith<$Res> {
  _$RoomCopyWithImpl(this._self, this._then);

  final Room _self;
  final $Res Function(Room) _then;

/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? propertyId = null,Object? roomNumber = null,Object? baseRent = null,Object? hasElectricityMeter = null,Object? currentElectricityRate = null,Object? createdAt = null,Object? propertyName = freezed,Object? currentTenantName = freezed,Object? currentOccupancyId = freezed,Object? isOccupied = null,Object? isArchived = null,}) {
  return _then(Room(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as int,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,baseRent: null == baseRent ? _self.baseRent : baseRent // ignore: cast_nullable_to_non_nullable
as double,hasElectricityMeter: null == hasElectricityMeter ? _self.hasElectricityMeter : hasElectricityMeter // ignore: cast_nullable_to_non_nullable
as bool,currentElectricityRate: null == currentElectricityRate ? _self.currentElectricityRate : currentElectricityRate // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,currentTenantName: freezed == currentTenantName ? _self.currentTenantName : currentTenantName // ignore: cast_nullable_to_non_nullable
as String?,currentOccupancyId: freezed == currentOccupancyId ? _self.currentOccupancyId : currentOccupancyId // ignore: cast_nullable_to_non_nullable
as int?,isOccupied: null == isOccupied ? _self.isOccupied : isOccupied // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Room].
extension RoomPatterns on Room {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Room value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Room() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Room value)  $default,){
final _that = this;
switch (_that) {
case _Room():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Room value)?  $default,){
final _that = this;
switch (_that) {
case _Room() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int propertyId,  String roomNumber,  double baseRent,  bool hasElectricityMeter,  double currentElectricityRate,  DateTime createdAt,  String? propertyName,  String? currentTenantName,  int? currentOccupancyId,  bool isOccupied,  bool isArchived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Room() when $default != null:
return $default(_that.id,_that.propertyId,_that.roomNumber,_that.baseRent,_that.hasElectricityMeter,_that.currentElectricityRate,_that.createdAt,_that.propertyName,_that.currentTenantName,_that.currentOccupancyId,_that.isOccupied,_that.isArchived);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int propertyId,  String roomNumber,  double baseRent,  bool hasElectricityMeter,  double currentElectricityRate,  DateTime createdAt,  String? propertyName,  String? currentTenantName,  int? currentOccupancyId,  bool isOccupied,  bool isArchived)  $default,) {final _that = this;
switch (_that) {
case _Room():
return $default(_that.id,_that.propertyId,_that.roomNumber,_that.baseRent,_that.hasElectricityMeter,_that.currentElectricityRate,_that.createdAt,_that.propertyName,_that.currentTenantName,_that.currentOccupancyId,_that.isOccupied,_that.isArchived);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int propertyId,  String roomNumber,  double baseRent,  bool hasElectricityMeter,  double currentElectricityRate,  DateTime createdAt,  String? propertyName,  String? currentTenantName,  int? currentOccupancyId,  bool isOccupied,  bool isArchived)?  $default,) {final _that = this;
switch (_that) {
case _Room() when $default != null:
return $default(_that.id,_that.propertyId,_that.roomNumber,_that.baseRent,_that.hasElectricityMeter,_that.currentElectricityRate,_that.createdAt,_that.propertyName,_that.currentTenantName,_that.currentOccupancyId,_that.isOccupied,_that.isArchived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Room implements Room {
  const _Room({required this.id, required this.propertyId, required this.roomNumber, this.baseRent = 0.0, this.hasElectricityMeter = false, this.currentElectricityRate = 7.0, required this.createdAt, this.propertyName, this.currentTenantName, this.currentOccupancyId, this.isOccupied = false, this.isArchived = false});
  factory _Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);

@override final  int id;
@override final  int propertyId;
@override final  String roomNumber;
@override@JsonKey() final  double baseRent;
@override@JsonKey() final  bool hasElectricityMeter;
@override@JsonKey() final  double currentElectricityRate;
@override final  DateTime createdAt;
@override final  String? propertyName;
@override final  String? currentTenantName;
@override final  int? currentOccupancyId;
@override@JsonKey() final  bool isOccupied;
@override@JsonKey() final  bool isArchived;

/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomCopyWith<_Room> get copyWith => __$RoomCopyWithImpl<_Room>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Room&&(identical(other.id, id) || other.id == id)&&(identical(other.propertyId, propertyId) || other.propertyId == propertyId)&&(identical(other.roomNumber, roomNumber) || other.roomNumber == roomNumber)&&(identical(other.baseRent, baseRent) || other.baseRent == baseRent)&&(identical(other.hasElectricityMeter, hasElectricityMeter) || other.hasElectricityMeter == hasElectricityMeter)&&(identical(other.currentElectricityRate, currentElectricityRate) || other.currentElectricityRate == currentElectricityRate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.currentTenantName, currentTenantName) || other.currentTenantName == currentTenantName)&&(identical(other.currentOccupancyId, currentOccupancyId) || other.currentOccupancyId == currentOccupancyId)&&(identical(other.isOccupied, isOccupied) || other.isOccupied == isOccupied)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,propertyId,roomNumber,baseRent,hasElectricityMeter,currentElectricityRate,createdAt,propertyName,currentTenantName,currentOccupancyId,isOccupied,isArchived);
}

@override
String toString() {
    return 'Room(id: $id, propertyId: $propertyId, roomNumber: $roomNumber, baseRent: $baseRent, hasElectricityMeter: $hasElectricityMeter, currentElectricityRate: $currentElectricityRate, createdAt: $createdAt, propertyName: $propertyName, currentTenantName: $currentTenantName, currentOccupancyId: $currentOccupancyId, isOccupied: $isOccupied, isArchived: $isArchived)';
}


}

/// @nodoc
abstract mixin class _$RoomCopyWith<$Res> implements $RoomCopyWith<$Res> {
  factory _$RoomCopyWith(_Room value, $Res Function(_Room) _then) = __$RoomCopyWithImpl;
@override @useResult
$Res call({
 int id, int propertyId, String roomNumber, double baseRent, bool hasElectricityMeter, double currentElectricityRate, DateTime createdAt, String? propertyName, String? currentTenantName, int? currentOccupancyId, bool isOccupied, bool isArchived
});




}
/// @nodoc
class __$RoomCopyWithImpl<$Res>
    implements _$RoomCopyWith<$Res> {
  __$RoomCopyWithImpl(this._self, this._then);

  final _Room _self;
  final $Res Function(_Room) _then;

/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? propertyId = null,Object? roomNumber = null,Object? baseRent = null,Object? hasElectricityMeter = null,Object? currentElectricityRate = null,Object? createdAt = null,Object? propertyName = freezed,Object? currentTenantName = freezed,Object? currentOccupancyId = freezed,Object? isOccupied = null,Object? isArchived = null,}) {
  return _then(_Room(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as int,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,baseRent: null == baseRent ? _self.baseRent : baseRent // ignore: cast_nullable_to_non_nullable
as double,hasElectricityMeter: null == hasElectricityMeter ? _self.hasElectricityMeter : hasElectricityMeter // ignore: cast_nullable_to_non_nullable
as bool,currentElectricityRate: null == currentElectricityRate ? _self.currentElectricityRate : currentElectricityRate // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,currentTenantName: freezed == currentTenantName ? _self.currentTenantName : currentTenantName // ignore: cast_nullable_to_non_nullable
as String?,currentOccupancyId: freezed == currentOccupancyId ? _self.currentOccupancyId : currentOccupancyId // ignore: cast_nullable_to_non_nullable
as int?,isOccupied: null == isOccupied ? _self.isOccupied : isOccupied // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
