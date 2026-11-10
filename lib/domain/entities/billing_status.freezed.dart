// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'billing_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BillingAttentionItem {

 int get occupancyId; int get roomId; String get roomNumber; String get tenantName; DateTime get cycleStart; DateTime get cycleEnd; BillingCycleStatus get status;/// The bill type that needs attention
 BillType get billType;/// Days until bill is due. Negative values mean cycle is overdue.
 int? get daysUntilDueDate;/// The agreed rent amount for pre-filling bill
 double get agreedRent;/// Property name for context
 String? get propertyName;
/// Create a copy of BillingAttentionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillingAttentionItemCopyWith<BillingAttentionItem> get copyWith => _$BillingAttentionItemCopyWithImpl<BillingAttentionItem>(this as BillingAttentionItem, _$identity);

  /// Serializes this BillingAttentionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BillingAttentionItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillingAttentionItem&&(identical(other.occupancyId, _this.occupancyId) || other.occupancyId == _this.occupancyId)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.roomNumber, _this.roomNumber) || other.roomNumber == _this.roomNumber)&&(identical(other.tenantName, _this.tenantName) || other.tenantName == _this.tenantName)&&(identical(other.cycleStart, _this.cycleStart) || other.cycleStart == _this.cycleStart)&&(identical(other.cycleEnd, _this.cycleEnd) || other.cycleEnd == _this.cycleEnd)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.billType, _this.billType) || other.billType == _this.billType)&&(identical(other.daysUntilDueDate, _this.daysUntilDueDate) || other.daysUntilDueDate == _this.daysUntilDueDate)&&(identical(other.agreedRent, _this.agreedRent) || other.agreedRent == _this.agreedRent)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BillingAttentionItem;
  return Object.hash(runtimeType,_this.occupancyId,_this.roomId,_this.roomNumber,_this.tenantName,_this.cycleStart,_this.cycleEnd,_this.status,_this.billType,_this.daysUntilDueDate,_this.agreedRent,_this.propertyName);
}

@override
String toString() {
  final _this = this as BillingAttentionItem;
  return 'BillingAttentionItem(occupancyId: ${_this.occupancyId}, roomId: ${_this.roomId}, roomNumber: ${_this.roomNumber}, tenantName: ${_this.tenantName}, cycleStart: ${_this.cycleStart}, cycleEnd: ${_this.cycleEnd}, status: ${_this.status}, billType: ${_this.billType}, daysUntilDueDate: ${_this.daysUntilDueDate}, agreedRent: ${_this.agreedRent}, propertyName: ${_this.propertyName})';
}


}

/// @nodoc
abstract mixin class $BillingAttentionItemCopyWith<$Res>  {
  factory $BillingAttentionItemCopyWith(BillingAttentionItem value, $Res Function(BillingAttentionItem) _then) = _$BillingAttentionItemCopyWithImpl;
@useResult
$Res call({
 int occupancyId, int roomId, String roomNumber, String tenantName, DateTime cycleStart, DateTime cycleEnd, BillingCycleStatus status, BillType billType, int? daysUntilDueDate, double agreedRent, String? propertyName
});




}
/// @nodoc
class _$BillingAttentionItemCopyWithImpl<$Res>
    implements $BillingAttentionItemCopyWith<$Res> {
  _$BillingAttentionItemCopyWithImpl(this._self, this._then);

  final BillingAttentionItem _self;
  final $Res Function(BillingAttentionItem) _then;

/// Create a copy of BillingAttentionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? occupancyId = null,Object? roomId = null,Object? roomNumber = null,Object? tenantName = null,Object? cycleStart = null,Object? cycleEnd = null,Object? status = null,Object? billType = null,Object? daysUntilDueDate = freezed,Object? agreedRent = null,Object? propertyName = freezed,}) {
  return _then(BillingAttentionItem(
occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,tenantName: null == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String,cycleStart: null == cycleStart ? _self.cycleStart : cycleStart // ignore: cast_nullable_to_non_nullable
as DateTime,cycleEnd: null == cycleEnd ? _self.cycleEnd : cycleEnd // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BillingCycleStatus,billType: null == billType ? _self.billType : billType // ignore: cast_nullable_to_non_nullable
as BillType,daysUntilDueDate: freezed == daysUntilDueDate ? _self.daysUntilDueDate : daysUntilDueDate // ignore: cast_nullable_to_non_nullable
as int?,agreedRent: null == agreedRent ? _self.agreedRent : agreedRent // ignore: cast_nullable_to_non_nullable
as double,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BillingAttentionItem].
extension BillingAttentionItemPatterns on BillingAttentionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillingAttentionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillingAttentionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillingAttentionItem value)  $default,){
final _that = this;
switch (_that) {
case _BillingAttentionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillingAttentionItem value)?  $default,){
final _that = this;
switch (_that) {
case _BillingAttentionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int occupancyId,  int roomId,  String roomNumber,  String tenantName,  DateTime cycleStart,  DateTime cycleEnd,  BillingCycleStatus status,  BillType billType,  int? daysUntilDueDate,  double agreedRent,  String? propertyName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillingAttentionItem() when $default != null:
return $default(_that.occupancyId,_that.roomId,_that.roomNumber,_that.tenantName,_that.cycleStart,_that.cycleEnd,_that.status,_that.billType,_that.daysUntilDueDate,_that.agreedRent,_that.propertyName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int occupancyId,  int roomId,  String roomNumber,  String tenantName,  DateTime cycleStart,  DateTime cycleEnd,  BillingCycleStatus status,  BillType billType,  int? daysUntilDueDate,  double agreedRent,  String? propertyName)  $default,) {final _that = this;
switch (_that) {
case _BillingAttentionItem():
return $default(_that.occupancyId,_that.roomId,_that.roomNumber,_that.tenantName,_that.cycleStart,_that.cycleEnd,_that.status,_that.billType,_that.daysUntilDueDate,_that.agreedRent,_that.propertyName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int occupancyId,  int roomId,  String roomNumber,  String tenantName,  DateTime cycleStart,  DateTime cycleEnd,  BillingCycleStatus status,  BillType billType,  int? daysUntilDueDate,  double agreedRent,  String? propertyName)?  $default,) {final _that = this;
switch (_that) {
case _BillingAttentionItem() when $default != null:
return $default(_that.occupancyId,_that.roomId,_that.roomNumber,_that.tenantName,_that.cycleStart,_that.cycleEnd,_that.status,_that.billType,_that.daysUntilDueDate,_that.agreedRent,_that.propertyName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BillingAttentionItem extends BillingAttentionItem {
  const _BillingAttentionItem({required this.occupancyId, required this.roomId, required this.roomNumber, required this.tenantName, required this.cycleStart, required this.cycleEnd, required this.status, required this.billType, this.daysUntilDueDate, required this.agreedRent, this.propertyName}): super._();
  factory _BillingAttentionItem.fromJson(Map<String, dynamic> json) => _$BillingAttentionItemFromJson(json);

@override final  int occupancyId;
@override final  int roomId;
@override final  String roomNumber;
@override final  String tenantName;
@override final  DateTime cycleStart;
@override final  DateTime cycleEnd;
@override final  BillingCycleStatus status;
/// The bill type that needs attention
@override final  BillType billType;
/// Days until bill is due. Negative values mean cycle is overdue.
@override final  int? daysUntilDueDate;
/// The agreed rent amount for pre-filling bill
@override final  double agreedRent;
/// Property name for context
@override final  String? propertyName;

/// Create a copy of BillingAttentionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillingAttentionItemCopyWith<_BillingAttentionItem> get copyWith => __$BillingAttentionItemCopyWithImpl<_BillingAttentionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillingAttentionItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillingAttentionItem&&(identical(other.occupancyId, occupancyId) || other.occupancyId == occupancyId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomNumber, roomNumber) || other.roomNumber == roomNumber)&&(identical(other.tenantName, tenantName) || other.tenantName == tenantName)&&(identical(other.cycleStart, cycleStart) || other.cycleStart == cycleStart)&&(identical(other.cycleEnd, cycleEnd) || other.cycleEnd == cycleEnd)&&(identical(other.status, status) || other.status == status)&&(identical(other.billType, billType) || other.billType == billType)&&(identical(other.daysUntilDueDate, daysUntilDueDate) || other.daysUntilDueDate == daysUntilDueDate)&&(identical(other.agreedRent, agreedRent) || other.agreedRent == agreedRent)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,occupancyId,roomId,roomNumber,tenantName,cycleStart,cycleEnd,status,billType,daysUntilDueDate,agreedRent,propertyName);
}

@override
String toString() {
    return 'BillingAttentionItem(occupancyId: $occupancyId, roomId: $roomId, roomNumber: $roomNumber, tenantName: $tenantName, cycleStart: $cycleStart, cycleEnd: $cycleEnd, status: $status, billType: $billType, daysUntilDueDate: $daysUntilDueDate, agreedRent: $agreedRent, propertyName: $propertyName)';
}


}

/// @nodoc
abstract mixin class _$BillingAttentionItemCopyWith<$Res> implements $BillingAttentionItemCopyWith<$Res> {
  factory _$BillingAttentionItemCopyWith(_BillingAttentionItem value, $Res Function(_BillingAttentionItem) _then) = __$BillingAttentionItemCopyWithImpl;
@override @useResult
$Res call({
 int occupancyId, int roomId, String roomNumber, String tenantName, DateTime cycleStart, DateTime cycleEnd, BillingCycleStatus status, BillType billType, int? daysUntilDueDate, double agreedRent, String? propertyName
});




}
/// @nodoc
class __$BillingAttentionItemCopyWithImpl<$Res>
    implements _$BillingAttentionItemCopyWith<$Res> {
  __$BillingAttentionItemCopyWithImpl(this._self, this._then);

  final _BillingAttentionItem _self;
  final $Res Function(_BillingAttentionItem) _then;

/// Create a copy of BillingAttentionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? occupancyId = null,Object? roomId = null,Object? roomNumber = null,Object? tenantName = null,Object? cycleStart = null,Object? cycleEnd = null,Object? status = null,Object? billType = null,Object? daysUntilDueDate = freezed,Object? agreedRent = null,Object? propertyName = freezed,}) {
  return _then(_BillingAttentionItem(
occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as int,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,tenantName: null == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String,cycleStart: null == cycleStart ? _self.cycleStart : cycleStart // ignore: cast_nullable_to_non_nullable
as DateTime,cycleEnd: null == cycleEnd ? _self.cycleEnd : cycleEnd // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BillingCycleStatus,billType: null == billType ? _self.billType : billType // ignore: cast_nullable_to_non_nullable
as BillType,daysUntilDueDate: freezed == daysUntilDueDate ? _self.daysUntilDueDate : daysUntilDueDate // ignore: cast_nullable_to_non_nullable
as int?,agreedRent: null == agreedRent ? _self.agreedRent : agreedRent // ignore: cast_nullable_to_non_nullable
as double,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
