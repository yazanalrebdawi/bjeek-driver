import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';

part 'driver_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DriverModel extends Model {
  final String? id;
  final String? fullName;
  final String? userId;
  final String? mobileNumber;
  final String? countryCode;
  final String? nationalId;
  final String? iqamaNumber;
  final String? passport;
  final int status;
  final String? vehicleId;
  final String? vehicleNumber;
  final String? vehicleColor;
  final int? vehicleStatus;
  final int? vehicleYear;
  final String? vehicleIstimaraNumber;
  final String? vehicleManufacturerId;
  final String? vehicleManufacturer;
  final String? vehicleModelId;
  final String? vehicleModel;
  final String? vehicleTypeId;
  final String? vehicleType;
  final String? vinNumber;
  final bool? isOnline;
  final String? defaultLanguageId;
  final String? picturePath;
  final String? cityId;
  final City? city;
  final String? licenseId;
  final DriverLicense? driverLicense;
  final String? safetyTrainingCertificateId;
  final SafetyTrainingCertificate? safetyTrainingCertificate;
  final String? backgroundCheckCertificateId;
  final BackgroundCheckCertificate? backgroundCheckCertificate;
  @JsonKey(name: 'inspectorDate')
  final DateTime? inspectorDate;

  DriverModel({
    this.id,
    this.fullName,
    this.userId,
    this.mobileNumber,
    this.countryCode,
    this.nationalId,
    this.iqamaNumber,
    this.passport,
    required this.status,
    this.vehicleId,
    this.vehicleStatus,
    this.vehicleNumber,
    this.vehicleColor,
    this.vehicleYear,
    this.vehicleIstimaraNumber,
    this.vehicleManufacturerId,
    this.vehicleManufacturer,
    this.vehicleModelId,
    this.vehicleModel,
    this.vehicleTypeId,
    this.vehicleType,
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
    this.inspectorDate,
    this.vinNumber,
    this.isOnline
  });

  factory DriverModel.fromJson(Map<String, dynamic> json) =>
      _$DriverModelFromJson(json);

  Map<String, dynamic> toJson() => _$DriverModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) => fromJson(json);


  DriverModel copyWith({
    String? id,
    String? fullName,
    String? userId,
    String? mobileNumber,
    String? countryCode,
    String? nationalId,
    String? iqamaNumber,
    String? passport,
    int? status,
    String? vehicleId,
    String? vehicleNumber,
    String? vehicleColor,
    int? vehicleStatus,
    int? vehicleYear,
    String? vehicleIstimaraNumber,
    String? vehicleManufacturerId,
    String? vehicleManufacturer,
    String? vehicleModelId,
    String? vehicleModel,
    String? vehicleTypeId,
    String? vehicleType,
    String? vinNumber,
    String? defaultLanguageId,
    String? picturePath,
    String? cityId,
    City? city,
    String? licenseId,
    DriverLicense? driverLicense,
    String? safetyTrainingCertificateId,
    SafetyTrainingCertificate? safetyTrainingCertificate,
    String? backgroundCheckCertificateId,
    BackgroundCheckCertificate? backgroundCheckCertificate,
    DateTime? inspectorDate,
  }) {
    return DriverModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      userId: userId ?? this.userId,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      countryCode: countryCode ?? this.countryCode,
      nationalId: nationalId ?? this.nationalId,
      iqamaNumber: iqamaNumber ?? this.iqamaNumber,
      passport: passport ?? this.passport,
      status: status ?? this.status,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      vehicleColor: vehicleColor ?? this.vehicleColor,
      vehicleStatus: vehicleStatus ?? this.vehicleStatus,
      vehicleYear: vehicleYear ?? this.vehicleYear,
      vehicleIstimaraNumber:
      vehicleIstimaraNumber ?? this.vehicleIstimaraNumber,
      vehicleManufacturerId:
      vehicleManufacturerId ?? this.vehicleManufacturerId,
      vehicleManufacturer:
      vehicleManufacturer ?? this.vehicleManufacturer,
      vehicleModelId: vehicleModelId ?? this.vehicleModelId,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehicleTypeId: vehicleTypeId ?? this.vehicleTypeId,
      vehicleType: vehicleType ?? this.vehicleType,
      vinNumber: vinNumber ?? this.vinNumber,
      defaultLanguageId:
      defaultLanguageId ?? this.defaultLanguageId,
      picturePath: picturePath ?? this.picturePath,
      cityId: cityId ?? this.cityId,
      city: city ?? this.city,
      licenseId: licenseId ?? this.licenseId,
      driverLicense: driverLicense ?? this.driverLicense,
      safetyTrainingCertificateId:
      safetyTrainingCertificateId ?? this.safetyTrainingCertificateId,
      safetyTrainingCertificate:
      safetyTrainingCertificate ?? this.safetyTrainingCertificate,
      backgroundCheckCertificateId:
      backgroundCheckCertificateId ?? this.backgroundCheckCertificateId,
      backgroundCheckCertificate:
      backgroundCheckCertificate ?? this.backgroundCheckCertificate,
      inspectorDate: inspectorDate ?? this.inspectorDate,
    );
  }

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
