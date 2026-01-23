// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_document_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDocumentState _$VehicleDocumentStateFromJson(
        Map<String, dynamic> json) =>
    VehicleDocumentState(
      vehicleId: (json['vehicleId'] as num).toInt(),
      driverId: (json['driverId'] as num).toInt(),
      driverStatus: json['driverStatus'] as String,
      documentId: (json['documentId'] as num).toInt(),
      documentUrl: json['documentUrl'] as String,
    );

Map<String, dynamic> _$VehicleDocumentStateToJson(
        VehicleDocumentState instance) =>
    <String, dynamic>{
      'vehicleId': instance.vehicleId,
      'driverId': instance.driverId,
      'driverStatus': instance.driverStatus,
      'documentId': instance.documentId,
      'documentUrl': instance.documentUrl,
    };
