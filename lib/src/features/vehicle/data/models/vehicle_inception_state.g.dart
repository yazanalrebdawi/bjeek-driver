// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_inception_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleInceptionState _$VehicleInceptionStateFromJson(
        Map<String, dynamic> json) =>
    VehicleInceptionState(
      vehicleId: json['vehicleId'] as String,
      driverId: json['driverId'] as String,
      driverStatus: json['driverStatus'] as String,
      vehicleStatus: (json['vehicleStatus'] as num).toInt(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$VehicleInceptionStateToJson(
        VehicleInceptionState instance) =>
    <String, dynamic>{
      'vehicleId': instance.vehicleId,
      'driverId': instance.driverId,
      'driverStatus': instance.driverStatus,
      'vehicleStatus': instance.vehicleStatus,
      'notes': instance.notes,
    };
