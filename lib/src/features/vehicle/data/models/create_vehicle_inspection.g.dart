// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_vehicle_inspection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDriverRequestModel _$VehicleDriverRequestModelFromJson(
        Map<String, dynamic> json) =>
    VehicleDriverRequestModel(
      vehicleId: (json['vehicleId'] as num).toInt(),
      driverId: (json['driverId'] as num).toInt(),
      driverStatus: json['driverStatus'] as String,
      inspectionDate: DateTime.parse(json['inspectionDate'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$VehicleDriverRequestModelToJson(
        VehicleDriverRequestModel instance) =>
    <String, dynamic>{
      'vehicleId': instance.vehicleId,
      'driverId': instance.driverId,
      'driverStatus': instance.driverStatus,
      'inspectionDate': instance.inspectionDate.toIso8601String(),
      'notes': instance.notes,
    };
