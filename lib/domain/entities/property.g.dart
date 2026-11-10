// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Property _$PropertyFromJson(Map<String, dynamic> json) => _Property(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  address: json['address'] as String?,
  photoPath: json['photoPath'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  roomCount: (json['roomCount'] as num?)?.toInt() ?? 0,
  occupiedRoomCount: (json['occupiedRoomCount'] as num?)?.toInt() ?? 0,
  isArchived: json['isArchived'] as bool? ?? false,
);

Map<String, dynamic> _$PropertyToJson(_Property instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'address': instance.address,
  'photoPath': instance.photoPath,
  'createdAt': instance.createdAt.toIso8601String(),
  'roomCount': instance.roomCount,
  'occupiedRoomCount': instance.occupiedRoomCount,
  'isArchived': instance.isArchived,
};
