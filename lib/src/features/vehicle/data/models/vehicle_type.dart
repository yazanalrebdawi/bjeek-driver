import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'vehicle_type.g.dart';
@JsonSerializable()
class VehicleType extends Model{
  final String id;
  final String name;
  final String nameAr;
  final String imageUrl;

  VehicleType({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.imageUrl,
  });

  factory VehicleType.fromJson(Map<String, dynamic> json) => _$VehicleTypeFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleTypeToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json)=>fromJson(json);
}