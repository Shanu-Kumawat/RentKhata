// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Bill {

 int get id; int get occupancyId; BillType get billType; int get billingMonth; int get billingYear; double get amount; String? get billNumber; BillStatus get status; double? get electricityPrevReading; double? get electricityCurrReading; double? get electricityRateAtBilling; double? get electricityCharges; String? get meterPhotoPath; String? get notes; DateTime get createdAt; DateTime? get dueDate; DateTime? get periodStartDate; DateTime? get periodEndDate; double get paidAmount; double get pendingAmount; String? get roomNumber; String? get tenantName; String? get propertyName;
/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillCopyWith<Bill> get copyWith => _$BillCopyWithImpl<Bill>(this as Bill, _$identity);

  /// Serializes this Bill to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Bill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.occupancyId, _this.occupancyId) || other.occupancyId == _this.occupancyId)&&(identical(other.billType, _this.billType) || other.billType == _this.billType)&&(identical(other.billingMonth, _this.billingMonth) || other.billingMonth == _this.billingMonth)&&(identical(other.billingYear, _this.billingYear) || other.billingYear == _this.billingYear)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.billNumber, _this.billNumber) || other.billNumber == _this.billNumber)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.electricityPrevReading, _this.electricityPrevReading) || other.electricityPrevReading == _this.electricityPrevReading)&&(identical(other.electricityCurrReading, _this.electricityCurrReading) || other.electricityCurrReading == _this.electricityCurrReading)&&(identical(other.electricityRateAtBilling, _this.electricityRateAtBilling) || other.electricityRateAtBilling == _this.electricityRateAtBilling)&&(identical(other.electricityCharges, _this.electricityCharges) || other.electricityCharges == _this.electricityCharges)&&(identical(other.meterPhotoPath, _this.meterPhotoPath) || other.meterPhotoPath == _this.meterPhotoPath)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.periodStartDate, _this.periodStartDate) || other.periodStartDate == _this.periodStartDate)&&(identical(other.periodEndDate, _this.periodEndDate) || other.periodEndDate == _this.periodEndDate)&&(identical(other.paidAmount, _this.paidAmount) || other.paidAmount == _this.paidAmount)&&(identical(other.pendingAmount, _this.pendingAmount) || other.pendingAmount == _this.pendingAmount)&&(identical(other.roomNumber, _this.roomNumber) || other.roomNumber == _this.roomNumber)&&(identical(other.tenantName, _this.tenantName) || other.tenantName == _this.tenantName)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Bill;
  return Object.hashAll([runtimeType,_this.id,_this.occupancyId,_this.billType,_this.billingMonth,_this.billingYear,_this.amount,_this.billNumber,_this.status,_this.electricityPrevReading,_this.electricityCurrReading,_this.electricityRateAtBilling,_this.electricityCharges,_this.meterPhotoPath,_this.notes,_this.createdAt,_this.dueDate,_this.periodStartDate,_this.periodEndDate,_this.paidAmount,_this.pendingAmount,_this.roomNumber,_this.tenantName,_this.propertyName]);
}

@override
String toString() {
  final _this = this as Bill;
  return 'Bill(id: ${_this.id}, occupancyId: ${_this.occupancyId}, billType: ${_this.billType}, billingMonth: ${_this.billingMonth}, billingYear: ${_this.billingYear}, amount: ${_this.amount}, billNumber: ${_this.billNumber}, status: ${_this.status}, electricityPrevReading: ${_this.electricityPrevReading}, electricityCurrReading: ${_this.electricityCurrReading}, electricityRateAtBilling: ${_this.electricityRateAtBilling}, electricityCharges: ${_this.electricityCharges}, meterPhotoPath: ${_this.meterPhotoPath}, notes: ${_this.notes}, createdAt: ${_this.createdAt}, dueDate: ${_this.dueDate}, periodStartDate: ${_this.periodStartDate}, periodEndDate: ${_this.periodEndDate}, paidAmount: ${_this.paidAmount}, pendingAmount: ${_this.pendingAmount}, roomNumber: ${_this.roomNumber}, tenantName: ${_this.tenantName}, propertyName: ${_this.propertyName})';
}


}

/// @nodoc
abstract mixin class $BillCopyWith<$Res>  {
  factory $BillCopyWith(Bill value, $Res Function(Bill) _then) = _$BillCopyWithImpl;
@useResult
$Res call({
 int id, int occupancyId, BillType billType, int billingMonth, int billingYear, double amount, String? billNumber, BillStatus status, double? electricityPrevReading, double? electricityCurrReading, double? electricityRateAtBilling, double? electricityCharges, String? meterPhotoPath, String? notes, DateTime createdAt, DateTime? dueDate, DateTime? periodStartDate, DateTime? periodEndDate, double paidAmount, double pendingAmount, String? roomNumber, String? tenantName, String? propertyName
});




}
/// @nodoc
class _$BillCopyWithImpl<$Res>
    implements $BillCopyWith<$Res> {
  _$BillCopyWithImpl(this._self, this._then);

  final Bill _self;
  final $Res Function(Bill) _then;

/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? occupancyId = null,Object? billType = null,Object? billingMonth = null,Object? billingYear = null,Object? amount = null,Object? billNumber = freezed,Object? status = null,Object? electricityPrevReading = freezed,Object? electricityCurrReading = freezed,Object? electricityRateAtBilling = freezed,Object? electricityCharges = freezed,Object? meterPhotoPath = freezed,Object? notes = freezed,Object? createdAt = null,Object? dueDate = freezed,Object? periodStartDate = freezed,Object? periodEndDate = freezed,Object? paidAmount = null,Object? pendingAmount = null,Object? roomNumber = freezed,Object? tenantName = freezed,Object? propertyName = freezed,}) {
  return _then(Bill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,billType: null == billType ? _self.billType : billType // ignore: cast_nullable_to_non_nullable
as BillType,billingMonth: null == billingMonth ? _self.billingMonth : billingMonth // ignore: cast_nullable_to_non_nullable
as int,billingYear: null == billingYear ? _self.billingYear : billingYear // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,billNumber: freezed == billNumber ? _self.billNumber : billNumber // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BillStatus,electricityPrevReading: freezed == electricityPrevReading ? _self.electricityPrevReading : electricityPrevReading // ignore: cast_nullable_to_non_nullable
as double?,electricityCurrReading: freezed == electricityCurrReading ? _self.electricityCurrReading : electricityCurrReading // ignore: cast_nullable_to_non_nullable
as double?,electricityRateAtBilling: freezed == electricityRateAtBilling ? _self.electricityRateAtBilling : electricityRateAtBilling // ignore: cast_nullable_to_non_nullable
as double?,electricityCharges: freezed == electricityCharges ? _self.electricityCharges : electricityCharges // ignore: cast_nullable_to_non_nullable
as double?,meterPhotoPath: freezed == meterPhotoPath ? _self.meterPhotoPath : meterPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,periodStartDate: freezed == periodStartDate ? _self.periodStartDate : periodStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,periodEndDate: freezed == periodEndDate ? _self.periodEndDate : periodEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,paidAmount: null == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as double,pendingAmount: null == pendingAmount ? _self.pendingAmount : pendingAmount // ignore: cast_nullable_to_non_nullable
as double,roomNumber: freezed == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String?,tenantName: freezed == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String?,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Bill].
extension BillPatterns on Bill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bill value)  $default,){
final _that = this;
switch (_that) {
case _Bill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bill value)?  $default,){
final _that = this;
switch (_that) {
case _Bill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int occupancyId,  BillType billType,  int billingMonth,  int billingYear,  double amount,  String? billNumber,  BillStatus status,  double? electricityPrevReading,  double? electricityCurrReading,  double? electricityRateAtBilling,  double? electricityCharges,  String? meterPhotoPath,  String? notes,  DateTime createdAt,  DateTime? dueDate,  DateTime? periodStartDate,  DateTime? periodEndDate,  double paidAmount,  double pendingAmount,  String? roomNumber,  String? tenantName,  String? propertyName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bill() when $default != null:
return $default(_that.id,_that.occupancyId,_that.billType,_that.billingMonth,_that.billingYear,_that.amount,_that.billNumber,_that.status,_that.electricityPrevReading,_that.electricityCurrReading,_that.electricityRateAtBilling,_that.electricityCharges,_that.meterPhotoPath,_that.notes,_that.createdAt,_that.dueDate,_that.periodStartDate,_that.periodEndDate,_that.paidAmount,_that.pendingAmount,_that.roomNumber,_that.tenantName,_that.propertyName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int occupancyId,  BillType billType,  int billingMonth,  int billingYear,  double amount,  String? billNumber,  BillStatus status,  double? electricityPrevReading,  double? electricityCurrReading,  double? electricityRateAtBilling,  double? electricityCharges,  String? meterPhotoPath,  String? notes,  DateTime createdAt,  DateTime? dueDate,  DateTime? periodStartDate,  DateTime? periodEndDate,  double paidAmount,  double pendingAmount,  String? roomNumber,  String? tenantName,  String? propertyName)  $default,) {final _that = this;
switch (_that) {
case _Bill():
return $default(_that.id,_that.occupancyId,_that.billType,_that.billingMonth,_that.billingYear,_that.amount,_that.billNumber,_that.status,_that.electricityPrevReading,_that.electricityCurrReading,_that.electricityRateAtBilling,_that.electricityCharges,_that.meterPhotoPath,_that.notes,_that.createdAt,_that.dueDate,_that.periodStartDate,_that.periodEndDate,_that.paidAmount,_that.pendingAmount,_that.roomNumber,_that.tenantName,_that.propertyName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int occupancyId,  BillType billType,  int billingMonth,  int billingYear,  double amount,  String? billNumber,  BillStatus status,  double? electricityPrevReading,  double? electricityCurrReading,  double? electricityRateAtBilling,  double? electricityCharges,  String? meterPhotoPath,  String? notes,  DateTime createdAt,  DateTime? dueDate,  DateTime? periodStartDate,  DateTime? periodEndDate,  double paidAmount,  double pendingAmount,  String? roomNumber,  String? tenantName,  String? propertyName)?  $default,) {final _that = this;
switch (_that) {
case _Bill() when $default != null:
return $default(_that.id,_that.occupancyId,_that.billType,_that.billingMonth,_that.billingYear,_that.amount,_that.billNumber,_that.status,_that.electricityPrevReading,_that.electricityCurrReading,_that.electricityRateAtBilling,_that.electricityCharges,_that.meterPhotoPath,_that.notes,_that.createdAt,_that.dueDate,_that.periodStartDate,_that.periodEndDate,_that.paidAmount,_that.pendingAmount,_that.roomNumber,_that.tenantName,_that.propertyName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bill extends Bill {
  const _Bill({required this.id, required this.occupancyId, required this.billType, required this.billingMonth, required this.billingYear, required this.amount, this.billNumber, this.status = BillStatus.draft, this.electricityPrevReading, this.electricityCurrReading, this.electricityRateAtBilling, this.electricityCharges, this.meterPhotoPath, this.notes, required this.createdAt, this.dueDate, this.periodStartDate, this.periodEndDate, this.paidAmount = 0.0, this.pendingAmount = 0.0, this.roomNumber, this.tenantName, this.propertyName}): super._();
  factory _Bill.fromJson(Map<String, dynamic> json) => _$BillFromJson(json);

@override final  int id;
@override final  int occupancyId;
@override final  BillType billType;
@override final  int billingMonth;
@override final  int billingYear;
@override final  double amount;
@override final  String? billNumber;
@override@JsonKey() final  BillStatus status;
@override final  double? electricityPrevReading;
@override final  double? electricityCurrReading;
@override final  double? electricityRateAtBilling;
@override final  double? electricityCharges;
@override final  String? meterPhotoPath;
@override final  String? notes;
@override final  DateTime createdAt;
@override final  DateTime? dueDate;
@override final  DateTime? periodStartDate;
@override final  DateTime? periodEndDate;
@override@JsonKey() final  double paidAmount;
@override@JsonKey() final  double pendingAmount;
@override final  String? roomNumber;
@override final  String? tenantName;
@override final  String? propertyName;

/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillCopyWith<_Bill> get copyWith => __$BillCopyWithImpl<_Bill>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bill&&(identical(other.id, id) || other.id == id)&&(identical(other.occupancyId, occupancyId) || other.occupancyId == occupancyId)&&(identical(other.billType, billType) || other.billType == billType)&&(identical(other.billingMonth, billingMonth) || other.billingMonth == billingMonth)&&(identical(other.billingYear, billingYear) || other.billingYear == billingYear)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.billNumber, billNumber) || other.billNumber == billNumber)&&(identical(other.status, status) || other.status == status)&&(identical(other.electricityPrevReading, electricityPrevReading) || other.electricityPrevReading == electricityPrevReading)&&(identical(other.electricityCurrReading, electricityCurrReading) || other.electricityCurrReading == electricityCurrReading)&&(identical(other.electricityRateAtBilling, electricityRateAtBilling) || other.electricityRateAtBilling == electricityRateAtBilling)&&(identical(other.electricityCharges, electricityCharges) || other.electricityCharges == electricityCharges)&&(identical(other.meterPhotoPath, meterPhotoPath) || other.meterPhotoPath == meterPhotoPath)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.periodStartDate, periodStartDate) || other.periodStartDate == periodStartDate)&&(identical(other.periodEndDate, periodEndDate) || other.periodEndDate == periodEndDate)&&(identical(other.paidAmount, paidAmount) || other.paidAmount == paidAmount)&&(identical(other.pendingAmount, pendingAmount) || other.pendingAmount == pendingAmount)&&(identical(other.roomNumber, roomNumber) || other.roomNumber == roomNumber)&&(identical(other.tenantName, tenantName) || other.tenantName == tenantName)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,occupancyId,billType,billingMonth,billingYear,amount,billNumber,status,electricityPrevReading,electricityCurrReading,electricityRateAtBilling,electricityCharges,meterPhotoPath,notes,createdAt,dueDate,periodStartDate,periodEndDate,paidAmount,pendingAmount,roomNumber,tenantName,propertyName]);
}

@override
String toString() {
    return 'Bill(id: $id, occupancyId: $occupancyId, billType: $billType, billingMonth: $billingMonth, billingYear: $billingYear, amount: $amount, billNumber: $billNumber, status: $status, electricityPrevReading: $electricityPrevReading, electricityCurrReading: $electricityCurrReading, electricityRateAtBilling: $electricityRateAtBilling, electricityCharges: $electricityCharges, meterPhotoPath: $meterPhotoPath, notes: $notes, createdAt: $createdAt, dueDate: $dueDate, periodStartDate: $periodStartDate, periodEndDate: $periodEndDate, paidAmount: $paidAmount, pendingAmount: $pendingAmount, roomNumber: $roomNumber, tenantName: $tenantName, propertyName: $propertyName)';
}


}

/// @nodoc
abstract mixin class _$BillCopyWith<$Res> implements $BillCopyWith<$Res> {
  factory _$BillCopyWith(_Bill value, $Res Function(_Bill) _then) = __$BillCopyWithImpl;
@override @useResult
$Res call({
 int id, int occupancyId, BillType billType, int billingMonth, int billingYear, double amount, String? billNumber, BillStatus status, double? electricityPrevReading, double? electricityCurrReading, double? electricityRateAtBilling, double? electricityCharges, String? meterPhotoPath, String? notes, DateTime createdAt, DateTime? dueDate, DateTime? periodStartDate, DateTime? periodEndDate, double paidAmount, double pendingAmount, String? roomNumber, String? tenantName, String? propertyName
});




}
/// @nodoc
class __$BillCopyWithImpl<$Res>
    implements _$BillCopyWith<$Res> {
  __$BillCopyWithImpl(this._self, this._then);

  final _Bill _self;
  final $Res Function(_Bill) _then;

/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? occupancyId = null,Object? billType = null,Object? billingMonth = null,Object? billingYear = null,Object? amount = null,Object? billNumber = freezed,Object? status = null,Object? electricityPrevReading = freezed,Object? electricityCurrReading = freezed,Object? electricityRateAtBilling = freezed,Object? electricityCharges = freezed,Object? meterPhotoPath = freezed,Object? notes = freezed,Object? createdAt = null,Object? dueDate = freezed,Object? periodStartDate = freezed,Object? periodEndDate = freezed,Object? paidAmount = null,Object? pendingAmount = null,Object? roomNumber = freezed,Object? tenantName = freezed,Object? propertyName = freezed,}) {
  return _then(_Bill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,billType: null == billType ? _self.billType : billType // ignore: cast_nullable_to_non_nullable
as BillType,billingMonth: null == billingMonth ? _self.billingMonth : billingMonth // ignore: cast_nullable_to_non_nullable
as int,billingYear: null == billingYear ? _self.billingYear : billingYear // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,billNumber: freezed == billNumber ? _self.billNumber : billNumber // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BillStatus,electricityPrevReading: freezed == electricityPrevReading ? _self.electricityPrevReading : electricityPrevReading // ignore: cast_nullable_to_non_nullable
as double?,electricityCurrReading: freezed == electricityCurrReading ? _self.electricityCurrReading : electricityCurrReading // ignore: cast_nullable_to_non_nullable
as double?,electricityRateAtBilling: freezed == electricityRateAtBilling ? _self.electricityRateAtBilling : electricityRateAtBilling // ignore: cast_nullable_to_non_nullable
as double?,electricityCharges: freezed == electricityCharges ? _self.electricityCharges : electricityCharges // ignore: cast_nullable_to_non_nullable
as double?,meterPhotoPath: freezed == meterPhotoPath ? _self.meterPhotoPath : meterPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,periodStartDate: freezed == periodStartDate ? _self.periodStartDate : periodStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,periodEndDate: freezed == periodEndDate ? _self.periodEndDate : periodEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,paidAmount: null == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as double,pendingAmount: null == pendingAmount ? _self.pendingAmount : pendingAmount // ignore: cast_nullable_to_non_nullable
as double,roomNumber: freezed == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String?,tenantName: freezed == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String?,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
