// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vehicle _$VehicleFromJson(Map<String, dynamic> json) => Vehicle(
      vehicleModelId: json['vehicleModelId'] as String,
      vehicleTypeId: json['vehicleTypeId'] as String,
      year: (json['year'] as num).toInt(),
      color: json['color'] as String,
      vehicleNumber: json['vehicleNumber'] as String,
      vinNumber: json['vinNumber'] as String,
      isTimaraNumber: json['istimaraNumber'] as String,
      driverId: json['driverId'] as String,
      userId: json['userId'] as String,
      documents: (json['documents'] as List<dynamic>)
          .map((e) => VehicleDocument.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VehicleToJson(Vehicle instance) => <String, dynamic>{
      'vehicleModelId': instance.vehicleModelId,
      'vehicleTypeId': instance.vehicleTypeId,
      'year': instance.year,
      'color': instance.color,
      'vehicleNumber': instance.vehicleNumber,
      'vinNumber': instance.vinNumber,
      'istimaraNumber': instance.isTimaraNumber,
      'driverId': instance.driverId,
      'userId': instance.userId,
      'documents': instance.documents.map((e) => e.toJson()).toList(),
    };

VehicleDocument _$VehicleDocumentFromJson(Map<String, dynamic> json) =>
    VehicleDocument(
      documentUrl: json['documentUrl'] as String,
      documentType: (json['documentType'] as num).toInt(),
      vehicleId: json['vehicleId'] as String,
    );

Map<String, dynamic> _$VehicleDocumentToJson(VehicleDocument instance) =>
    <String, dynamic>{
      'documentUrl': instance.documentUrl,
      'documentType': instance.documentType,
      'vehicleId': instance.vehicleId,
    };
