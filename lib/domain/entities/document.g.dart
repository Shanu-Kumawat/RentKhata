// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Document _$DocumentFromJson(Map<String, dynamic> json) => _Document(
  id: (json['id'] as num).toInt(),
  tenantId: (json['tenantId'] as num).toInt(),
  title: json['title'] as String,
  filePath: json['filePath'] as String,
  fileType: json['fileType'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$DocumentToJson(_Document instance) => <String, dynamic>{
  'id': instance.id,
  'tenantId': instance.tenantId,
  'title': instance.title,
  'filePath': instance.filePath,
  'fileType': instance.fileType,
  'createdAt': instance.createdAt.toIso8601String(),
};
