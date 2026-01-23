import 'package:json_annotation/json_annotation.dart';

part 'vehicle_document_state.g.dart';
@JsonSerializable()
class VehicleDocumentState {
  @JsonKey(name: 'vehicleId')
  final int vehicleId;

  @JsonKey(name: 'driverId')
  final int driverId;

  @JsonKey(name: 'driverStatus')
  final String driverStatus;

  @JsonKey(name: 'documentId')
  final int documentId;

  @JsonKey(name: 'documentUrl')
  final String documentUrl;

  VehicleDocumentState({
    required this.vehicleId,
    required this.driverId,
    required this.driverStatus,
    required this.documentId,
    required this.documentUrl,
  });

  factory VehicleDocumentState.fromJson(Map<String, dynamic> json) =>
      _$VehicleDocumentStateFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDocumentStateToJson(this);
}