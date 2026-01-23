import 'package:json_annotation/json_annotation.dart';
import 'package:netwoek/mapper/base_model.dart';

part 'driver_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DriverModel extends Model{
  final String id;
  final String fullName;
  final String userId;
  final String mobileNumber;
  final String countryCode;
  final int nationalId;
  final int iqamaNumber;
  final String passport;
  final int status;
  final String vehicleId;
  final int vehicleStatus;
  final String defaultLanguageId;
  final String picturePath;
  final String cityId;
  final City city;
  final String licenseId;
  final DriverLicense driverLicense;
  final String safetyTrainingCertificateId;
  final SafetyTrainingCertificate safetyTrainingCertificate;
  final String backgroundCheckCertificateId;
  final BackgroundCheckCertificate backgroundCheckCertificate;

  DriverModel({
    required this.id,
    required this.fullName,
    required this.userId,
    required this.mobileNumber,
    required this.countryCode,
    required this.nationalId,
    required this.iqamaNumber,
    required this.passport,
    required this.status,
    required this.vehicleId,
    required this.vehicleStatus,
    required this.defaultLanguageId,
    required this.picturePath,
    required this.cityId,
    required this.city,
    required this.licenseId,
    required this.driverLicense,
    required this.safetyTrainingCertificateId,
    required this.safetyTrainingCertificate,
    required this.backgroundCheckCertificateId,
    required this.backgroundCheckCertificate,
  });

  factory DriverModel.fromJson(Map<String, dynamic> json) =>
      _$DriverModelFromJson(json);

  Map<String, dynamic> toJson() => _$DriverModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json)=>fromJson(json);
}

@JsonSerializable()
class City {
  final String id;
  final String name;
  final String nameAr;
  final String countryId;

  City({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.countryId,
  });

  factory City.fromJson(Map<String, dynamic> json) => _$CityFromJson(json);
  Map<String, dynamic> toJson() => _$CityToJson(this);
}

@JsonSerializable()
class DriverLicense {
  final String id;
  final String number;
  final DateTime issueDate;
  final DateTime expiry;
  final String frontScan;
  final String backScan;

  DriverLicense({
    required this.id,
    required this.number,
    required this.issueDate,
    required this.expiry,
    required this.frontScan,
    required this.backScan,
  });

  factory DriverLicense.fromJson(Map<String, dynamic> json) =>
      _$DriverLicenseFromJson(json);
  Map<String, dynamic> toJson() => _$DriverLicenseToJson(this);
}

@JsonSerializable()
class SafetyTrainingCertificate {
  final String id;
  final String number;
  final DateTime issueDate;
  final DateTime expiry;
  final String frontScan;
  final String backScan;

  SafetyTrainingCertificate({
    required this.id,
    required this.number,
    required this.issueDate,
    required this.expiry,
    required this.frontScan,
    required this.backScan,
  });

  factory SafetyTrainingCertificate.fromJson(Map<String, dynamic> json) =>
      _$SafetyTrainingCertificateFromJson(json);
  Map<String, dynamic> toJson() => _$SafetyTrainingCertificateToJson(this);
}

@JsonSerializable()
class BackgroundCheckCertificate {
  final String id;
  final String number;
  final DateTime issueDate;
  final DateTime expiry;
  final String frontScan;
  final String backScan;

  BackgroundCheckCertificate({
    required this.id,
    required this.number,
    required this.issueDate,
    required this.expiry,
    required this.frontScan,
    required this.backScan,
  });

  factory BackgroundCheckCertificate.fromJson(Map<String, dynamic> json) =>
      _$BackgroundCheckCertificateFromJson(json);
  Map<String, dynamic> toJson() => _$BackgroundCheckCertificateToJson(this);
}
