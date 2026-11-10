// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deposit_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DepositTransaction {

 int get id; int get occupancyId; DepositTransactionType get transactionType; double get amount; DateTime get transactionDate; String? get notes; DateTime get createdAt;
/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepositTransactionCopyWith<DepositTransaction> get copyWith => _$DepositTransactionCopyWithImpl<DepositTransaction>(this as DepositTransaction, _$identity);

  /// Serializes this DepositTransaction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DepositTransaction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DepositTransaction&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.occupancyId, _this.occupancyId) || other.occupancyId == _this.occupancyId)&&(identical(other.transactionType, _this.transactionType) || other.transactionType == _this.transactionType)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.transactionDate, _this.transactionDate) || other.transactionDate == _this.transactionDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DepositTransaction;
  return Object.hash(runtimeType,_this.id,_this.occupancyId,_this.transactionType,_this.amount,_this.transactionDate,_this.notes,_this.createdAt);
}

@override
String toString() {
  final _this = this as DepositTransaction;
  return 'DepositTransaction(id: ${_this.id}, occupancyId: ${_this.occupancyId}, transactionType: ${_this.transactionType}, amount: ${_this.amount}, transactionDate: ${_this.transactionDate}, notes: ${_this.notes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $DepositTransactionCopyWith<$Res>  {
  factory $DepositTransactionCopyWith(DepositTransaction value, $Res Function(DepositTransaction) _then) = _$DepositTransactionCopyWithImpl;
@useResult
$Res call({
 int id, int occupancyId, DepositTransactionType transactionType, double amount, DateTime transactionDate, String? notes, DateTime createdAt
});




}
/// @nodoc
class _$DepositTransactionCopyWithImpl<$Res>
    implements $DepositTransactionCopyWith<$Res> {
  _$DepositTransactionCopyWithImpl(this._self, this._then);

  final DepositTransaction _self;
  final $Res Function(DepositTransaction) _then;

/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? occupancyId = null,Object? transactionType = null,Object? amount = null,Object? transactionDate = null,Object? notes = freezed,Object? createdAt = null,}) {
  return _then(DepositTransaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as DepositTransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DepositTransaction].
extension DepositTransactionPatterns on DepositTransaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DepositTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DepositTransaction value)  $default,){
final _that = this;
switch (_that) {
case _DepositTransaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DepositTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int occupancyId,  DepositTransactionType transactionType,  double amount,  DateTime transactionDate,  String? notes,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
return $default(_that.id,_that.occupancyId,_that.transactionType,_that.amount,_that.transactionDate,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int occupancyId,  DepositTransactionType transactionType,  double amount,  DateTime transactionDate,  String? notes,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _DepositTransaction():
return $default(_that.id,_that.occupancyId,_that.transactionType,_that.amount,_that.transactionDate,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int occupancyId,  DepositTransactionType transactionType,  double amount,  DateTime transactionDate,  String? notes,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DepositTransaction() when $default != null:
return $default(_that.id,_that.occupancyId,_that.transactionType,_that.amount,_that.transactionDate,_that.notes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DepositTransaction implements DepositTransaction {
  const _DepositTransaction({required this.id, required this.occupancyId, required this.transactionType, required this.amount, required this.transactionDate, this.notes, required this.createdAt});
  factory _DepositTransaction.fromJson(Map<String, dynamic> json) => _$DepositTransactionFromJson(json);

@override final  int id;
@override final  int occupancyId;
@override final  DepositTransactionType transactionType;
@override final  double amount;
@override final  DateTime transactionDate;
@override final  String? notes;
@override final  DateTime createdAt;

/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepositTransactionCopyWith<_DepositTransaction> get copyWith => __$DepositTransactionCopyWithImpl<_DepositTransaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DepositTransactionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DepositTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.occupancyId, occupancyId) || other.occupancyId == occupancyId)&&(identical(other.transactionType, transactionType) || other.transactionType == transactionType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,occupancyId,transactionType,amount,transactionDate,notes,createdAt);
}

@override
String toString() {
    return 'DepositTransaction(id: $id, occupancyId: $occupancyId, transactionType: $transactionType, amount: $amount, transactionDate: $transactionDate, notes: $notes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DepositTransactionCopyWith<$Res> implements $DepositTransactionCopyWith<$Res> {
  factory _$DepositTransactionCopyWith(_DepositTransaction value, $Res Function(_DepositTransaction) _then) = __$DepositTransactionCopyWithImpl;
@override @useResult
$Res call({
 int id, int occupancyId, DepositTransactionType transactionType, double amount, DateTime transactionDate, String? notes, DateTime createdAt
});




}
/// @nodoc
class __$DepositTransactionCopyWithImpl<$Res>
    implements _$DepositTransactionCopyWith<$Res> {
  __$DepositTransactionCopyWithImpl(this._self, this._then);

  final _DepositTransaction _self;
  final $Res Function(_DepositTransaction) _then;

/// Create a copy of DepositTransaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? occupancyId = null,Object? transactionType = null,Object? amount = null,Object? transactionDate = null,Object? notes = freezed,Object? createdAt = null,}) {
  return _then(_DepositTransaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as DepositTransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
