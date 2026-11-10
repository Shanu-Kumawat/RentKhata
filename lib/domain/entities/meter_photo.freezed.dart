// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meter_photo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MeterPhoto {

 int get id; int get billId; String get photoPath; int get photoOrder; DateTime get createdAt;
/// Create a copy of MeterPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeterPhotoCopyWith<MeterPhoto> get copyWith => _$MeterPhotoCopyWithImpl<MeterPhoto>(this as MeterPhoto, _$identity);

  /// Serializes this MeterPhoto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeterPhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeterPhoto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.billId, _this.billId) || other.billId == _this.billId)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath)&&(identical(other.photoOrder, _this.photoOrder) || other.photoOrder == _this.photoOrder)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeterPhoto;
  return Object.hash(runtimeType,_this.id,_this.billId,_this.photoPath,_this.photoOrder,_this.createdAt);
}

@override
String toString() {
  final _this = this as MeterPhoto;
  return 'MeterPhoto(id: ${_this.id}, billId: ${_this.billId}, photoPath: ${_this.photoPath}, photoOrder: ${_this.photoOrder}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MeterPhotoCopyWith<$Res>  {
  factory $MeterPhotoCopyWith(MeterPhoto value, $Res Function(MeterPhoto) _then) = _$MeterPhotoCopyWithImpl;
@useResult
$Res call({
 int id, int billId, String photoPath, int photoOrder, DateTime createdAt
});




}
/// @nodoc
class _$MeterPhotoCopyWithImpl<$Res>
    implements $MeterPhotoCopyWith<$Res> {
  _$MeterPhotoCopyWithImpl(this._self, this._then);

  final MeterPhoto _self;
  final $Res Function(MeterPhoto) _then;

/// Create a copy of MeterPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? billId = null,Object? photoPath = null,Object? photoOrder = null,Object? createdAt = null,}) {
  return _then(MeterPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,billId: null == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as int,photoPath: null == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String,photoOrder: null == photoOrder ? _self.photoOrder : photoOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MeterPhoto].
extension MeterPhotoPatterns on MeterPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeterPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeterPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeterPhoto value)  $default,){
final _that = this;
switch (_that) {
case _MeterPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeterPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _MeterPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int billId,  String photoPath,  int photoOrder,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeterPhoto() when $default != null:
return $default(_that.id,_that.billId,_that.photoPath,_that.photoOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int billId,  String photoPath,  int photoOrder,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MeterPhoto():
return $default(_that.id,_that.billId,_that.photoPath,_that.photoOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int billId,  String photoPath,  int photoOrder,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MeterPhoto() when $default != null:
return $default(_that.id,_that.billId,_that.photoPath,_that.photoOrder,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeterPhoto implements MeterPhoto {
  const _MeterPhoto({required this.id, required this.billId, required this.photoPath, this.photoOrder = 1, required this.createdAt});
  factory _MeterPhoto.fromJson(Map<String, dynamic> json) => _$MeterPhotoFromJson(json);

@override final  int id;
@override final  int billId;
@override final  String photoPath;
@override@JsonKey() final  int photoOrder;
@override final  DateTime createdAt;

/// Create a copy of MeterPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeterPhotoCopyWith<_MeterPhoto> get copyWith => __$MeterPhotoCopyWithImpl<_MeterPhoto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeterPhotoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeterPhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.billId, billId) || other.billId == billId)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath)&&(identical(other.photoOrder, photoOrder) || other.photoOrder == photoOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,billId,photoPath,photoOrder,createdAt);
}

@override
String toString() {
    return 'MeterPhoto(id: $id, billId: $billId, photoPath: $photoPath, photoOrder: $photoOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MeterPhotoCopyWith<$Res> implements $MeterPhotoCopyWith<$Res> {
  factory _$MeterPhotoCopyWith(_MeterPhoto value, $Res Function(_MeterPhoto) _then) = __$MeterPhotoCopyWithImpl;
@override @useResult
$Res call({
 int id, int billId, String photoPath, int photoOrder, DateTime createdAt
});




}
/// @nodoc
class __$MeterPhotoCopyWithImpl<$Res>
    implements _$MeterPhotoCopyWith<$Res> {
  __$MeterPhotoCopyWithImpl(this._self, this._then);

  final _MeterPhoto _self;
  final $Res Function(_MeterPhoto) _then;

/// Create a copy of MeterPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? billId = null,Object? photoPath = null,Object? photoOrder = null,Object? createdAt = null,}) {
  return _then(_MeterPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,billId: null == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as int,photoPath: null == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String,photoOrder: null == photoOrder ? _self.photoOrder : photoOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
