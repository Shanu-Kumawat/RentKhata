// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'landlord.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Landlord {

 int get id; String get name; String? get upiId; String? get phone; String? get photoPath; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Landlord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LandlordCopyWith<Landlord> get copyWith => _$LandlordCopyWithImpl<Landlord>(this as Landlord, _$identity);

  /// Serializes this Landlord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Landlord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Landlord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.upiId, _this.upiId) || other.upiId == _this.upiId)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Landlord;
  return Object.hash(runtimeType,_this.id,_this.name,_this.upiId,_this.phone,_this.photoPath,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Landlord;
  return 'Landlord(id: ${_this.id}, name: ${_this.name}, upiId: ${_this.upiId}, phone: ${_this.phone}, photoPath: ${_this.photoPath}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $LandlordCopyWith<$Res>  {
  factory $LandlordCopyWith(Landlord value, $Res Function(Landlord) _then) = _$LandlordCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? upiId, String? phone, String? photoPath, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$LandlordCopyWithImpl<$Res>
    implements $LandlordCopyWith<$Res> {
  _$LandlordCopyWithImpl(this._self, this._then);

  final Landlord _self;
  final $Res Function(Landlord) _then;

/// Create a copy of Landlord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? upiId = freezed,Object? phone = freezed,Object? photoPath = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(Landlord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,upiId: freezed == upiId ? _self.upiId : upiId // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Landlord].
extension LandlordPatterns on Landlord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Landlord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Landlord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Landlord value)  $default,){
final _that = this;
switch (_that) {
case _Landlord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Landlord value)?  $default,){
final _that = this;
switch (_that) {
case _Landlord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? upiId,  String? phone,  String? photoPath,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Landlord() when $default != null:
return $default(_that.id,_that.name,_that.upiId,_that.phone,_that.photoPath,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? upiId,  String? phone,  String? photoPath,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Landlord():
return $default(_that.id,_that.name,_that.upiId,_that.phone,_that.photoPath,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? upiId,  String? phone,  String? photoPath,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Landlord() when $default != null:
return $default(_that.id,_that.name,_that.upiId,_that.phone,_that.photoPath,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Landlord implements Landlord {
  const _Landlord({required this.id, required this.name, this.upiId, this.phone, this.photoPath, required this.createdAt, required this.updatedAt});
  factory _Landlord.fromJson(Map<String, dynamic> json) => _$LandlordFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? upiId;
@override final  String? phone;
@override final  String? photoPath;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Landlord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LandlordCopyWith<_Landlord> get copyWith => __$LandlordCopyWithImpl<_Landlord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LandlordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Landlord&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.upiId, upiId) || other.upiId == upiId)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,upiId,phone,photoPath,createdAt,updatedAt);
}

@override
String toString() {
    return 'Landlord(id: $id, name: $name, upiId: $upiId, phone: $phone, photoPath: $photoPath, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LandlordCopyWith<$Res> implements $LandlordCopyWith<$Res> {
  factory _$LandlordCopyWith(_Landlord value, $Res Function(_Landlord) _then) = __$LandlordCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? upiId, String? phone, String? photoPath, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$LandlordCopyWithImpl<$Res>
    implements _$LandlordCopyWith<$Res> {
  __$LandlordCopyWithImpl(this._self, this._then);

  final _Landlord _self;
  final $Res Function(_Landlord) _then;

/// Create a copy of Landlord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? upiId = freezed,Object? phone = freezed,Object? photoPath = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Landlord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,upiId: freezed == upiId ? _self.upiId : upiId // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
