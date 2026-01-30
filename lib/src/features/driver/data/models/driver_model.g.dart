// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DriverModel _$DriverModelFromJson(Map<String, dynamic> json) => DriverModel(
      id: json['id'] as String?,
      fullName: json['fullName'] as String?,
      userId: json['userId'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      countryCode: json['countryCode'] as String?,
      nationalId: json['nationalId'] as String?,
      iqamaNumber: json['iqamaNumber'] as String?,
      passport: json['passport'] as String?,
      status: (json['status'] as num).toInt(),
      vehicleId: json['vehicleId'] as String?,
      vehicleStatus: (json['vehicleStatus'] as num?)?.toInt(),
      vehicleNumber: json['vehicleNumber'] as String?,
      vehicleColor: json['vehicleColor'] as String?,
      vehicleYear: (json['vehicleYear'] as num?)?.toInt(),
      vehicleIstimaraNumber: json['vehicleIstimaraNumber'] as String?,
      vehicleManufacturerId: json['vehicleManufacturerId'] as String?,
      vehicleManufacturer: json['vehicleManufacturer'] as String?,
      vehicleModelId: json['vehicleModelId'] as String?,
      vehicleModel: json['vehicleModel'] as String?,
      vehicleTypeId: json['vehicleTypeId'] as String?,
      vehicleType: json['vehicleType'] as String?,
      defaultLanguageId: json['defaultLanguageId'] as String?,
      picturePath: json['picturePath'] as String?,
      cityId: json['cityId'] as String?,
      city: json['city'] == null
          ? null
          : City.fromJson(json['city'] as Map<String, dynamic>),
      licenseId: json['licenseId'] as String?,
      driverLicense: json['driverLicense'] == null
          ? null
          : DriverLicense.fromJson(
              json['driverLicense'] as Map<String, dynamic>),
      safetyTrainingCertificateId:
          json['safetyTrainingCertificateId'] as String?,
      safetyTrainingCertificate: json['safetyTrainingCertificate'] == null
          ? null
          : SafetyTrainingCertificate.fromJson(
              json['safetyTrainingCertificate'] as Map<String, dynamic>),
      backgroundCheckCertificateId:
          json['backgroundCheckCertificateId'] as String?,
      backgroundCheckCertificate: json['backgroundCheckCertificate'] == null
          ? null
          : BackgroundCheckCertificate.fromJson(
              json['backgroundCheckCertificate'] as Map<String, dynamic>),
      inspectorDate: json['inspectorDate'] == null
          ? null
          : DateTime.parse(json['inspectorDate'] as String),
      vinNumber: json['vinNumber'] as String?,
      isOnline: json['isOnline'] as bool?,
    );

Map<String, dynamic> _$DriverModelToJson(DriverModel instance) =>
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
      'vehicleNumber': instance.vehicleNumber,
      'vehicleColor': instance.vehicleColor,
      'vehicleStatus': instance.vehicleStatus,
      'vehicleYear': instance.vehicleYear,
      'vehicleIstimaraNumber': instance.vehicleIstimaraNumber,
      'vehicleManufacturerId': instance.vehicleManufacturerId,
      'vehicleManufacturer': instance.vehicleManufacturer,
      'vehicleModelId': instance.vehicleModelId,
      'vehicleModel': instance.vehicleModel,
      'vehicleTypeId': instance.vehicleTypeId,
      'vehicleType': instance.vehicleType,
      'vinNumber': instance.vinNumber,
      'isOnline': instance.isOnline,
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
      'inspectorDate': instance.inspectorDate?.toIso8601String(),
    };

City _$CityFromJson(Map<String, dynamic> json) => City(
      id: json['id'] as String,
      name: json['name'] as String,
      nameAr: json['nameAr'] as String,
      countryId: json['countryId'] as String,
    );

Map<String, dynamic> _$CityToJson(City instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'nameAr': instance.nameAr,
      'countryId': instance.countryId,
    };

DriverLicense _$DriverLicenseFromJson(Map<String, dynamic> json) =>
    DriverLicense(
      id: json['id'] as String,
      number: json['number'] as String,
      issueDate: DateTime.parse(json['issueDate'] as String),
      expiry: DateTime.parse(json['expiry'] as String),
      frontScan: json['frontScan'] as String,
      backScan: json['backScan'] as String,
    );

Map<String, dynamic> _$DriverLicenseToJson(DriverLicense instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'issueDate': instance.issueDate.toIso8601String(),
      'expiry': instance.expiry.toIso8601String(),
      'frontScan': instance.frontScan,
      'backScan': instance.backScan,
    };

SafetyTrainingCertificate _$SafetyTrainingCertificateFromJson(
        Map<String, dynamic> json) =>
    SafetyTrainingCertificate(
      id: json['id'] as String,
      number: json['number'] as String,
      issueDate: DateTime.parse(json['issueDate'] as String),
      expiry: DateTime.parse(json['expiry'] as String),
      frontScan: json['frontScan'] as String,
      backScan: json['backScan'] as String,
    );

Map<String, dynamic> _$SafetyTrainingCertificateToJson(
        SafetyTrainingCertificate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'issueDate': instance.issueDate.toIso8601String(),
      'expiry': instance.expiry.toIso8601String(),
      'frontScan': instance.frontScan,
      'backScan': instance.backScan,
    };

BackgroundCheckCertificate _$BackgroundCheckCertificateFromJson(
        Map<String, dynamic> json) =>
    BackgroundCheckCertificate(
      id: json['id'] as String,
      number: json['number'] as String,
      issueDate: DateTime.parse(json['issueDate'] as String),
      expiry: DateTime.parse(json['expiry'] as String),
      frontScan: json['frontScan'] as String,
      backScan: json['backScan'] as String,
    );

Map<String, dynamic> _$BackgroundCheckCertificateToJson(
        BackgroundCheckCertificate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'issueDate': instance.issueDate.toIso8601String(),
      'expiry': instance.expiry.toIso8601String(),
      'frontScan': instance.frontScan,
      'backScan': instance.backScan,
    };
