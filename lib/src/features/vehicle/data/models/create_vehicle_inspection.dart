import 'package:json_annotation/json_annotation.dart';

part 'create_vehicle_inspection.g.dart';

@JsonSerializable()
class VehicleDriverRequestModel {
  @JsonKey(name: 'vehicleId')
  final String vehicleId;

  @JsonKey(name: 'driverId')
  final String driverId;

  @JsonKey(name: 'driverStatus')
  final String driverStatus;

  @JsonKey(name: 'inspectionDate')
  final DateTime inspectionDate;

  @JsonKey(name: 'notes')
  final String? notes;

  VehicleDriverRequestModel({
    required this.vehicleId,
    required this.driverId,
    required this.driverStatus,
    required this.inspectionDate,
    this.notes,
  });

  factory VehicleDriverRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleDriverRequestModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$VehicleDriverRequestModelToJson(this);
}
