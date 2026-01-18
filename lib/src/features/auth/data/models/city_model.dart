import 'package:json_annotation/json_annotation.dart';
import 'package:netwoek/mapper/base_model.dart';

part 'city_model.g.dart';

@JsonSerializable()
class CityModel extends Model {
  final String id;
  final String name;
  final String nameAr;
  final String countryId;

  CityModel({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.countryId,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) =>
      _$CityModelFromJson(json);

  Map<String, dynamic> toJson() => _$CityModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json)=>fromJson(json);
}
