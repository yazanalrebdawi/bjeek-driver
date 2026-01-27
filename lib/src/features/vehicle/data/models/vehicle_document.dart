import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vehicle_document.g.dart';

@JsonSerializable() @HiveType(typeId: 1)
class VehicleDocument {
  @HiveField(0)
  final String documentUrl;
  @HiveField(1)
  final int documentType;
  @HiveField(2)
  final String ? vehicleId;

  VehicleDocument({
    required this.documentUrl,
    required this.documentType,
    this.vehicleId,
  });

  factory VehicleDocument.fromJson(Map<String, dynamic> json) =>
      _$VehicleDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDocumentToJson(this);
}