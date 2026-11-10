// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LedgerEntry {

 DateTime get date; LedgerEntryType get type; String get description; double get debit; double get credit; double get balance; int? get billId; BillType? get billType; int? get paymentId; PaymentMode? get paymentMode;
/// Create a copy of LedgerEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerEntryCopyWith<LedgerEntry> get copyWith => _$LedgerEntryCopyWithImpl<LedgerEntry>(this as LedgerEntry, _$identity);

  /// Serializes this LedgerEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LedgerEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerEntry&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.debit, _this.debit) || other.debit == _this.debit)&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.billId, _this.billId) || other.billId == _this.billId)&&(identical(other.billType, _this.billType) || other.billType == _this.billType)&&(identical(other.paymentId, _this.paymentId) || other.paymentId == _this.paymentId)&&(identical(other.paymentMode, _this.paymentMode) || other.paymentMode == _this.paymentMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LedgerEntry;
  return Object.hash(runtimeType,_this.date,_this.type,_this.description,_this.debit,_this.credit,_this.balance,_this.billId,_this.billType,_this.paymentId,_this.paymentMode);
}

@override
String toString() {
  final _this = this as LedgerEntry;
  return 'LedgerEntry(date: ${_this.date}, type: ${_this.type}, description: ${_this.description}, debit: ${_this.debit}, credit: ${_this.credit}, balance: ${_this.balance}, billId: ${_this.billId}, billType: ${_this.billType}, paymentId: ${_this.paymentId}, paymentMode: ${_this.paymentMode})';
}


}

/// @nodoc
abstract mixin class $LedgerEntryCopyWith<$Res>  {
  factory $LedgerEntryCopyWith(LedgerEntry value, $Res Function(LedgerEntry) _then) = _$LedgerEntryCopyWithImpl;
@useResult
$Res call({
 DateTime date, LedgerEntryType type, String description, double debit, double credit, double balance, int? billId, BillType? billType, int? paymentId, PaymentMode? paymentMode
});




}
/// @nodoc
class _$LedgerEntryCopyWithImpl<$Res>
    implements $LedgerEntryCopyWith<$Res> {
  _$LedgerEntryCopyWithImpl(this._self, this._then);

  final LedgerEntry _self;
  final $Res Function(LedgerEntry) _then;

/// Create a copy of LedgerEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? type = null,Object? description = null,Object? debit = null,Object? credit = null,Object? balance = null,Object? billId = freezed,Object? billType = freezed,Object? paymentId = freezed,Object? paymentMode = freezed,}) {
  return _then(LedgerEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LedgerEntryType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,debit: null == debit ? _self.debit : debit // ignore: cast_nullable_to_non_nullable
as double,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,billId: freezed == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as int?,billType: freezed == billType ? _self.billType : billType // ignore: cast_nullable_to_non_nullable
as BillType?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int?,paymentMode: freezed == paymentMode ? _self.paymentMode : paymentMode // ignore: cast_nullable_to_non_nullable
as PaymentMode?,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerEntry].
extension LedgerEntryPatterns on LedgerEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerEntry value)  $default,){
final _that = this;
switch (_that) {
case _LedgerEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  LedgerEntryType type,  String description,  double debit,  double credit,  double balance,  int? billId,  BillType? billType,  int? paymentId,  PaymentMode? paymentMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
return $default(_that.date,_that.type,_that.description,_that.debit,_that.credit,_that.balance,_that.billId,_that.billType,_that.paymentId,_that.paymentMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  LedgerEntryType type,  String description,  double debit,  double credit,  double balance,  int? billId,  BillType? billType,  int? paymentId,  PaymentMode? paymentMode)  $default,) {final _that = this;
switch (_that) {
case _LedgerEntry():
return $default(_that.date,_that.type,_that.description,_that.debit,_that.credit,_that.balance,_that.billId,_that.billType,_that.paymentId,_that.paymentMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  LedgerEntryType type,  String description,  double debit,  double credit,  double balance,  int? billId,  BillType? billType,  int? paymentId,  PaymentMode? paymentMode)?  $default,) {final _that = this;
switch (_that) {
case _LedgerEntry() when $default != null:
return $default(_that.date,_that.type,_that.description,_that.debit,_that.credit,_that.balance,_that.billId,_that.billType,_that.paymentId,_that.paymentMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LedgerEntry implements LedgerEntry {
  const _LedgerEntry({required this.date, required this.type, required this.description, required this.debit, required this.credit, required this.balance, this.billId, this.billType, this.paymentId, this.paymentMode});
  factory _LedgerEntry.fromJson(Map<String, dynamic> json) => _$LedgerEntryFromJson(json);

@override final  DateTime date;
@override final  LedgerEntryType type;
@override final  String description;
@override final  double debit;
@override final  double credit;
@override final  double balance;
@override final  int? billId;
@override final  BillType? billType;
@override final  int? paymentId;
@override final  PaymentMode? paymentMode;

/// Create a copy of LedgerEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerEntryCopyWith<_LedgerEntry> get copyWith => __$LedgerEntryCopyWithImpl<_LedgerEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.debit, debit) || other.debit == debit)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.billId, billId) || other.billId == billId)&&(identical(other.billType, billType) || other.billType == billType)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.paymentMode, paymentMode) || other.paymentMode == paymentMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,type,description,debit,credit,balance,billId,billType,paymentId,paymentMode);
}

@override
String toString() {
    return 'LedgerEntry(date: $date, type: $type, description: $description, debit: $debit, credit: $credit, balance: $balance, billId: $billId, billType: $billType, paymentId: $paymentId, paymentMode: $paymentMode)';
}


}

/// @nodoc
abstract mixin class _$LedgerEntryCopyWith<$Res> implements $LedgerEntryCopyWith<$Res> {
  factory _$LedgerEntryCopyWith(_LedgerEntry value, $Res Function(_LedgerEntry) _then) = __$LedgerEntryCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, LedgerEntryType type, String description, double debit, double credit, double balance, int? billId, BillType? billType, int? paymentId, PaymentMode? paymentMode
});




}
/// @nodoc
class __$LedgerEntryCopyWithImpl<$Res>
    implements _$LedgerEntryCopyWith<$Res> {
  __$LedgerEntryCopyWithImpl(this._self, this._then);

  final _LedgerEntry _self;
  final $Res Function(_LedgerEntry) _then;

/// Create a copy of LedgerEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? type = null,Object? description = null,Object? debit = null,Object? credit = null,Object? balance = null,Object? billId = freezed,Object? billType = freezed,Object? paymentId = freezed,Object? paymentMode = freezed,}) {
  return _then(_LedgerEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LedgerEntryType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,debit: null == debit ? _self.debit : debit // ignore: cast_nullable_to_non_nullable
as double,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as double,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,billId: freezed == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as int?,billType: freezed == billType ? _self.billType : billType // ignore: cast_nullable_to_non_nullable
as BillType?,paymentId: freezed == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int?,paymentMode: freezed == paymentMode ? _self.paymentMode : paymentMode // ignore: cast_nullable_to_non_nullable
as PaymentMode?,
  ));
}


}


/// @nodoc
mixin _$LedgerStatement {

 int get occupancyId; String get tenantName; String get tenantPhone; String get roomNumber; String get propertyName; String get landlordName; String get landlordPhone; DateTime get moveInDate; DateTime? get agreementEndDate; DateTime get statementDate; List<LedgerEntry> get entries; double get totalBilled; double get totalPaid; double get currentBalance;
/// Create a copy of LedgerStatement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerStatementCopyWith<LedgerStatement> get copyWith => _$LedgerStatementCopyWithImpl<LedgerStatement>(this as LedgerStatement, _$identity);

  /// Serializes this LedgerStatement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LedgerStatement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerStatement&&(identical(other.occupancyId, _this.occupancyId) || other.occupancyId == _this.occupancyId)&&(identical(other.tenantName, _this.tenantName) || other.tenantName == _this.tenantName)&&(identical(other.tenantPhone, _this.tenantPhone) || other.tenantPhone == _this.tenantPhone)&&(identical(other.roomNumber, _this.roomNumber) || other.roomNumber == _this.roomNumber)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.landlordName, _this.landlordName) || other.landlordName == _this.landlordName)&&(identical(other.landlordPhone, _this.landlordPhone) || other.landlordPhone == _this.landlordPhone)&&(identical(other.moveInDate, _this.moveInDate) || other.moveInDate == _this.moveInDate)&&(identical(other.agreementEndDate, _this.agreementEndDate) || other.agreementEndDate == _this.agreementEndDate)&&(identical(other.statementDate, _this.statementDate) || other.statementDate == _this.statementDate)&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.totalBilled, _this.totalBilled) || other.totalBilled == _this.totalBilled)&&(identical(other.totalPaid, _this.totalPaid) || other.totalPaid == _this.totalPaid)&&(identical(other.currentBalance, _this.currentBalance) || other.currentBalance == _this.currentBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LedgerStatement;
  return Object.hash(runtimeType,_this.occupancyId,_this.tenantName,_this.tenantPhone,_this.roomNumber,_this.propertyName,_this.landlordName,_this.landlordPhone,_this.moveInDate,_this.agreementEndDate,_this.statementDate,const DeepCollectionEquality().hash(_this.entries),_this.totalBilled,_this.totalPaid,_this.currentBalance);
}

@override
String toString() {
  final _this = this as LedgerStatement;
  return 'LedgerStatement(occupancyId: ${_this.occupancyId}, tenantName: ${_this.tenantName}, tenantPhone: ${_this.tenantPhone}, roomNumber: ${_this.roomNumber}, propertyName: ${_this.propertyName}, landlordName: ${_this.landlordName}, landlordPhone: ${_this.landlordPhone}, moveInDate: ${_this.moveInDate}, agreementEndDate: ${_this.agreementEndDate}, statementDate: ${_this.statementDate}, entries: ${_this.entries}, totalBilled: ${_this.totalBilled}, totalPaid: ${_this.totalPaid}, currentBalance: ${_this.currentBalance})';
}


}

/// @nodoc
abstract mixin class $LedgerStatementCopyWith<$Res>  {
  factory $LedgerStatementCopyWith(LedgerStatement value, $Res Function(LedgerStatement) _then) = _$LedgerStatementCopyWithImpl;
@useResult
$Res call({
 int occupancyId, String tenantName, String tenantPhone, String roomNumber, String propertyName, String landlordName, String landlordPhone, DateTime moveInDate, DateTime? agreementEndDate, DateTime statementDate, List<LedgerEntry> entries, double totalBilled, double totalPaid, double currentBalance
});




}
/// @nodoc
class _$LedgerStatementCopyWithImpl<$Res>
    implements $LedgerStatementCopyWith<$Res> {
  _$LedgerStatementCopyWithImpl(this._self, this._then);

  final LedgerStatement _self;
  final $Res Function(LedgerStatement) _then;

/// Create a copy of LedgerStatement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? occupancyId = null,Object? tenantName = null,Object? tenantPhone = null,Object? roomNumber = null,Object? propertyName = null,Object? landlordName = null,Object? landlordPhone = null,Object? moveInDate = null,Object? agreementEndDate = freezed,Object? statementDate = null,Object? entries = null,Object? totalBilled = null,Object? totalPaid = null,Object? currentBalance = null,}) {
  return _then(LedgerStatement(
occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,tenantName: null == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String,tenantPhone: null == tenantPhone ? _self.tenantPhone : tenantPhone // ignore: cast_nullable_to_non_nullable
as String,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,landlordName: null == landlordName ? _self.landlordName : landlordName // ignore: cast_nullable_to_non_nullable
as String,landlordPhone: null == landlordPhone ? _self.landlordPhone : landlordPhone // ignore: cast_nullable_to_non_nullable
as String,moveInDate: null == moveInDate ? _self.moveInDate : moveInDate // ignore: cast_nullable_to_non_nullable
as DateTime,agreementEndDate: freezed == agreementEndDate ? _self.agreementEndDate : agreementEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,statementDate: null == statementDate ? _self.statementDate : statementDate // ignore: cast_nullable_to_non_nullable
as DateTime,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LedgerEntry>,totalBilled: null == totalBilled ? _self.totalBilled : totalBilled // ignore: cast_nullable_to_non_nullable
as double,totalPaid: null == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as double,currentBalance: null == currentBalance ? _self.currentBalance : currentBalance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerStatement].
extension LedgerStatementPatterns on LedgerStatement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerStatement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerStatement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerStatement value)  $default,){
final _that = this;
switch (_that) {
case _LedgerStatement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerStatement value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerStatement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int occupancyId,  String tenantName,  String tenantPhone,  String roomNumber,  String propertyName,  String landlordName,  String landlordPhone,  DateTime moveInDate,  DateTime? agreementEndDate,  DateTime statementDate,  List<LedgerEntry> entries,  double totalBilled,  double totalPaid,  double currentBalance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerStatement() when $default != null:
return $default(_that.occupancyId,_that.tenantName,_that.tenantPhone,_that.roomNumber,_that.propertyName,_that.landlordName,_that.landlordPhone,_that.moveInDate,_that.agreementEndDate,_that.statementDate,_that.entries,_that.totalBilled,_that.totalPaid,_that.currentBalance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int occupancyId,  String tenantName,  String tenantPhone,  String roomNumber,  String propertyName,  String landlordName,  String landlordPhone,  DateTime moveInDate,  DateTime? agreementEndDate,  DateTime statementDate,  List<LedgerEntry> entries,  double totalBilled,  double totalPaid,  double currentBalance)  $default,) {final _that = this;
switch (_that) {
case _LedgerStatement():
return $default(_that.occupancyId,_that.tenantName,_that.tenantPhone,_that.roomNumber,_that.propertyName,_that.landlordName,_that.landlordPhone,_that.moveInDate,_that.agreementEndDate,_that.statementDate,_that.entries,_that.totalBilled,_that.totalPaid,_that.currentBalance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int occupancyId,  String tenantName,  String tenantPhone,  String roomNumber,  String propertyName,  String landlordName,  String landlordPhone,  DateTime moveInDate,  DateTime? agreementEndDate,  DateTime statementDate,  List<LedgerEntry> entries,  double totalBilled,  double totalPaid,  double currentBalance)?  $default,) {final _that = this;
switch (_that) {
case _LedgerStatement() when $default != null:
return $default(_that.occupancyId,_that.tenantName,_that.tenantPhone,_that.roomNumber,_that.propertyName,_that.landlordName,_that.landlordPhone,_that.moveInDate,_that.agreementEndDate,_that.statementDate,_that.entries,_that.totalBilled,_that.totalPaid,_that.currentBalance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LedgerStatement implements LedgerStatement {
  const _LedgerStatement({required this.occupancyId, required this.tenantName, required this.tenantPhone, required this.roomNumber, required this.propertyName, required this.landlordName, required this.landlordPhone, required this.moveInDate, this.agreementEndDate, required this.statementDate, required  List<LedgerEntry> entries, required this.totalBilled, required this.totalPaid, required this.currentBalance}): _entries = entries;
  factory _LedgerStatement.fromJson(Map<String, dynamic> json) => _$LedgerStatementFromJson(json);

@override final  int occupancyId;
@override final  String tenantName;
@override final  String tenantPhone;
@override final  String roomNumber;
@override final  String propertyName;
@override final  String landlordName;
@override final  String landlordPhone;
@override final  DateTime moveInDate;
@override final  DateTime? agreementEndDate;
@override final  DateTime statementDate;
 final  List<LedgerEntry> _entries;
@override List<LedgerEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override final  double totalBilled;
@override final  double totalPaid;
@override final  double currentBalance;

/// Create a copy of LedgerStatement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerStatementCopyWith<_LedgerStatement> get copyWith => __$LedgerStatementCopyWithImpl<_LedgerStatement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerStatementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerStatement&&(identical(other.occupancyId, occupancyId) || other.occupancyId == occupancyId)&&(identical(other.tenantName, tenantName) || other.tenantName == tenantName)&&(identical(other.tenantPhone, tenantPhone) || other.tenantPhone == tenantPhone)&&(identical(other.roomNumber, roomNumber) || other.roomNumber == roomNumber)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.landlordName, landlordName) || other.landlordName == landlordName)&&(identical(other.landlordPhone, landlordPhone) || other.landlordPhone == landlordPhone)&&(identical(other.moveInDate, moveInDate) || other.moveInDate == moveInDate)&&(identical(other.agreementEndDate, agreementEndDate) || other.agreementEndDate == agreementEndDate)&&(identical(other.statementDate, statementDate) || other.statementDate == statementDate)&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.totalBilled, totalBilled) || other.totalBilled == totalBilled)&&(identical(other.totalPaid, totalPaid) || other.totalPaid == totalPaid)&&(identical(other.currentBalance, currentBalance) || other.currentBalance == currentBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,occupancyId,tenantName,tenantPhone,roomNumber,propertyName,landlordName,landlordPhone,moveInDate,agreementEndDate,statementDate,const DeepCollectionEquality().hash(_entries),totalBilled,totalPaid,currentBalance);
}

@override
String toString() {
    return 'LedgerStatement(occupancyId: $occupancyId, tenantName: $tenantName, tenantPhone: $tenantPhone, roomNumber: $roomNumber, propertyName: $propertyName, landlordName: $landlordName, landlordPhone: $landlordPhone, moveInDate: $moveInDate, agreementEndDate: $agreementEndDate, statementDate: $statementDate, entries: $entries, totalBilled: $totalBilled, totalPaid: $totalPaid, currentBalance: $currentBalance)';
}


}

/// @nodoc
abstract mixin class _$LedgerStatementCopyWith<$Res> implements $LedgerStatementCopyWith<$Res> {
  factory _$LedgerStatementCopyWith(_LedgerStatement value, $Res Function(_LedgerStatement) _then) = __$LedgerStatementCopyWithImpl;
@override @useResult
$Res call({
 int occupancyId, String tenantName, String tenantPhone, String roomNumber, String propertyName, String landlordName, String landlordPhone, DateTime moveInDate, DateTime? agreementEndDate, DateTime statementDate, List<LedgerEntry> entries, double totalBilled, double totalPaid, double currentBalance
});




}
/// @nodoc
class __$LedgerStatementCopyWithImpl<$Res>
    implements _$LedgerStatementCopyWith<$Res> {
  __$LedgerStatementCopyWithImpl(this._self, this._then);

  final _LedgerStatement _self;
  final $Res Function(_LedgerStatement) _then;

/// Create a copy of LedgerStatement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? occupancyId = null,Object? tenantName = null,Object? tenantPhone = null,Object? roomNumber = null,Object? propertyName = null,Object? landlordName = null,Object? landlordPhone = null,Object? moveInDate = null,Object? agreementEndDate = freezed,Object? statementDate = null,Object? entries = null,Object? totalBilled = null,Object? totalPaid = null,Object? currentBalance = null,}) {
  return _then(_LedgerStatement(
occupancyId: null == occupancyId ? _self.occupancyId : occupancyId // ignore: cast_nullable_to_non_nullable
as int,tenantName: null == tenantName ? _self.tenantName : tenantName // ignore: cast_nullable_to_non_nullable
as String,tenantPhone: null == tenantPhone ? _self.tenantPhone : tenantPhone // ignore: cast_nullable_to_non_nullable
as String,roomNumber: null == roomNumber ? _self.roomNumber : roomNumber // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,landlordName: null == landlordName ? _self.landlordName : landlordName // ignore: cast_nullable_to_non_nullable
as String,landlordPhone: null == landlordPhone ? _self.landlordPhone : landlordPhone // ignore: cast_nullable_to_non_nullable
as String,moveInDate: null == moveInDate ? _self.moveInDate : moveInDate // ignore: cast_nullable_to_non_nullable
as DateTime,agreementEndDate: freezed == agreementEndDate ? _self.agreementEndDate : agreementEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,statementDate: null == statementDate ? _self.statementDate : statementDate // ignore: cast_nullable_to_non_nullable
as DateTime,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LedgerEntry>,totalBilled: null == totalBilled ? _self.totalBilled : totalBilled // ignore: cast_nullable_to_non_nullable
as double,totalPaid: null == totalPaid ? _self.totalPaid : totalPaid // ignore: cast_nullable_to_non_nullable
as double,currentBalance: null == currentBalance ? _self.currentBalance : currentBalance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
