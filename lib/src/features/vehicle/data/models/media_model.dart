import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';

part 'media_model.g.dart';

@JsonSerializable()
class MediaModel extends Model{
  final String path;
  final int size;
  final String originalFileName;
  final String storedFileName;
  final String extension;
  final String? tenantId;
  final bool isDeleted;
  final String? deleterUserId;
  final DateTime? deletionTime;
  final DateTime? lastModificationTime;
  final String? lastModifierUserId;
  final DateTime creationTime;
  final String? creatorUserId;
  final String id;

  MediaModel({
    required this.path,
    required this.size,
    required this.originalFileName,
    required this.storedFileName,
    required this.extension,
    this.tenantId,
    required this.isDeleted,
    this.deleterUserId,
    this.deletionTime,
    this.lastModificationTime,
    this.lastModifierUserId,
    required this.creationTime,
    this.creatorUserId,
    required this.id,
  });

  factory MediaModel.fromJson(Map<String, dynamic> json) =>
      _$MediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) =>fromJson(json);
}
