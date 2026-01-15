// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_manufacturer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleBrand _$VehicleBrandFromJson(Map<String, dynamic> json) => VehicleBrand(
      id: json['id'] as String,
      name: json['name'] as String,
      models: (json['models'] as List<dynamic>)
          .map((e) => VehicleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VehicleBrandToJson(VehicleBrand instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'models': instance.models.map((e) => e.toJson()).toList(),
    };
