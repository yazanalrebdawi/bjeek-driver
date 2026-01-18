// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDocument _$VehicleDocumentFromJson(Map<String, dynamic> json) =>
    VehicleDocument(
      documentUrl: json['documentUrl'] as String,
      documentType: (json['documentType'] as num).toInt(),
      vehicleId: json['vehicleId'] as String?,
    );

Map<String, dynamic> _$VehicleDocumentToJson(VehicleDocument instance) =>
    <String, dynamic>{
      'documentUrl': instance.documentUrl,
      'documentType': instance.documentType,
      'vehicleId': instance.vehicleId,
    };
