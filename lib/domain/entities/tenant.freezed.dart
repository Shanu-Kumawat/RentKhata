// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tenant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Tenant {

 int get id; String get name; String? get phone; String? get aadharNumber; String? get photoPath; bool get isPoliceVerified; String? get policeVerificationDocPath; DateTime get createdAt; String? get fatherName; int? get age; String? get gender; String? get secondaryPhone; String? get permanentAddressLine; String? get permanentCity; String? get permanentState; String? get permanentPincode; String? get companyName; String? get officeAddress; String? get aadhaarFrontPhotoPath; String? get aadhaarBackPhotoPath; String? get introducerName; String? get introducerAddress; String? get introducerPhone; int? get currentRoomId; String? get currentRoomNumber; String? get currentPropertyName; bool get isCurrentlyOccupying; bool get isArchived;
/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantCopyWith<Tenant> get copyWith => _$TenantCopyWithImpl<Tenant>(this as Tenant, _$identity);

  /// Serializes this Tenant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Tenant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tenant&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.aadharNumber, _this.aadharNumber) || other.aadharNumber == _this.aadharNumber)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath)&&(identical(other.isPoliceVerified, _this.isPoliceVerified) || other.isPoliceVerified == _this.isPoliceVerified)&&(identical(other.policeVerificationDocPath, _this.policeVerificationDocPath) || other.policeVerificationDocPath == _this.policeVerificationDocPath)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.fatherName, _this.fatherName) || other.fatherName == _this.fatherName)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.secondaryPhone, _this.secondaryPhone) || other.secondaryPhone == _this.secondaryPhone)&&(identical(other.permanentAddressLine, _this.permanentAddressLine) || other.permanentAddressLine == _this.permanentAddressLine)&&(identical(other.permanentCity, _this.permanentCity) || other.permanentCity == _this.permanentCity)&&(identical(other.permanentState, _this.permanentState) || other.permanentState == _this.permanentState)&&(identical(other.permanentPincode, _this.permanentPincode) || other.permanentPincode == _this.permanentPincode)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.officeAddress, _this.officeAddress) || other.officeAddress == _this.officeAddress)&&(identical(other.aadhaarFrontPhotoPath, _this.aadhaarFrontPhotoPath) || other.aadhaarFrontPhotoPath == _this.aadhaarFrontPhotoPath)&&(identical(other.aadhaarBackPhotoPath, _this.aadhaarBackPhotoPath) || other.aadhaarBackPhotoPath == _this.aadhaarBackPhotoPath)&&(identical(other.introducerName, _this.introducerName) || other.introducerName == _this.introducerName)&&(identical(other.introducerAddress, _this.introducerAddress) || other.introducerAddress == _this.introducerAddress)&&(identical(other.introducerPhone, _this.introducerPhone) || other.introducerPhone == _this.introducerPhone)&&(identical(other.currentRoomId, _this.currentRoomId) || other.currentRoomId == _this.currentRoomId)&&(identical(other.currentRoomNumber, _this.currentRoomNumber) || other.currentRoomNumber == _this.currentRoomNumber)&&(identical(other.currentPropertyName, _this.currentPropertyName) || other.currentPropertyName == _this.currentPropertyName)&&(identical(other.isCurrentlyOccupying, _this.isCurrentlyOccupying) || other.isCurrentlyOccupying == _this.isCurrentlyOccupying)&&(identical(other.isArchived, _this.isArchived) || other.isArchived == _this.isArchived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Tenant;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.phone,_this.aadharNumber,_this.photoPath,_this.isPoliceVerified,_this.policeVerificationDocPath,_this.createdAt,_this.fatherName,_this.age,_this.gender,_this.secondaryPhone,_this.permanentAddressLine,_this.permanentCity,_this.permanentState,_this.permanentPincode,_this.companyName,_this.officeAddress,_this.aadhaarFrontPhotoPath,_this.aadhaarBackPhotoPath,_this.introducerName,_this.introducerAddress,_this.introducerPhone,_this.currentRoomId,_this.currentRoomNumber,_this.currentPropertyName,_this.isCurrentlyOccupying,_this.isArchived]);
}

@override
String toString() {
  final _this = this as Tenant;
  return 'Tenant(id: ${_this.id}, name: ${_this.name}, phone: ${_this.phone}, aadharNumber: ${_this.aadharNumber}, photoPath: ${_this.photoPath}, isPoliceVerified: ${_this.isPoliceVerified}, policeVerificationDocPath: ${_this.policeVerificationDocPath}, createdAt: ${_this.createdAt}, fatherName: ${_this.fatherName}, age: ${_this.age}, gender: ${_this.gender}, secondaryPhone: ${_this.secondaryPhone}, permanentAddressLine: ${_this.permanentAddressLine}, permanentCity: ${_this.permanentCity}, permanentState: ${_this.permanentState}, permanentPincode: ${_this.permanentPincode}, companyName: ${_this.companyName}, officeAddress: ${_this.officeAddress}, aadhaarFrontPhotoPath: ${_this.aadhaarFrontPhotoPath}, aadhaarBackPhotoPath: ${_this.aadhaarBackPhotoPath}, introducerName: ${_this.introducerName}, introducerAddress: ${_this.introducerAddress}, introducerPhone: ${_this.introducerPhone}, currentRoomId: ${_this.currentRoomId}, currentRoomNumber: ${_this.currentRoomNumber}, currentPropertyName: ${_this.currentPropertyName}, isCurrentlyOccupying: ${_this.isCurrentlyOccupying}, isArchived: ${_this.isArchived})';
}


}

/// @nodoc
abstract mixin class $TenantCopyWith<$Res>  {
  factory $TenantCopyWith(Tenant value, $Res Function(Tenant) _then) = _$TenantCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? phone, String? aadharNumber, String? photoPath, bool isPoliceVerified, String? policeVerificationDocPath, DateTime createdAt, String? fatherName, int? age, String? gender, String? secondaryPhone, String? permanentAddressLine, String? permanentCity, String? permanentState, String? permanentPincode, String? companyName, String? officeAddress, String? aadhaarFrontPhotoPath, String? aadhaarBackPhotoPath, String? introducerName, String? introducerAddress, String? introducerPhone, int? currentRoomId, String? currentRoomNumber, String? currentPropertyName, bool isCurrentlyOccupying, bool isArchived
});




}
/// @nodoc
class _$TenantCopyWithImpl<$Res>
    implements $TenantCopyWith<$Res> {
  _$TenantCopyWithImpl(this._self, this._then);

  final Tenant _self;
  final $Res Function(Tenant) _then;

/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? aadharNumber = freezed,Object? photoPath = freezed,Object? isPoliceVerified = null,Object? policeVerificationDocPath = freezed,Object? createdAt = null,Object? fatherName = freezed,Object? age = freezed,Object? gender = freezed,Object? secondaryPhone = freezed,Object? permanentAddressLine = freezed,Object? permanentCity = freezed,Object? permanentState = freezed,Object? permanentPincode = freezed,Object? companyName = freezed,Object? officeAddress = freezed,Object? aadhaarFrontPhotoPath = freezed,Object? aadhaarBackPhotoPath = freezed,Object? introducerName = freezed,Object? introducerAddress = freezed,Object? introducerPhone = freezed,Object? currentRoomId = freezed,Object? currentRoomNumber = freezed,Object? currentPropertyName = freezed,Object? isCurrentlyOccupying = null,Object? isArchived = null,}) {
  return _then(Tenant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,aadharNumber: freezed == aadharNumber ? _self.aadharNumber : aadharNumber // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,isPoliceVerified: null == isPoliceVerified ? _self.isPoliceVerified : isPoliceVerified // ignore: cast_nullable_to_non_nullable
as bool,policeVerificationDocPath: freezed == policeVerificationDocPath ? _self.policeVerificationDocPath : policeVerificationDocPath // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,secondaryPhone: freezed == secondaryPhone ? _self.secondaryPhone : secondaryPhone // ignore: cast_nullable_to_non_nullable
as String?,permanentAddressLine: freezed == permanentAddressLine ? _self.permanentAddressLine : permanentAddressLine // ignore: cast_nullable_to_non_nullable
as String?,permanentCity: freezed == permanentCity ? _self.permanentCity : permanentCity // ignore: cast_nullable_to_non_nullable
as String?,permanentState: freezed == permanentState ? _self.permanentState : permanentState // ignore: cast_nullable_to_non_nullable
as String?,permanentPincode: freezed == permanentPincode ? _self.permanentPincode : permanentPincode // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,officeAddress: freezed == officeAddress ? _self.officeAddress : officeAddress // ignore: cast_nullable_to_non_nullable
as String?,aadhaarFrontPhotoPath: freezed == aadhaarFrontPhotoPath ? _self.aadhaarFrontPhotoPath : aadhaarFrontPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,aadhaarBackPhotoPath: freezed == aadhaarBackPhotoPath ? _self.aadhaarBackPhotoPath : aadhaarBackPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,introducerName: freezed == introducerName ? _self.introducerName : introducerName // ignore: cast_nullable_to_non_nullable
as String?,introducerAddress: freezed == introducerAddress ? _self.introducerAddress : introducerAddress // ignore: cast_nullable_to_non_nullable
as String?,introducerPhone: freezed == introducerPhone ? _self.introducerPhone : introducerPhone // ignore: cast_nullable_to_non_nullable
as String?,currentRoomId: freezed == currentRoomId ? _self.currentRoomId : currentRoomId // ignore: cast_nullable_to_non_nullable
as int?,currentRoomNumber: freezed == currentRoomNumber ? _self.currentRoomNumber : currentRoomNumber // ignore: cast_nullable_to_non_nullable
as String?,currentPropertyName: freezed == currentPropertyName ? _self.currentPropertyName : currentPropertyName // ignore: cast_nullable_to_non_nullable
as String?,isCurrentlyOccupying: null == isCurrentlyOccupying ? _self.isCurrentlyOccupying : isCurrentlyOccupying // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Tenant].
extension TenantPatterns on Tenant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tenant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tenant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tenant value)  $default,){
final _that = this;
switch (_that) {
case _Tenant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tenant value)?  $default,){
final _that = this;
switch (_that) {
case _Tenant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? phone,  String? aadharNumber,  String? photoPath,  bool isPoliceVerified,  String? policeVerificationDocPath,  DateTime createdAt,  String? fatherName,  int? age,  String? gender,  String? secondaryPhone,  String? permanentAddressLine,  String? permanentCity,  String? permanentState,  String? permanentPincode,  String? companyName,  String? officeAddress,  String? aadhaarFrontPhotoPath,  String? aadhaarBackPhotoPath,  String? introducerName,  String? introducerAddress,  String? introducerPhone,  int? currentRoomId,  String? currentRoomNumber,  String? currentPropertyName,  bool isCurrentlyOccupying,  bool isArchived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tenant() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.aadharNumber,_that.photoPath,_that.isPoliceVerified,_that.policeVerificationDocPath,_that.createdAt,_that.fatherName,_that.age,_that.gender,_that.secondaryPhone,_that.permanentAddressLine,_that.permanentCity,_that.permanentState,_that.permanentPincode,_that.companyName,_that.officeAddress,_that.aadhaarFrontPhotoPath,_that.aadhaarBackPhotoPath,_that.introducerName,_that.introducerAddress,_that.introducerPhone,_that.currentRoomId,_that.currentRoomNumber,_that.currentPropertyName,_that.isCurrentlyOccupying,_that.isArchived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? phone,  String? aadharNumber,  String? photoPath,  bool isPoliceVerified,  String? policeVerificationDocPath,  DateTime createdAt,  String? fatherName,  int? age,  String? gender,  String? secondaryPhone,  String? permanentAddressLine,  String? permanentCity,  String? permanentState,  String? permanentPincode,  String? companyName,  String? officeAddress,  String? aadhaarFrontPhotoPath,  String? aadhaarBackPhotoPath,  String? introducerName,  String? introducerAddress,  String? introducerPhone,  int? currentRoomId,  String? currentRoomNumber,  String? currentPropertyName,  bool isCurrentlyOccupying,  bool isArchived)  $default,) {final _that = this;
switch (_that) {
case _Tenant():
return $default(_that.id,_that.name,_that.phone,_that.aadharNumber,_that.photoPath,_that.isPoliceVerified,_that.policeVerificationDocPath,_that.createdAt,_that.fatherName,_that.age,_that.gender,_that.secondaryPhone,_that.permanentAddressLine,_that.permanentCity,_that.permanentState,_that.permanentPincode,_that.companyName,_that.officeAddress,_that.aadhaarFrontPhotoPath,_that.aadhaarBackPhotoPath,_that.introducerName,_that.introducerAddress,_that.introducerPhone,_that.currentRoomId,_that.currentRoomNumber,_that.currentPropertyName,_that.isCurrentlyOccupying,_that.isArchived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? phone,  String? aadharNumber,  String? photoPath,  bool isPoliceVerified,  String? policeVerificationDocPath,  DateTime createdAt,  String? fatherName,  int? age,  String? gender,  String? secondaryPhone,  String? permanentAddressLine,  String? permanentCity,  String? permanentState,  String? permanentPincode,  String? companyName,  String? officeAddress,  String? aadhaarFrontPhotoPath,  String? aadhaarBackPhotoPath,  String? introducerName,  String? introducerAddress,  String? introducerPhone,  int? currentRoomId,  String? currentRoomNumber,  String? currentPropertyName,  bool isCurrentlyOccupying,  bool isArchived)?  $default,) {final _that = this;
switch (_that) {
case _Tenant() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.aadharNumber,_that.photoPath,_that.isPoliceVerified,_that.policeVerificationDocPath,_that.createdAt,_that.fatherName,_that.age,_that.gender,_that.secondaryPhone,_that.permanentAddressLine,_that.permanentCity,_that.permanentState,_that.permanentPincode,_that.companyName,_that.officeAddress,_that.aadhaarFrontPhotoPath,_that.aadhaarBackPhotoPath,_that.introducerName,_that.introducerAddress,_that.introducerPhone,_that.currentRoomId,_that.currentRoomNumber,_that.currentPropertyName,_that.isCurrentlyOccupying,_that.isArchived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tenant implements Tenant {
  const _Tenant({required this.id, required this.name, this.phone, this.aadharNumber, this.photoPath, this.isPoliceVerified = false, this.policeVerificationDocPath, required this.createdAt, this.fatherName, this.age, this.gender, this.secondaryPhone, this.permanentAddressLine, this.permanentCity, this.permanentState, this.permanentPincode, this.companyName, this.officeAddress, this.aadhaarFrontPhotoPath, this.aadhaarBackPhotoPath, this.introducerName, this.introducerAddress, this.introducerPhone, this.currentRoomId, this.currentRoomNumber, this.currentPropertyName, this.isCurrentlyOccupying = false, this.isArchived = false});
  factory _Tenant.fromJson(Map<String, dynamic> json) => _$TenantFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? phone;
@override final  String? aadharNumber;
@override final  String? photoPath;
@override@JsonKey() final  bool isPoliceVerified;
@override final  String? policeVerificationDocPath;
@override final  DateTime createdAt;
@override final  String? fatherName;
@override final  int? age;
@override final  String? gender;
@override final  String? secondaryPhone;
@override final  String? permanentAddressLine;
@override final  String? permanentCity;
@override final  String? permanentState;
@override final  String? permanentPincode;
@override final  String? companyName;
@override final  String? officeAddress;
@override final  String? aadhaarFrontPhotoPath;
@override final  String? aadhaarBackPhotoPath;
@override final  String? introducerName;
@override final  String? introducerAddress;
@override final  String? introducerPhone;
@override final  int? currentRoomId;
@override final  String? currentRoomNumber;
@override final  String? currentPropertyName;
@override@JsonKey() final  bool isCurrentlyOccupying;
@override@JsonKey() final  bool isArchived;

/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantCopyWith<_Tenant> get copyWith => __$TenantCopyWithImpl<_Tenant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tenant&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.aadharNumber, aadharNumber) || other.aadharNumber == aadharNumber)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath)&&(identical(other.isPoliceVerified, isPoliceVerified) || other.isPoliceVerified == isPoliceVerified)&&(identical(other.policeVerificationDocPath, policeVerificationDocPath) || other.policeVerificationDocPath == policeVerificationDocPath)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.secondaryPhone, secondaryPhone) || other.secondaryPhone == secondaryPhone)&&(identical(other.permanentAddressLine, permanentAddressLine) || other.permanentAddressLine == permanentAddressLine)&&(identical(other.permanentCity, permanentCity) || other.permanentCity == permanentCity)&&(identical(other.permanentState, permanentState) || other.permanentState == permanentState)&&(identical(other.permanentPincode, permanentPincode) || other.permanentPincode == permanentPincode)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.officeAddress, officeAddress) || other.officeAddress == officeAddress)&&(identical(other.aadhaarFrontPhotoPath, aadhaarFrontPhotoPath) || other.aadhaarFrontPhotoPath == aadhaarFrontPhotoPath)&&(identical(other.aadhaarBackPhotoPath, aadhaarBackPhotoPath) || other.aadhaarBackPhotoPath == aadhaarBackPhotoPath)&&(identical(other.introducerName, introducerName) || other.introducerName == introducerName)&&(identical(other.introducerAddress, introducerAddress) || other.introducerAddress == introducerAddress)&&(identical(other.introducerPhone, introducerPhone) || other.introducerPhone == introducerPhone)&&(identical(other.currentRoomId, currentRoomId) || other.currentRoomId == currentRoomId)&&(identical(other.currentRoomNumber, currentRoomNumber) || other.currentRoomNumber == currentRoomNumber)&&(identical(other.currentPropertyName, currentPropertyName) || other.currentPropertyName == currentPropertyName)&&(identical(other.isCurrentlyOccupying, isCurrentlyOccupying) || other.isCurrentlyOccupying == isCurrentlyOccupying)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,phone,aadharNumber,photoPath,isPoliceVerified,policeVerificationDocPath,createdAt,fatherName,age,gender,secondaryPhone,permanentAddressLine,permanentCity,permanentState,permanentPincode,companyName,officeAddress,aadhaarFrontPhotoPath,aadhaarBackPhotoPath,introducerName,introducerAddress,introducerPhone,currentRoomId,currentRoomNumber,currentPropertyName,isCurrentlyOccupying,isArchived]);
}

@override
String toString() {
    return 'Tenant(id: $id, name: $name, phone: $phone, aadharNumber: $aadharNumber, photoPath: $photoPath, isPoliceVerified: $isPoliceVerified, policeVerificationDocPath: $policeVerificationDocPath, createdAt: $createdAt, fatherName: $fatherName, age: $age, gender: $gender, secondaryPhone: $secondaryPhone, permanentAddressLine: $permanentAddressLine, permanentCity: $permanentCity, permanentState: $permanentState, permanentPincode: $permanentPincode, companyName: $companyName, officeAddress: $officeAddress, aadhaarFrontPhotoPath: $aadhaarFrontPhotoPath, aadhaarBackPhotoPath: $aadhaarBackPhotoPath, introducerName: $introducerName, introducerAddress: $introducerAddress, introducerPhone: $introducerPhone, currentRoomId: $currentRoomId, currentRoomNumber: $currentRoomNumber, currentPropertyName: $currentPropertyName, isCurrentlyOccupying: $isCurrentlyOccupying, isArchived: $isArchived)';
}


}

/// @nodoc
abstract mixin class _$TenantCopyWith<$Res> implements $TenantCopyWith<$Res> {
  factory _$TenantCopyWith(_Tenant value, $Res Function(_Tenant) _then) = __$TenantCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? phone, String? aadharNumber, String? photoPath, bool isPoliceVerified, String? policeVerificationDocPath, DateTime createdAt, String? fatherName, int? age, String? gender, String? secondaryPhone, String? permanentAddressLine, String? permanentCity, String? permanentState, String? permanentPincode, String? companyName, String? officeAddress, String? aadhaarFrontPhotoPath, String? aadhaarBackPhotoPath, String? introducerName, String? introducerAddress, String? introducerPhone, int? currentRoomId, String? currentRoomNumber, String? currentPropertyName, bool isCurrentlyOccupying, bool isArchived
});




}
/// @nodoc
class __$TenantCopyWithImpl<$Res>
    implements _$TenantCopyWith<$Res> {
  __$TenantCopyWithImpl(this._self, this._then);

  final _Tenant _self;
  final $Res Function(_Tenant) _then;

/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? aadharNumber = freezed,Object? photoPath = freezed,Object? isPoliceVerified = null,Object? policeVerificationDocPath = freezed,Object? createdAt = null,Object? fatherName = freezed,Object? age = freezed,Object? gender = freezed,Object? secondaryPhone = freezed,Object? permanentAddressLine = freezed,Object? permanentCity = freezed,Object? permanentState = freezed,Object? permanentPincode = freezed,Object? companyName = freezed,Object? officeAddress = freezed,Object? aadhaarFrontPhotoPath = freezed,Object? aadhaarBackPhotoPath = freezed,Object? introducerName = freezed,Object? introducerAddress = freezed,Object? introducerPhone = freezed,Object? currentRoomId = freezed,Object? currentRoomNumber = freezed,Object? currentPropertyName = freezed,Object? isCurrentlyOccupying = null,Object? isArchived = null,}) {
  return _then(_Tenant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,aadharNumber: freezed == aadharNumber ? _self.aadharNumber : aadharNumber // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,isPoliceVerified: null == isPoliceVerified ? _self.isPoliceVerified : isPoliceVerified // ignore: cast_nullable_to_non_nullable
as bool,policeVerificationDocPath: freezed == policeVerificationDocPath ? _self.policeVerificationDocPath : policeVerificationDocPath // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,secondaryPhone: freezed == secondaryPhone ? _self.secondaryPhone : secondaryPhone // ignore: cast_nullable_to_non_nullable
as String?,permanentAddressLine: freezed == permanentAddressLine ? _self.permanentAddressLine : permanentAddressLine // ignore: cast_nullable_to_non_nullable
as String?,permanentCity: freezed == permanentCity ? _self.permanentCity : permanentCity // ignore: cast_nullable_to_non_nullable
as String?,permanentState: freezed == permanentState ? _self.permanentState : permanentState // ignore: cast_nullable_to_non_nullable
as String?,permanentPincode: freezed == permanentPincode ? _self.permanentPincode : permanentPincode // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,officeAddress: freezed == officeAddress ? _self.officeAddress : officeAddress // ignore: cast_nullable_to_non_nullable
as String?,aadhaarFrontPhotoPath: freezed == aadhaarFrontPhotoPath ? _self.aadhaarFrontPhotoPath : aadhaarFrontPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,aadhaarBackPhotoPath: freezed == aadhaarBackPhotoPath ? _self.aadhaarBackPhotoPath : aadhaarBackPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,introducerName: freezed == introducerName ? _self.introducerName : introducerName // ignore: cast_nullable_to_non_nullable
as String?,introducerAddress: freezed == introducerAddress ? _self.introducerAddress : introducerAddress // ignore: cast_nullable_to_non_nullable
as String?,introducerPhone: freezed == introducerPhone ? _self.introducerPhone : introducerPhone // ignore: cast_nullable_to_non_nullable
as String?,currentRoomId: freezed == currentRoomId ? _self.currentRoomId : currentRoomId // ignore: cast_nullable_to_non_nullable
as int?,currentRoomNumber: freezed == currentRoomNumber ? _self.currentRoomNumber : currentRoomNumber // ignore: cast_nullable_to_non_nullable
as String?,currentPropertyName: freezed == currentPropertyName ? _self.currentPropertyName : currentPropertyName // ignore: cast_nullable_to_non_nullable
as String?,isCurrentlyOccupying: null == isCurrentlyOccupying ? _self.isCurrentlyOccupying : isCurrentlyOccupying // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CustomField {

 int get id; int get tenantId; String get fieldName; String get fieldValue;
/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFieldCopyWith<CustomField> get copyWith => _$CustomFieldCopyWithImpl<CustomField>(this as CustomField, _$identity);

  /// Serializes this CustomField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomField&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.fieldName, _this.fieldName) || other.fieldName == _this.fieldName)&&(identical(other.fieldValue, _this.fieldValue) || other.fieldValue == _this.fieldValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomField;
  return Object.hash(runtimeType,_this.id,_this.tenantId,_this.fieldName,_this.fieldValue);
}

@override
String toString() {
  final _this = this as CustomField;
  return 'CustomField(id: ${_this.id}, tenantId: ${_this.tenantId}, fieldName: ${_this.fieldName}, fieldValue: ${_this.fieldValue})';
}


}

/// @nodoc
abstract mixin class $CustomFieldCopyWith<$Res>  {
  factory $CustomFieldCopyWith(CustomField value, $Res Function(CustomField) _then) = _$CustomFieldCopyWithImpl;
@useResult
$Res call({
 int id, int tenantId, String fieldName, String fieldValue
});




}
/// @nodoc
class _$CustomFieldCopyWithImpl<$Res>
    implements $CustomFieldCopyWith<$Res> {
  _$CustomFieldCopyWithImpl(this._self, this._then);

  final CustomField _self;
  final $Res Function(CustomField) _then;

/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? fieldName = null,Object? fieldValue = null,}) {
  return _then(CustomField(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as int,fieldName: null == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String,fieldValue: null == fieldValue ? _self.fieldValue : fieldValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomField].
extension CustomFieldPatterns on CustomField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomField value)  $default,){
final _that = this;
switch (_that) {
case _CustomField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomField value)?  $default,){
final _that = this;
switch (_that) {
case _CustomField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int tenantId,  String fieldName,  String fieldValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomField() when $default != null:
return $default(_that.id,_that.tenantId,_that.fieldName,_that.fieldValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int tenantId,  String fieldName,  String fieldValue)  $default,) {final _that = this;
switch (_that) {
case _CustomField():
return $default(_that.id,_that.tenantId,_that.fieldName,_that.fieldValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int tenantId,  String fieldName,  String fieldValue)?  $default,) {final _that = this;
switch (_that) {
case _CustomField() when $default != null:
return $default(_that.id,_that.tenantId,_that.fieldName,_that.fieldValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomField implements CustomField {
  const _CustomField({required this.id, required this.tenantId, required this.fieldName, required this.fieldValue});
  factory _CustomField.fromJson(Map<String, dynamic> json) => _$CustomFieldFromJson(json);

@override final  int id;
@override final  int tenantId;
@override final  String fieldName;
@override final  String fieldValue;

/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFieldCopyWith<_CustomField> get copyWith => __$CustomFieldCopyWithImpl<_CustomField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomFieldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomField&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.fieldName, fieldName) || other.fieldName == fieldName)&&(identical(other.fieldValue, fieldValue) || other.fieldValue == fieldValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tenantId,fieldName,fieldValue);
}

@override
String toString() {
    return 'CustomField(id: $id, tenantId: $tenantId, fieldName: $fieldName, fieldValue: $fieldValue)';
}


}

/// @nodoc
abstract mixin class _$CustomFieldCopyWith<$Res> implements $CustomFieldCopyWith<$Res> {
  factory _$CustomFieldCopyWith(_CustomField value, $Res Function(_CustomField) _then) = __$CustomFieldCopyWithImpl;
@override @useResult
$Res call({
 int id, int tenantId, String fieldName, String fieldValue
});




}
/// @nodoc
class __$CustomFieldCopyWithImpl<$Res>
    implements _$CustomFieldCopyWith<$Res> {
  __$CustomFieldCopyWithImpl(this._self, this._then);

  final _CustomField _self;
  final $Res Function(_CustomField) _then;

/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? fieldName = null,Object? fieldValue = null,}) {
  return _then(_CustomField(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as int,fieldName: null == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String,fieldValue: null == fieldValue ? _self.fieldValue : fieldValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
