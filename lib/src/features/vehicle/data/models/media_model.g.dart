// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) => MediaModel(
      path: json['path'] as String,
      size: (json['size'] as num).toInt(),
      originalFileName: json['originalFileName'] as String,
      storedFileName: json['storedFileName'] as String,
      extension: json['extension'] as String,
      tenantId: json['tenantId'] as String?,
      isDeleted: json['isDeleted'] as bool,
      deleterUserId: json['deleterUserId'] as String?,
      deletionTime: json['deletionTime'] == null
          ? null
          : DateTime.parse(json['deletionTime'] as String),
      lastModificationTime: json['lastModificationTime'] == null
          ? null
          : DateTime.parse(json['lastModificationTime'] as String),
      lastModifierUserId: json['lastModifierUserId'] as String?,
      creationTime: DateTime.parse(json['creationTime'] as String),
      creatorUserId: json['creatorUserId'] as String?,
      id: json['id'] as String,
    );

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      'path': instance.path,
      'size': instance.size,
      'originalFileName': instance.originalFileName,
      'storedFileName': instance.storedFileName,
      'extension': instance.extension,
      'tenantId': instance.tenantId,
      'isDeleted': instance.isDeleted,
      'deleterUserId': instance.deleterUserId,
      'deletionTime': instance.deletionTime?.toIso8601String(),
      'lastModificationTime': instance.lastModificationTime?.toIso8601String(),
      'lastModifierUserId': instance.lastModifierUserId,
      'creationTime': instance.creationTime.toIso8601String(),
      'creatorUserId': instance.creatorUserId,
      'id': instance.id,
    };
