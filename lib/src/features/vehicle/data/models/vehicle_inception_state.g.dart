// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_inception_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleInceptionState _$VehicleInceptionStateFromJson(
        Map<String, dynamic> json) =>
    VehicleInceptionState(
      vehicleId: (json['vehicleId'] as num).toInt(),
      driverId: (json['driverId'] as num).toInt(),
      driverStatus: json['driverStatus'] as String,
      vehicleStatus: json['vehicleStatus'] as String,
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
