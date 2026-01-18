import 'package:json_annotation/json_annotation.dart';
import 'package:netwoek/mapper/base_model.dart';

part 'bank_model.g.dart';

@JsonSerializable()
class BankModel extends Model{
  final String id;
  final String name;
  final String swiftCode;
  final bool isActive;

  BankModel({
    required this.id,
    required this.name,
    required this.swiftCode,
    required this.isActive,
  });

  factory BankModel.fromJson(Map<String, dynamic> json) =>
      _$BankModelFromJson(json);

  Map<String, dynamic> toJson() => _$BankModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) =>fromJson(json);
}
