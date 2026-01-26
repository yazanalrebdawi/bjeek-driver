import 'package:json_annotation/json_annotation.dart';

part 'vehicle_document.g.dart';

@JsonSerializable()
class VehicleDocument {
  final String documentUrl;
  final int documentType;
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