// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'occupancy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Occupancy {

 int get id; int get roomId; int get tenantId; DateTime get moveInDate; DateTime? get moveOutDate; DateTime? get agreementEndDate; double get agreedRent; double get securityDeposit; bool get isActive; DepositStatus get depositStatus; DateTime? get depositReceivedDate; DateTime? get depositReturnedDate; double? get depositReturnedAmount; double get deductionAmount; String? get deductionReason; String? get settlementNotes; bool get isSettled; DateTime? get billingStartDate; String? get roomNumber; String? get tenantName; String? get propertyName;
/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OccupancyCopyWith<Occupancy> get copyWith => _$OccupancyCopyWithImpl<Occupancy>(this as Occupancy, _$identity);

  /// Serializes this Occupancy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Occupancy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Occupancy&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.moveInDate, _this.moveInDate) || other.moveInDate == _this.moveInDate)&&(identical(other.moveOutDate, _this.moveOutDate) || other.moveOutDate == _this.moveOutDate)&&(identical(other.agreementEndDate, _this.agreementEndDate) || other.agreementEndDate == _this.agreementEndDate)&&(identical(other.agreedRent, _this.agreedRent) || other.agreedRent == _this.agreedRent)&&(identical(other.securityDeposit, _this.securityDeposit) || other.securityDeposit == _this.securityDeposit)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.depositStatus, _this.depositStatus) || other.depositStatus == _this.depositStatus)&&(identical(other.depositReceivedDate, _this.depositReceivedDate) || other.depositReceivedDate == _this.depositReceivedDate)&&(identical(other.depositReturnedDate, _this.depositReturnedDate) || other.depositReturnedDate == _this.depositReturnedDate)&&(identical(other.depositReturnedAmount, _this.depositReturnedAmount) || other.depositReturnedAmount == _this.depositReturnedAmount)&&(identical(other.deductionAmount, _this.deductionAmount) || other.deductionAmount == _this.deductionAmount)&&(identical(other.deductionReason, _this.deductionReason) || other.deductionReason == _this.deductionReason)&&(identical(other.settlementNotes, _this.settlementNotes) || other.settlementNotes == _this.settlementNotes)&&(identical(other.isSettled, _this.isSettled) || other.isSettled == _this.isSettled)&&(identical(other.billingStartDate, _this.billingStartDate) || other.billingStartDate == _this.billingStartDate)&&(identical(other.roomNumber, _this.roomNumber) || other.roomNumber == _this.roomNumber)&&(identical(other.tenantName, _this.tenantName) || other.tenantName == _this.tenantName)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Occupancy;
  return Object.hashAll([runtimeType,_this.id,_this.roomId,_this.tenantId,_this.moveInDate,_this.moveOutDate,_this.agreementEndDate,_this.agreedRent,_this.securityDeposit,_this.isActive,_this.depositStatus,_this.depositReceivedDate,_this.depositReturnedDate,_this.depositReturnedAmount,_this.deductionAmount,_this.deductionReason,_this.settlementNotes,_this.isSettled,_this.billingStartDate,_this.roomNumber,_this.tenantName,_this.propertyName]);
}

@override
String toString() {
  final _this = this as Occupancy;
  return 'Occupancy(id: ${_this.id}, roomId: ${_this.roomId}, tenantId: ${_this.tenantId}, moveInDate: ${_this.moveInDate}, moveOutDate: ${_this.moveOutDate}, agreementEndDate: ${_this.agreementEndDate}, agreedRent: ${_this.agreedRent}, securityDeposit: ${_this.securityDeposit}, isActive: ${_this.isActive}, depositStatus: ${_this.depositStatus}, depositReceivedDate: ${_this.depositReceivedDate}, depositReturnedDate: ${_this.depositReturnedDate}, depositReturnedAmount: ${_this.depositReturnedAmount}, deductionAmount: ${_this.deductionAmount}, deductionReason: ${_this.deductionReason}, settlementNotes: ${_this.settlementNotes}, isSettled: ${_this.isSettled}, billingStartDate: ${_this.billingStartDate}, roomNumber: ${_this.roomNumber}, tenantName: ${_this.tenantName}, propertyName: ${_this.propertyName})';
}


}

/// @nodoc
abstract mixin class $OccupancyCopyWith<$Res>  {
  factory $OccupancyCopyWith(Occupancy value, $Res Function(Occupancy) _then) = _$OccupancyCopyWithImpl;
@useResult
$Res call({
 int id, int roomId, int tenantId, DateTime moveInDate, DateTime? moveOutDate, DateTime? agreementEndDate, double agreedRent, double securityDeposit, bool isActive, DepositStatus depositStatus, DateTime? depositReceivedDate, DateTime? depositReturnedDate, double? depositReturnedAmount, double deductionAmount, String? deductionReason, String? settlementNotes, bool isSettled, DateTime? billingStartDate, String? roomNumber, String? tenantName, String? propertyName
});




}
/// @nodoc
class _$OccupancyCopyWithImpl<$Res>
    implements $OccupancyCopyWith<$Res> {
  _$OccupancyCopyWithImpl(this._self, this._then);

  final Occupancy _self;
  final $Res Function(Occupancy) _then;

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? tenantId = null,Object? moveInDate = null,Object? moveOutDate = freezed,Object? agreementEndDate = freezed,Object? agreedRent = null,Object? securityDeposit = null,Object? isActive = null,Object? depositStatus = null,Object? depositReceivedDate = freezed,Object? depositReturnedDate = freezed,Object? depositReturnedAmount = freezed,Object? deductionAmount = null,Object? deductionReason = freezed,Object? settlementNotes = freezed,Object? isSettled = null,Object? billingStartDate = freezed,Object? roomNumber = freezed,Object? tenantName = freezed,Object? propertyName = freezed,}) {
  return _then(Occupancy(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as int,moveInDate: null == moveInDate ? _self.moveInDate : moveInDate // ignore: cast_nullable_to_non_nullable
as DateTime,moveOutDate: freezed == moveOutDate ? _self.moveOutDate : moveOutDate // ignore: cast_nullable_to_non_nullable
as DateTime?,agreementEndDate: freezed == agreementEndDate ? _self.agreementEndDate : agreementEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,agreedRent: null == agreedRent ? _self.agreedRent : agreedRent // ignore: cast_nullable_to_non_nullable
as double,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,depositStatus: null == depositStatus ? _self.depositStatus : depositStatus // ignore: cast_nullable_to_non_nullable
as DepositStatus,depositReceivedDate: freezed == depositReceivedDate ? _self.depositReceivedDate : depositReceivedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,depositReturnedDate: freezed == depositReturnedDate ? _self.depositReturnedDate : depositReturnedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,depositReturnedAmount: freezed == depositReturnedAmount ? _self.depositReturnedAmount : depositReturnedAmount // ignore: cast_nullable_to_non_nullable
as double?,deductionAmount: null == deductionAmount ? _self.deductionAmount : deductionAmount // ignore: cast_nullable_to_non_nullable
as double,deductionReason: freezed == deductionReason ? _self.deductionReason : deductionReason // ignore: cast_nullable_to_non_nullable
as String?,settlementNotes: freezed == settlementNotes ? _self.settlementNotes : settlementNotes // ignore: cast_nullable_to_non_nullable
as String?,isSettled: null == isSettled ? _self.isSettled : isSettled // ignore: cast_nullable_to_non_nullable
as bool,billingStartDate: freezed == billingStartDate ? _self.billingStartDate : billingStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,roomNumber: freezed == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String?,tenantName: freezed == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String?,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Occupancy].
extension OccupancyPatterns on Occupancy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Occupancy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Occupancy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Occupancy value)  $default,){
final _that = this;
switch (_that) {
case _Occupancy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Occupancy value)?  $default,){
final _that = this;
switch (_that) {
case _Occupancy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int roomId,  int tenantId,  DateTime moveInDate,  DateTime? moveOutDate,  DateTime? agreementEndDate,  double agreedRent,  double securityDeposit,  bool isActive,  DepositStatus depositStatus,  DateTime? depositReceivedDate,  DateTime? depositReturnedDate,  double? depositReturnedAmount,  double deductionAmount,  String? deductionReason,  String? settlementNotes,  bool isSettled,  DateTime? billingStartDate,  String? roomNumber,  String? tenantName,  String? propertyName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Occupancy() when $default != null:
return $default(_that.id,_that.roomId,_that.tenantId,_that.moveInDate,_that.moveOutDate,_that.agreementEndDate,_that.agreedRent,_that.securityDeposit,_that.isActive,_that.depositStatus,_that.depositReceivedDate,_that.depositReturnedDate,_that.depositReturnedAmount,_that.deductionAmount,_that.deductionReason,_that.settlementNotes,_that.isSettled,_that.billingStartDate,_that.roomNumber,_that.tenantName,_that.propertyName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int roomId,  int tenantId,  DateTime moveInDate,  DateTime? moveOutDate,  DateTime? agreementEndDate,  double agreedRent,  double securityDeposit,  bool isActive,  DepositStatus depositStatus,  DateTime? depositReceivedDate,  DateTime? depositReturnedDate,  double? depositReturnedAmount,  double deductionAmount,  String? deductionReason,  String? settlementNotes,  bool isSettled,  DateTime? billingStartDate,  String? roomNumber,  String? tenantName,  String? propertyName)  $default,) {final _that = this;
switch (_that) {
case _Occupancy():
return $default(_that.id,_that.roomId,_that.tenantId,_that.moveInDate,_that.moveOutDate,_that.agreementEndDate,_that.agreedRent,_that.securityDeposit,_that.isActive,_that.depositStatus,_that.depositReceivedDate,_that.depositReturnedDate,_that.depositReturnedAmount,_that.deductionAmount,_that.deductionReason,_that.settlementNotes,_that.isSettled,_that.billingStartDate,_that.roomNumber,_that.tenantName,_that.propertyName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int roomId,  int tenantId,  DateTime moveInDate,  DateTime? moveOutDate,  DateTime? agreementEndDate,  double agreedRent,  double securityDeposit,  bool isActive,  DepositStatus depositStatus,  DateTime? depositReceivedDate,  DateTime? depositReturnedDate,  double? depositReturnedAmount,  double deductionAmount,  String? deductionReason,  String? settlementNotes,  bool isSettled,  DateTime? billingStartDate,  String? roomNumber,  String? tenantName,  String? propertyName)?  $default,) {final _that = this;
switch (_that) {
case _Occupancy() when $default != null:
return $default(_that.id,_that.roomId,_that.tenantId,_that.moveInDate,_that.moveOutDate,_that.agreementEndDate,_that.agreedRent,_that.securityDeposit,_that.isActive,_that.depositStatus,_that.depositReceivedDate,_that.depositReturnedDate,_that.depositReturnedAmount,_that.deductionAmount,_that.deductionReason,_that.settlementNotes,_that.isSettled,_that.billingStartDate,_that.roomNumber,_that.tenantName,_that.propertyName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Occupancy extends Occupancy {
  const _Occupancy({required this.id, required this.roomId, required this.tenantId, required this.moveInDate, this.moveOutDate, this.agreementEndDate, required this.agreedRent, this.securityDeposit = 0.0, this.isActive = true, this.depositStatus = DepositStatus.pending, this.depositReceivedDate, this.depositReturnedDate, this.depositReturnedAmount, this.deductionAmount = 0.0, this.deductionReason, this.settlementNotes, this.isSettled = false, this.billingStartDate, this.roomNumber, this.tenantName, this.propertyName}): super._();
  factory _Occupancy.fromJson(Map<String, dynamic> json) => _$OccupancyFromJson(json);

@override final  int id;
@override final  int roomId;
@override final  int tenantId;
@override final  DateTime moveInDate;
@override final  DateTime? moveOutDate;
@override final  DateTime? agreementEndDate;
@override final  double agreedRent;
@override@JsonKey() final  double securityDeposit;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  DepositStatus depositStatus;
@override final  DateTime? depositReceivedDate;
@override final  DateTime? depositReturnedDate;
@override final  double? depositReturnedAmount;
@override@JsonKey() final  double deductionAmount;
@override final  String? deductionReason;
@override final  String? settlementNotes;
@override@JsonKey() final  bool isSettled;
@override final  DateTime? billingStartDate;
@override final  String? roomNumber;
@override final  String? tenantName;
@override final  String? propertyName;

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OccupancyCopyWith<_Occupancy> get copyWith => __$OccupancyCopyWithImpl<_Occupancy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OccupancyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Occupancy&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.moveInDate, moveInDate) || other.moveInDate == moveInDate)&&(identical(other.moveOutDate, moveOutDate) || other.moveOutDate == moveOutDate)&&(identical(other.agreementEndDate, agreementEndDate) || other.agreementEndDate == agreementEndDate)&&(identical(other.agreedRent, agreedRent) || other.agreedRent == agreedRent)&&(identical(other.securityDeposit, securityDeposit) || other.securityDeposit == securityDeposit)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.depositStatus, depositStatus) || other.depositStatus == depositStatus)&&(identical(other.depositReceivedDate, depositReceivedDate) || other.depositReceivedDate == depositReceivedDate)&&(identical(other.depositReturnedDate, depositReturnedDate) || other.depositReturnedDate == depositReturnedDate)&&(identical(other.depositReturnedAmount, depositReturnedAmount) || other.depositReturnedAmount == depositReturnedAmount)&&(identical(other.deductionAmount, deductionAmount) || other.deductionAmount == deductionAmount)&&(identical(other.deductionReason, deductionReason) || other.deductionReason == deductionReason)&&(identical(other.settlementNotes, settlementNotes) || other.settlementNotes == settlementNotes)&&(identical(other.isSettled, isSettled) || other.isSettled == isSettled)&&(identical(other.billingStartDate, billingStartDate) || other.billingStartDate == billingStartDate)&&(identical(other.roomNumber, roomNumber) || other.roomNumber == roomNumber)&&(identical(other.tenantName, tenantName) || other.tenantName == tenantName)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,roomId,tenantId,moveInDate,moveOutDate,agreementEndDate,agreedRent,securityDeposit,isActive,depositStatus,depositReceivedDate,depositReturnedDate,depositReturnedAmount,deductionAmount,deductionReason,settlementNotes,isSettled,billingStartDate,roomNumber,tenantName,propertyName]);
}

@override
String toString() {
    return 'Occupancy(id: $id, roomId: $roomId, tenantId: $tenantId, moveInDate: $moveInDate, moveOutDate: $moveOutDate, agreementEndDate: $agreementEndDate, agreedRent: $agreedRent, securityDeposit: $securityDeposit, isActive: $isActive, depositStatus: $depositStatus, depositReceivedDate: $depositReceivedDate, depositReturnedDate: $depositReturnedDate, depositReturnedAmount: $depositReturnedAmount, deductionAmount: $deductionAmount, deductionReason: $deductionReason, settlementNotes: $settlementNotes, isSettled: $isSettled, billingStartDate: $billingStartDate, roomNumber: $roomNumber, tenantName: $tenantName, propertyName: $propertyName)';
}


}

/// @nodoc
abstract mixin class _$OccupancyCopyWith<$Res> implements $OccupancyCopyWith<$Res> {
  factory _$OccupancyCopyWith(_Occupancy value, $Res Function(_Occupancy) _then) = __$OccupancyCopyWithImpl;
@override @useResult
$Res call({
 int id, int roomId, int tenantId, DateTime moveInDate, DateTime? moveOutDate, DateTime? agreementEndDate, double agreedRent, double securityDeposit, bool isActive, DepositStatus depositStatus, DateTime? depositReceivedDate, DateTime? depositReturnedDate, double? depositReturnedAmount, double deductionAmount, String? deductionReason, String? settlementNotes, bool isSettled, DateTime? billingStartDate, String? roomNumber, String? tenantName, String? propertyName
});




}
/// @nodoc
class __$OccupancyCopyWithImpl<$Res>
    implements _$OccupancyCopyWith<$Res> {
  __$OccupancyCopyWithImpl(this._self, this._then);

  final _Occupancy _self;
  final $Res Function(_Occupancy) _then;

/// Create a copy of Occupancy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? tenantId = null,Object? moveInDate = null,Object? moveOutDate = freezed,Object? agreementEndDate = freezed,Object? agreedRent = null,Object? securityDeposit = null,Object? isActive = null,Object? depositStatus = null,Object? depositReceivedDate = freezed,Object? depositReturnedDate = freezed,Object? depositReturnedAmount = freezed,Object? deductionAmount = null,Object? deductionReason = freezed,Object? settlementNotes = freezed,Object? isSettled = null,Object? billingStartDate = freezed,Object? roomNumber = freezed,Object? tenantName = freezed,Object? propertyName = freezed,}) {
  return _then(_Occupancy(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as int,moveInDate: null == moveInDate ? _self.moveInDate : moveInDate // ignore: cast_nullable_to_non_nullable
as DateTime,moveOutDate: freezed == moveOutDate ? _self.moveOutDate : moveOutDate // ignore: cast_nullable_to_non_nullable
as DateTime?,agreementEndDate: freezed == agreementEndDate ? _self.agreementEndDate : agreementEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,agreedRent: null == agreedRent ? _self.agreedRent : agreedRent // ignore: cast_nullable_to_non_nullable
as double,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,depositStatus: null == depositStatus ? _self.depositStatus : depositStatus // ignore: cast_nullable_to_non_nullable
as DepositStatus,depositReceivedDate: freezed == depositReceivedDate ? _self.depositReceivedDate : depositReceivedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,depositReturnedDate: freezed == depositReturnedDate ? _self.depositReturnedDate : depositReturnedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,depositReturnedAmount: freezed == depositReturnedAmount ? _self.depositReturnedAmount : depositReturnedAmount // ignore: cast_nullable_to_non_nullable
as double?,deductionAmount: null == deductionAmount ? _self.deductionAmount : deductionAmount // ignore: cast_nullable_to_non_nullable
as double,deductionReason: freezed == deductionReason ? _self.deductionReason : deductionReason // ignore: cast_nullable_to_non_nullable
as String?,settlementNotes: freezed == settlementNotes ? _self.settlementNotes : settlementNotes // ignore: cast_nullable_to_non_nullable
as String?,isSettled: null == isSettled ? _self.isSettled : isSettled // ignore: cast_nullable_to_non_nullable
as bool,billingStartDate: freezed == billingStartDate ? _self.billingStartDate : billingStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,roomNumber: freezed == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String?,tenantName: freezed == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String?,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
