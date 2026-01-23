import 'package:json_annotation/json_annotation.dart';

part 'vehicle_inception_state.g.dart';

@JsonSerializable()
class VehicleInceptionState {
  @JsonKey(name: 'vehicleId')
  final String vehicleId;

  @JsonKey(name: 'driverId')
  final String driverId;

  @JsonKey(name: 'driverStatus')
  final String driverStatus;

  @JsonKey(name: 'vehicleStatus')
  final int vehicleStatus;

  @JsonKey(name: 'notes')
  final String? notes;

  VehicleInceptionState({
    required this.vehicleId,
    required this.driverId,
    required this.driverStatus,
    required this.vehicleStatus,
    this.notes,
  });

  factory VehicleInceptionState.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$VehicleInceptionStateFromJson(json);

  Map<String, dynamic> toJson() =>
      _$VehicleInceptionStateToJson(this);
}
