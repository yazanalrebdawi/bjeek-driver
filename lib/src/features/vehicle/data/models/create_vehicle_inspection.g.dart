// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_vehicle_inspection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDriverRequestModel _$VehicleDriverRequestModelFromJson(
        Map<String, dynamic> json) =>
    VehicleDriverRequestModel(
      vehicleId: json['vehicleId'] as String?,
      driverId: json['driverId'] as String?,
      driverStatus: json['driverStatus'] as String?,
      inspectionDate: json['inspectioData'] == null
          ? null
          : DateTime.parse(json['inspectioData'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$VehicleDriverRequestModelToJson(
        VehicleDriverRequestModel instance) =>
    <String, dynamic>{
      'vehicleId': instance.vehicleId,
      'driverId': instance.driverId,
      'driverStatus': instance.driverStatus,
      'inspectioData': instance.inspectionDate?.toIso8601String(),
      'notes': instance.notes,
    };
