// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Tenant _$TenantFromJson(Map<String, dynamic> json) => _Tenant(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  phone: json['phone'] as String?,
  aadharNumber: json['aadharNumber'] as String?,
  photoPath: json['photoPath'] as String?,
  isPoliceVerified: json['isPoliceVerified'] as bool? ?? false,
  policeVerificationDocPath: json['policeVerificationDocPath'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  fatherName: json['fatherName'] as String?,
  age: (json['age'] as num?)?.toInt(),
  gender: json['gender'] as String?,
  secondaryPhone: json['secondaryPhone'] as String?,
  permanentAddressLine: json['permanentAddressLine'] as String?,
  permanentCity: json['permanentCity'] as String?,
  permanentState: json['permanentState'] as String?,
  permanentPincode: json['permanentPincode'] as String?,
  companyName: json['companyName'] as String?,
  officeAddress: json['officeAddress'] as String?,
  aadhaarFrontPhotoPath: json['aadhaarFrontPhotoPath'] as String?,
  aadhaarBackPhotoPath: json['aadhaarBackPhotoPath'] as String?,
  introducerName: json['introducerName'] as String?,
  introducerAddress: json['introducerAddress'] as String?,
  introducerPhone: json['introducerPhone'] as String?,
  currentRoomId: (json['currentRoomId'] as num?)?.toInt(),
  currentRoomNumber: json['currentRoomNumber'] as String?,
  currentPropertyName: json['currentPropertyName'] as String?,
  isCurrentlyOccupying: json['isCurrentlyOccupying'] as bool? ?? false,
  isArchived: json['isArchived'] as bool? ?? false,
);

Map<String, dynamic> _$TenantToJson(_Tenant instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'aadharNumber': instance.aadharNumber,
  'photoPath': instance.photoPath,
  'isPoliceVerified': instance.isPoliceVerified,
  'policeVerificationDocPath': instance.policeVerificationDocPath,
  'createdAt': instance.createdAt.toIso8601String(),
  'fatherName': instance.fatherName,
  'age': instance.age,
  'gender': instance.gender,
  'secondaryPhone': instance.secondaryPhone,
  'permanentAddressLine': instance.permanentAddressLine,
  'permanentCity': instance.permanentCity,
  'permanentState': instance.permanentState,
  'permanentPincode': instance.permanentPincode,
  'companyName': instance.companyName,
  'officeAddress': instance.officeAddress,
  'aadhaarFrontPhotoPath': instance.aadhaarFrontPhotoPath,
  'aadhaarBackPhotoPath': instance.aadhaarBackPhotoPath,
  'introducerName': instance.introducerName,
  'introducerAddress': instance.introducerAddress,
  'introducerPhone': instance.introducerPhone,
  'currentRoomId': instance.currentRoomId,
  'currentRoomNumber': instance.currentRoomNumber,
  'currentPropertyName': instance.currentPropertyName,
  'isCurrentlyOccupying': instance.isCurrentlyOccupying,
  'isArchived': instance.isArchived,
};

_CustomField _$CustomFieldFromJson(Map<String, dynamic> json) => _CustomField(
  id: (json['id'] as num).toInt(),
  tenantId: (json['tenantId'] as num).toInt(),
  fieldName: json['fieldName'] as String,
  fieldValue: json['fieldValue'] as String,
);

Map<String, dynamic> _$CustomFieldToJson(_CustomField instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenantId': instance.tenantId,
      'fieldName': instance.fieldName,
      'fieldValue': instance.fieldValue,
    };
