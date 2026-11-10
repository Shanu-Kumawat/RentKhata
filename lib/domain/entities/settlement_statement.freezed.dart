// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settlement_statement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettlementBillDeduction {

 String get billTypeLabel; String get period; double get amount;
/// Create a copy of SettlementBillDeduction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementBillDeductionCopyWith<SettlementBillDeduction> get copyWith => _$SettlementBillDeductionCopyWithImpl<SettlementBillDeduction>(this as SettlementBillDeduction, _$identity);

  /// Serializes this SettlementBillDeduction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementBillDeduction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementBillDeduction&&(identical(other.billTypeLabel, _this.billTypeLabel) || other.billTypeLabel == _this.billTypeLabel)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementBillDeduction;
  return Object.hash(runtimeType,_this.billTypeLabel,_this.period,_this.amount);
}

@override
String toString() {
  final _this = this as SettlementBillDeduction;
  return 'SettlementBillDeduction(billTypeLabel: ${_this.billTypeLabel}, period: ${_this.period}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $SettlementBillDeductionCopyWith<$Res>  {
  factory $SettlementBillDeductionCopyWith(SettlementBillDeduction value, $Res Function(SettlementBillDeduction) _then) = _$SettlementBillDeductionCopyWithImpl;
@useResult
$Res call({
 String billTypeLabel, String period, double amount
});




}
/// @nodoc
class _$SettlementBillDeductionCopyWithImpl<$Res>
    implements $SettlementBillDeductionCopyWith<$Res> {
  _$SettlementBillDeductionCopyWithImpl(this._self, this._then);

  final SettlementBillDeduction _self;
  final $Res Function(SettlementBillDeduction) _then;

/// Create a copy of SettlementBillDeduction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billTypeLabel = null,Object? period = null,Object? amount = null,}) {
  return _then(SettlementBillDeduction(
billTypeLabel: null == billTypeLabel ? _self.billTypeLabel : billTypeLabel // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SettlementBillDeduction].
extension SettlementBillDeductionPatterns on SettlementBillDeduction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementBillDeduction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementBillDeduction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementBillDeduction value)  $default,){
final _that = this;
switch (_that) {
case _SettlementBillDeduction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementBillDeduction value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementBillDeduction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String billTypeLabel,  String period,  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementBillDeduction() when $default != null:
return $default(_that.billTypeLabel,_that.period,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String billTypeLabel,  String period,  double amount)  $default,) {final _that = this;
switch (_that) {
case _SettlementBillDeduction():
return $default(_that.billTypeLabel,_that.period,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String billTypeLabel,  String period,  double amount)?  $default,) {final _that = this;
switch (_that) {
case _SettlementBillDeduction() when $default != null:
return $default(_that.billTypeLabel,_that.period,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementBillDeduction implements SettlementBillDeduction {
  const _SettlementBillDeduction({required this.billTypeLabel, required this.period, required this.amount});
  factory _SettlementBillDeduction.fromJson(Map<String, dynamic> json) => _$SettlementBillDeductionFromJson(json);

@override final  String billTypeLabel;
@override final  String period;
@override final  double amount;

/// Create a copy of SettlementBillDeduction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementBillDeductionCopyWith<_SettlementBillDeduction> get copyWith => __$SettlementBillDeductionCopyWithImpl<_SettlementBillDeduction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementBillDeductionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementBillDeduction&&(identical(other.billTypeLabel, billTypeLabel) || other.billTypeLabel == billTypeLabel)&&(identical(other.period, period) || other.period == period)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,billTypeLabel,period,amount);
}

@override
String toString() {
    return 'SettlementBillDeduction(billTypeLabel: $billTypeLabel, period: $period, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$SettlementBillDeductionCopyWith<$Res> implements $SettlementBillDeductionCopyWith<$Res> {
  factory _$SettlementBillDeductionCopyWith(_SettlementBillDeduction value, $Res Function(_SettlementBillDeduction) _then) = __$SettlementBillDeductionCopyWithImpl;
@override @useResult
$Res call({
 String billTypeLabel, String period, double amount
});




}
/// @nodoc
class __$SettlementBillDeductionCopyWithImpl<$Res>
    implements _$SettlementBillDeductionCopyWith<$Res> {
  __$SettlementBillDeductionCopyWithImpl(this._self, this._then);

  final _SettlementBillDeduction _self;
  final $Res Function(_SettlementBillDeduction) _then;

/// Create a copy of SettlementBillDeduction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billTypeLabel = null,Object? period = null,Object? amount = null,}) {
  return _then(_SettlementBillDeduction(
billTypeLabel: null == billTypeLabel ? _self.billTypeLabel : billTypeLabel // ignore: cast_nullable_to_non_nullable
as String,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SettlementStatement {

 int get occupancyId; String get tenantName; String get landlordName; String get propertyName; String get roomNumber; DateTime get moveInDate; DateTime get moveOutDate; double get securityDeposit; List<SettlementBillDeduction> get billDeductions; double get manualDeduction; String? get manualDeductionReason; double get totalDeductions; double get refundAmount;
/// Create a copy of SettlementStatement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettlementStatementCopyWith<SettlementStatement> get copyWith => _$SettlementStatementCopyWithImpl<SettlementStatement>(this as SettlementStatement, _$identity);

  /// Serializes this SettlementStatement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettlementStatement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettlementStatement&&(identical(other.occupancyId, _this.occupancyId) || other.occupancyId == _this.occupancyId)&&(identical(other.tenantName, _this.tenantName) || other.tenantName == _this.tenantName)&&(identical(other.landlordName, _this.landlordName) || other.landlordName == _this.landlordName)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.roomNumber, _this.roomNumber) || other.roomNumber == _this.roomNumber)&&(identical(other.moveInDate, _this.moveInDate) || other.moveInDate == _this.moveInDate)&&(identical(other.moveOutDate, _this.moveOutDate) || other.moveOutDate == _this.moveOutDate)&&(identical(other.securityDeposit, _this.securityDeposit) || other.securityDeposit == _this.securityDeposit)&&const DeepCollectionEquality().equals(other.billDeductions, _this.billDeductions)&&(identical(other.manualDeduction, _this.manualDeduction) || other.manualDeduction == _this.manualDeduction)&&(identical(other.manualDeductionReason, _this.manualDeductionReason) || other.manualDeductionReason == _this.manualDeductionReason)&&(identical(other.totalDeductions, _this.totalDeductions) || other.totalDeductions == _this.totalDeductions)&&(identical(other.refundAmount, _this.refundAmount) || other.refundAmount == _this.refundAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettlementStatement;
  return Object.hash(runtimeType,_this.occupancyId,_this.tenantName,_this.landlordName,_this.propertyName,_this.roomNumber,_this.moveInDate,_this.moveOutDate,_this.securityDeposit,const DeepCollectionEquality().hash(_this.billDeductions),_this.manualDeduction,_this.manualDeductionReason,_this.totalDeductions,_this.refundAmount);
}

@override
String toString() {
  final _this = this as SettlementStatement;
  return 'SettlementStatement(occupancyId: ${_this.occupancyId}, tenantName: ${_this.tenantName}, landlordName: ${_this.landlordName}, propertyName: ${_this.propertyName}, roomNumber: ${_this.roomNumber}, moveInDate: ${_this.moveInDate}, moveOutDate: ${_this.moveOutDate}, securityDeposit: ${_this.securityDeposit}, billDeductions: ${_this.billDeductions}, manualDeduction: ${_this.manualDeduction}, manualDeductionReason: ${_this.manualDeductionReason}, totalDeductions: ${_this.totalDeductions}, refundAmount: ${_this.refundAmount})';
}


}

/// @nodoc
abstract mixin class $SettlementStatementCopyWith<$Res>  {
  factory $SettlementStatementCopyWith(SettlementStatement value, $Res Function(SettlementStatement) _then) = _$SettlementStatementCopyWithImpl;
@useResult
$Res call({
 int occupancyId, String tenantName, String landlordName, String propertyName, String roomNumber, DateTime moveInDate, DateTime moveOutDate, double securityDeposit, List<SettlementBillDeduction> billDeductions, double manualDeduction, String? manualDeductionReason, double totalDeductions, double refundAmount
});




}
/// @nodoc
class _$SettlementStatementCopyWithImpl<$Res>
    implements $SettlementStatementCopyWith<$Res> {
  _$SettlementStatementCopyWithImpl(this._self, this._then);

  final SettlementStatement _self;
  final $Res Function(SettlementStatement) _then;

/// Create a copy of SettlementStatement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? occupancyId = null,Object? tenantName = null,Object? landlordName = null,Object? propertyName = null,Object? roomNumber = null,Object? moveInDate = null,Object? moveOutDate = null,Object? securityDeposit = null,Object? billDeductions = null,Object? manualDeduction = null,Object? manualDeductionReason = freezed,Object? totalDeductions = null,Object? refundAmount = null,}) {
  return _then(SettlementStatement(
occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,tenantName: null == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String,landlordName: null == landlordName ? _self.landlordName : landlordName // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,moveInDate: null == moveInDate ? _self.moveInDate : moveInDate // ignore: cast_nullable_to_non_nullable
as DateTime,moveOutDate: null == moveOutDate ? _self.moveOutDate : moveOutDate // ignore: cast_nullable_to_non_nullable
as DateTime,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,billDeductions: null == billDeductions ? _self.billDeductions : billDeductions // ignore: cast_nullable_to_non_nullable
as List<SettlementBillDeduction>,manualDeduction: null == manualDeduction ? _self.manualDeduction : manualDeduction // ignore: cast_nullable_to_non_nullable
as double,manualDeductionReason: freezed == manualDeductionReason ? _self.manualDeductionReason : manualDeductionReason // ignore: cast_nullable_to_non_nullable
as String?,totalDeductions: null == totalDeductions ? _self.totalDeductions : totalDeductions // ignore: cast_nullable_to_non_nullable
as double,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SettlementStatement].
extension SettlementStatementPatterns on SettlementStatement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettlementStatement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettlementStatement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettlementStatement value)  $default,){
final _that = this;
switch (_that) {
case _SettlementStatement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettlementStatement value)?  $default,){
final _that = this;
switch (_that) {
case _SettlementStatement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int occupancyId,  String tenantName,  String landlordName,  String propertyName,  String roomNumber,  DateTime moveInDate,  DateTime moveOutDate,  double securityDeposit,  List<SettlementBillDeduction> billDeductions,  double manualDeduction,  String? manualDeductionReason,  double totalDeductions,  double refundAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettlementStatement() when $default != null:
return $default(_that.occupancyId,_that.tenantName,_that.landlordName,_that.propertyName,_that.roomNumber,_that.moveInDate,_that.moveOutDate,_that.securityDeposit,_that.billDeductions,_that.manualDeduction,_that.manualDeductionReason,_that.totalDeductions,_that.refundAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int occupancyId,  String tenantName,  String landlordName,  String propertyName,  String roomNumber,  DateTime moveInDate,  DateTime moveOutDate,  double securityDeposit,  List<SettlementBillDeduction> billDeductions,  double manualDeduction,  String? manualDeductionReason,  double totalDeductions,  double refundAmount)  $default,) {final _that = this;
switch (_that) {
case _SettlementStatement():
return $default(_that.occupancyId,_that.tenantName,_that.landlordName,_that.propertyName,_that.roomNumber,_that.moveInDate,_that.moveOutDate,_that.securityDeposit,_that.billDeductions,_that.manualDeduction,_that.manualDeductionReason,_that.totalDeductions,_that.refundAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int occupancyId,  String tenantName,  String landlordName,  String propertyName,  String roomNumber,  DateTime moveInDate,  DateTime moveOutDate,  double securityDeposit,  List<SettlementBillDeduction> billDeductions,  double manualDeduction,  String? manualDeductionReason,  double totalDeductions,  double refundAmount)?  $default,) {final _that = this;
switch (_that) {
case _SettlementStatement() when $default != null:
return $default(_that.occupancyId,_that.tenantName,_that.landlordName,_that.propertyName,_that.roomNumber,_that.moveInDate,_that.moveOutDate,_that.securityDeposit,_that.billDeductions,_that.manualDeduction,_that.manualDeductionReason,_that.totalDeductions,_that.refundAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettlementStatement implements SettlementStatement {
  const _SettlementStatement({required this.occupancyId, required this.tenantName, required this.landlordName, required this.propertyName, required this.roomNumber, required this.moveInDate, required this.moveOutDate, required this.securityDeposit,  List<SettlementBillDeduction> billDeductions = const [], required this.manualDeduction, this.manualDeductionReason, required this.totalDeductions, required this.refundAmount}): _billDeductions = billDeductions;
  factory _SettlementStatement.fromJson(Map<String, dynamic> json) => _$SettlementStatementFromJson(json);

@override final  int occupancyId;
@override final  String tenantName;
@override final  String landlordName;
@override final  String propertyName;
@override final  String roomNumber;
@override final  DateTime moveInDate;
@override final  DateTime moveOutDate;
@override final  double securityDeposit;
 final  List<SettlementBillDeduction> _billDeductions;
@override@JsonKey() List<SettlementBillDeduction> get billDeductions {
  if (_billDeductions is EqualUnmodifiableListView) return _billDeductions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_billDeductions);
}

@override final  double manualDeduction;
@override final  String? manualDeductionReason;
@override final  double totalDeductions;
@override final  double refundAmount;

/// Create a copy of SettlementStatement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettlementStatementCopyWith<_SettlementStatement> get copyWith => __$SettlementStatementCopyWithImpl<_SettlementStatement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettlementStatementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettlementStatement&&(identical(other.occupancyId, occupancyId) || other.occupancyId == occupancyId)&&(identical(other.tenantName, tenantName) || other.tenantName == tenantName)&&(identical(other.landlordName, landlordName) || other.landlordName == landlordName)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.roomNumber, roomNumber) || other.roomNumber == roomNumber)&&(identical(other.moveInDate, moveInDate) || other.moveInDate == moveInDate)&&(identical(other.moveOutDate, moveOutDate) || other.moveOutDate == moveOutDate)&&(identical(other.securityDeposit, securityDeposit) || other.securityDeposit == securityDeposit)&&const DeepCollectionEquality().equals(other.billDeductions, _billDeductions)&&(identical(other.manualDeduction, manualDeduction) || other.manualDeduction == manualDeduction)&&(identical(other.manualDeductionReason, manualDeductionReason) || other.manualDeductionReason == manualDeductionReason)&&(identical(other.totalDeductions, totalDeductions) || other.totalDeductions == totalDeductions)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,occupancyId,tenantName,landlordName,propertyName,roomNumber,moveInDate,moveOutDate,securityDeposit,const DeepCollectionEquality().hash(_billDeductions),manualDeduction,manualDeductionReason,totalDeductions,refundAmount);
}

@override
String toString() {
    return 'SettlementStatement(occupancyId: $occupancyId, tenantName: $tenantName, landlordName: $landlordName, propertyName: $propertyName, roomNumber: $roomNumber, moveInDate: $moveInDate, moveOutDate: $moveOutDate, securityDeposit: $securityDeposit, billDeductions: $billDeductions, manualDeduction: $manualDeduction, manualDeductionReason: $manualDeductionReason, totalDeductions: $totalDeductions, refundAmount: $refundAmount)';
}


}

/// @nodoc
abstract mixin class _$SettlementStatementCopyWith<$Res> implements $SettlementStatementCopyWith<$Res> {
  factory _$SettlementStatementCopyWith(_SettlementStatement value, $Res Function(_SettlementStatement) _then) = __$SettlementStatementCopyWithImpl;
@override @useResult
$Res call({
 int occupancyId, String tenantName, String landlordName, String propertyName, String roomNumber, DateTime moveInDate, DateTime moveOutDate, double securityDeposit, List<SettlementBillDeduction> billDeductions, double manualDeduction, String? manualDeductionReason, double totalDeductions, double refundAmount
});




}
/// @nodoc
class __$SettlementStatementCopyWithImpl<$Res>
    implements _$SettlementStatementCopyWith<$Res> {
  __$SettlementStatementCopyWithImpl(this._self, this._then);

  final _SettlementStatement _self;
  final $Res Function(_SettlementStatement) _then;

/// Create a copy of SettlementStatement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? occupancyId = null,Object? tenantName = null,Object? landlordName = null,Object? propertyName = null,Object? roomNumber = null,Object? moveInDate = null,Object? moveOutDate = null,Object? securityDeposit = null,Object? billDeductions = null,Object? manualDeduction = null,Object? manualDeductionReason = freezed,Object? totalDeductions = null,Object? refundAmount = null,}) {
  return _then(_SettlementStatement(
occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,tenantName: null == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String,landlordName: null == landlordName ? _self.landlordName : landlordName // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,moveInDate: null == moveInDate ? _self.moveInDate : moveInDate // ignore: cast_nullable_to_non_nullable
as DateTime,moveOutDate: null == moveOutDate ? _self.moveOutDate : moveOutDate // ignore: cast_nullable_to_non_nullable
as DateTime,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,billDeductions: null == billDeductions ? _self._billDeductions : billDeductions // ignore: cast_nullable_to_non_nullable
as List<SettlementBillDeduction>,manualDeduction: null == manualDeduction ? _self.manualDeduction : manualDeduction // ignore: cast_nullable_to_non_nullable
as double,manualDeductionReason: freezed == manualDeductionReason ? _self.manualDeductionReason : manualDeductionReason // ignore: cast_nullable_to_non_nullable
as String?,totalDeductions: null == totalDeductions ? _self.totalDeductions : totalDeductions // ignore: cast_nullable_to_non_nullable
as double,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
