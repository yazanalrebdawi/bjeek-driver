// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_license_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DriverLicenseModel _$DriverLicenseModelFromJson(Map<String, dynamic> json) =>
    DriverLicenseModel(
      id: json['id'] as String,
      number: json['number'] as String,
      issueDate: DateTime.parse(json['issueDate'] as String),
      expiry: DateTime.parse(json['expiry'] as String),
      frontScan: json['frontScan'] as String,
      backScan: json['backScan'] as String,
    );

Map<String, dynamic> _$DriverLicenseModelToJson(DriverLicenseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'issueDate': instance.issueDate.toIso8601String(),
      'expiry': instance.expiry.toIso8601String(),
      'frontScan': instance.frontScan,
      'backScan': instance.backScan,
    };
