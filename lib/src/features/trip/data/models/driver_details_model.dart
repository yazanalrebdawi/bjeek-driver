import 'package:json_annotation/json_annotation.dart';

import 'package:network/mapper/base_model.dart';
import 'package:driver_app/src/features/auth/data/models/city_model.dart';
import 'driver_license_model.dart';
import 'certificate_model.dart';

part 'driver_details_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DriverDetailsModel extends Model {
  final String id;
  final String fullName;
  final String userId;
  final String mobileNumber;
  final String countryCode;
  final String? nationalId;
  final String? iqamaNumber;
  final String? passport;
  final int status;
  final String? vehicleId;
  final int vehicleStatus;
  final String? defaultLanguageId;
  final String? picturePath;
  final String? cityId;
  final CityModel? city;
  final String? licenseId;
  final DriverLicenseModel? driverLicense;
  final String? safetyTrainingCertificateId;
  final CertificateModel? safetyTrainingCertificate;
  final String? backgroundCheckCertificateId;
  final CertificateModel? backgroundCheckCertificate;

  DriverDetailsModel({
    required this.id,
    required this.fullName,
    required this.userId,
    required this.mobileNumber,
    required this.countryCode,
    this.nationalId,
    this.iqamaNumber,
    this.passport,
    required this.status,
    this.vehicleId,
    required this.vehicleStatus,
    this.defaultLanguageId,
    this.picturePath,
    this.cityId,
    this.city,
    this.licenseId,
    this.driverLicense,
    this.safetyTrainingCertificateId,
    this.safetyTrainingCertificate,
    this.backgroundCheckCertificateId,
    this.backgroundCheckCertificate,
  });

  factory DriverDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$DriverDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$DriverDetailsModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) {
    return DriverDetailsModel.fromJson(json);
  }
}
