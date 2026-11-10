// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BillSettingsData {

 int get id; String get billNumberPrefix; int get dueDateOffsetDays; bool get autoReminders; DateTime get updatedAt;
/// Create a copy of BillSettingsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillSettingsDataCopyWith<BillSettingsData> get copyWith => _$BillSettingsDataCopyWithImpl<BillSettingsData>(this as BillSettingsData, _$identity);

  /// Serializes this BillSettingsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BillSettingsData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillSettingsData&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.billNumberPrefix, _this.billNumberPrefix) || other.billNumberPrefix == _this.billNumberPrefix)&&(identical(other.dueDateOffsetDays, _this.dueDateOffsetDays) || other.dueDateOffsetDays == _this.dueDateOffsetDays)&&(identical(other.autoReminders, _this.autoReminders) || other.autoReminders == _this.autoReminders)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BillSettingsData;
  return Object.hash(runtimeType,_this.id,_this.billNumberPrefix,_this.dueDateOffsetDays,_this.autoReminders,_this.updatedAt);
}

@override
String toString() {
  final _this = this as BillSettingsData;
  return 'BillSettingsData(id: ${_this.id}, billNumberPrefix: ${_this.billNumberPrefix}, dueDateOffsetDays: ${_this.dueDateOffsetDays}, autoReminders: ${_this.autoReminders}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $BillSettingsDataCopyWith<$Res>  {
  factory $BillSettingsDataCopyWith(BillSettingsData value, $Res Function(BillSettingsData) _then) = _$BillSettingsDataCopyWithImpl;
@useResult
$Res call({
 int id, String billNumberPrefix, int dueDateOffsetDays, bool autoReminders, DateTime updatedAt
});




}
/// @nodoc
class _$BillSettingsDataCopyWithImpl<$Res>
    implements $BillSettingsDataCopyWith<$Res> {
  _$BillSettingsDataCopyWithImpl(this._self, this._then);

  final BillSettingsData _self;
  final $Res Function(BillSettingsData) _then;

/// Create a copy of BillSettingsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? billNumberPrefix = null,Object? dueDateOffsetDays = null,Object? autoReminders = null,Object? updatedAt = null,}) {
  return _then(BillSettingsData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,billNumberPrefix: null == billNumberPrefix ? _self.billNumberPrefix : billNumberPrefix // ignore: cast_nullable_to_non_nullable
as String,dueDateOffsetDays: null == dueDateOffsetDays ? _self.dueDateOffsetDays : dueDateOffsetDays // ignore: cast_nullable_to_non_nullable
as int,autoReminders: null == autoReminders ? _self.autoReminders : autoReminders // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BillSettingsData].
extension BillSettingsDataPatterns on BillSettingsData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillSettingsData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillSettingsData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillSettingsData value)  $default,){
final _that = this;
switch (_that) {
case _BillSettingsData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillSettingsData value)?  $default,){
final _that = this;
switch (_that) {
case _BillSettingsData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String billNumberPrefix,  int dueDateOffsetDays,  bool autoReminders,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillSettingsData() when $default != null:
return $default(_that.id,_that.billNumberPrefix,_that.dueDateOffsetDays,_that.autoReminders,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String billNumberPrefix,  int dueDateOffsetDays,  bool autoReminders,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _BillSettingsData():
return $default(_that.id,_that.billNumberPrefix,_that.dueDateOffsetDays,_that.autoReminders,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String billNumberPrefix,  int dueDateOffsetDays,  bool autoReminders,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _BillSettingsData() when $default != null:
return $default(_that.id,_that.billNumberPrefix,_that.dueDateOffsetDays,_that.autoReminders,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BillSettingsData implements BillSettingsData {
  const _BillSettingsData({required this.id, this.billNumberPrefix = 'INV', this.dueDateOffsetDays = 10, this.autoReminders = true, required this.updatedAt});
  factory _BillSettingsData.fromJson(Map<String, dynamic> json) => _$BillSettingsDataFromJson(json);

@override final  int id;
@override@JsonKey() final  String billNumberPrefix;
@override@JsonKey() final  int dueDateOffsetDays;
@override@JsonKey() final  bool autoReminders;
@override final  DateTime updatedAt;

/// Create a copy of BillSettingsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillSettingsDataCopyWith<_BillSettingsData> get copyWith => __$BillSettingsDataCopyWithImpl<_BillSettingsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillSettingsDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillSettingsData&&(identical(other.id, id) || other.id == id)&&(identical(other.billNumberPrefix, billNumberPrefix) || other.billNumberPrefix == billNumberPrefix)&&(identical(other.dueDateOffsetDays, dueDateOffsetDays) || other.dueDateOffsetDays == dueDateOffsetDays)&&(identical(other.autoReminders, autoReminders) || other.autoReminders == autoReminders)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,billNumberPrefix,dueDateOffsetDays,autoReminders,updatedAt);
}

@override
String toString() {
    return 'BillSettingsData(id: $id, billNumberPrefix: $billNumberPrefix, dueDateOffsetDays: $dueDateOffsetDays, autoReminders: $autoReminders, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$BillSettingsDataCopyWith<$Res> implements $BillSettingsDataCopyWith<$Res> {
  factory _$BillSettingsDataCopyWith(_BillSettingsData value, $Res Function(_BillSettingsData) _then) = __$BillSettingsDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String billNumberPrefix, int dueDateOffsetDays, bool autoReminders, DateTime updatedAt
});




}
/// @nodoc
class __$BillSettingsDataCopyWithImpl<$Res>
    implements _$BillSettingsDataCopyWith<$Res> {
  __$BillSettingsDataCopyWithImpl(this._self, this._then);

  final _BillSettingsData _self;
  final $Res Function(_BillSettingsData) _then;

/// Create a copy of BillSettingsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? billNumberPrefix = null,Object? dueDateOffsetDays = null,Object? autoReminders = null,Object? updatedAt = null,}) {
  return _then(_BillSettingsData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,billNumberPrefix: null == billNumberPrefix ? _self.billNumberPrefix : billNumberPrefix // ignore: cast_nullable_to_non_nullable
as String,dueDateOffsetDays: null == dueDateOffsetDays ? _self.dueDateOffsetDays : dueDateOffsetDays // ignore: cast_nullable_to_non_nullable
as int,autoReminders: null == autoReminders ? _self.autoReminders : autoReminders // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
