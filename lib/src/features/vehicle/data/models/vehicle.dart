import 'package:json_annotation/json_annotation.dart';

part 'vehicle.g.dart';

@JsonSerializable(explicitToJson: true)
class Vehicle {
  final String vehicleModelId;
  final String vehicleTypeId;
  final int year;
  final String color;
  final String vehicleNumber;
  final String vinNumber;
  @JsonKey(name: 'istimaraNumber')
  final String isTimaraNumber;
  final String driverId;
  final String userId;
  final List<VehicleDocument> documents;

  Vehicle({
    required this.vehicleModelId,
    required this.vehicleTypeId,
    required this.year,
    required this.color,
    required this.vehicleNumber,
    required this.vinNumber,
    required this.isTimaraNumber,
    required this.driverId,
    required this.userId,
    required this.documents,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) =>
      _$VehicleFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleToJson(this);
}

@JsonSerializable()
class VehicleDocument {
  final String documentUrl;
  final int documentType;
  final String vehicleId;

  VehicleDocument({
    required this.documentUrl,
    required this.documentType,
    required this.vehicleId,
  });

  factory VehicleDocument.fromJson(Map<String, dynamic> json) =>
      _$VehicleDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDocumentToJson(this);
}
