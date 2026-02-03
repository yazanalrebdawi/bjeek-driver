import 'package:json_annotation/json_annotation.dart';

import 'package:network/mapper/base_model.dart';

part 'driver_license_model.g.dart';

@JsonSerializable()
class DriverLicenseModel extends Model {
  final String id;
  final String number;
  final DateTime issueDate;
  final DateTime expiry;
  final String frontScan;
  final String backScan;

  DriverLicenseModel({
    required this.id,
    required this.number,
    required this.issueDate,
    required this.expiry,
    required this.frontScan,
    required this.backScan,
  });

  factory DriverLicenseModel.fromJson(Map<String, dynamic> json) =>
      _$DriverLicenseModelFromJson(json);

  Map<String, dynamic> toJson() => _$DriverLicenseModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) {
    return DriverLicenseModel.fromJson(json);
  }
}
