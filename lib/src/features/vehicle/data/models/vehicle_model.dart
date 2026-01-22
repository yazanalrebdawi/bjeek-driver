import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'vehicle_model.g.dart';
@JsonSerializable()
class VehicleModel extends Model{
  final String id;
  final String name;
  final String ?nameAr;

  VehicleModel({
    required this.id,
    required this.name,
    this.nameAr,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) => _$VehicleModelFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) =>fromJson(json);
}