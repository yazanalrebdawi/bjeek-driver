// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DriverDetailsModel _$DriverDetailsModelFromJson(Map<String, dynamic> json) =>
    DriverDetailsModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      userId: json['userId'] as String,
      mobileNumber: json['mobileNumber'] as String,
      countryCode: json['countryCode'] as String,
      nationalId: json['nationalId'] as String?,
      iqamaNumber: json['iqamaNumber'] as String?,
      passport: json['passport'] as String?,
      status: (json['status'] as num).toInt(),
      vehicleId: json['vehicleId'] as String?,
      vehicleStatus: (json['vehicleStatus'] as num).toInt(),
      defaultLanguageId: json['defaultLanguageId'] as String?,
      picturePath: json['picturePath'] as String?,
      cityId: json['cityId'] as String?,
      city: json['city'] == null
          ? null
          : CityModel.fromJson(json['city'] as Map<String, dynamic>),
      licenseId: json['licenseId'] as String?,
      driverLicense: json['driverLicense'] == null
          ? null
          : DriverLicenseModel.fromJson(
              json['driverLicense'] as Map<String, dynamic>),
      safetyTrainingCertificateId:
          json['safetyTrainingCertificateId'] as String?,
      safetyTrainingCertificate: json['safetyTrainingCertificate'] == null
          ? null
          : CertificateModel.fromJson(
              json['safetyTrainingCertificate'] as Map<String, dynamic>),
      backgroundCheckCertificateId:
          json['backgroundCheckCertificateId'] as String?,
      backgroundCheckCertificate: json['backgroundCheckCertificate'] == null
          ? null
          : CertificateModel.fromJson(
              json['backgroundCheckCertificate'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DriverDetailsModelToJson(DriverDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'userId': instance.userId,
      'mobileNumber': instance.mobileNumber,
      'countryCode': instance.countryCode,
      'nationalId': instance.nationalId,
      'iqamaNumber': instance.iqamaNumber,
      'passport': instance.passport,
      'status': instance.status,
      'vehicleId': instance.vehicleId,
      'vehicleStatus': instance.vehicleStatus,
      'defaultLanguageId': instance.defaultLanguageId,
      'picturePath': instance.picturePath,
      'cityId': instance.cityId,
      'city': instance.city?.toJson(),
      'licenseId': instance.licenseId,
      'driverLicense': instance.driverLicense?.toJson(),
      'safetyTrainingCertificateId': instance.safetyTrainingCertificateId,
      'safetyTrainingCertificate': instance.safetyTrainingCertificate?.toJson(),
      'backgroundCheckCertificateId': instance.backgroundCheckCertificateId,
      'backgroundCheckCertificate':
          instance.backgroundCheckCertificate?.toJson(),
    };
