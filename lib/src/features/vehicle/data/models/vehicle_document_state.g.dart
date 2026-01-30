// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_document_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDocumentState _$VehicleDocumentStateFromJson(
        Map<String, dynamic> json) =>
    VehicleDocumentState(
      vehicleId: json['vehicleId'] as String,
      driverId: json['driverId'] as String,
      driverStatus: json['driverStatus'] as String,
      documentType: (json['documentType'] as num).toInt(),
      vehicleStatus: json['vehicleStatus'] as String?,
      documentId: json['documentId'] as String?,
      documentUrl: json['documentUrl'] as String?,
    );

Map<String, dynamic> _$VehicleDocumentStateToJson(
        VehicleDocumentState instance) =>
    <String, dynamic>{
      'vehicleId': instance.vehicleId,
      'driverId': instance.driverId,
      'driverStatus': instance.driverStatus,
      'documentId': instance.documentId,
      'documentUrl': instance.documentUrl,
      'vehicleStatus': instance.vehicleStatus,
      'documentType': instance.documentType,
    };
