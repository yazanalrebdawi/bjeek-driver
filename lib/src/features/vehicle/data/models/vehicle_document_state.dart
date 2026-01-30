import 'package:json_annotation/json_annotation.dart';

part 'vehicle_document_state.g.dart';

@JsonSerializable()
class VehicleDocumentState {
  @JsonKey(name: 'vehicleId')
  final String vehicleId;

  @JsonKey(name: 'driverId')
  final String driverId;

  @JsonKey(name: 'driverStatus')
  final String driverStatus;

  @JsonKey(name: 'documentId')
  final String? documentId;

  @JsonKey(name: 'documentUrl')
  final String? documentUrl;

  @JsonKey(name: 'vehicleStatus')
  final String? vehicleStatus;

  @JsonKey(name: 'documentType')
  final int documentType;


  VehicleDocumentState({
    required this.vehicleId,
    required this.driverId,
    required this.driverStatus,
    required this.documentType,
    this.vehicleStatus,
    this.documentId,
    this.documentUrl,
  });

  factory VehicleDocumentState.fromJson(Map<String, dynamic> json) =>
      _$VehicleDocumentStateFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDocumentStateToJson(this);
}
