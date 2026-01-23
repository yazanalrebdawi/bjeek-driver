import 'package:driver_app/src/features/vehicle/data/models/vehicle_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'vehicle_manufacturer.g.dart';

@JsonSerializable(explicitToJson: true)
class VehicleBrand extends Model {
  final String id;
  final String name;
  final List<VehicleModel> models;

  VehicleBrand({
    required this.id,
    required this.name,
    required this.models,
  });

  factory VehicleBrand.fromJson(Map<String, dynamic> json) => _$VehicleBrandFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleBrandToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json)=>fromJson(json);
}

