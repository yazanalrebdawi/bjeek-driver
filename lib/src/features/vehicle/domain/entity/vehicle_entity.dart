import 'package:hive/hive.dart';

import '../../data/models/vehicle_document.dart';

part 'vehicle_entity.g.dart';

@HiveType(typeId: 0)
class VehicleEntity extends HiveObject {
  @HiveField(0)
  final String ?vehicleModelId;

  @HiveField(1)
  final String ?vehicleTypeId;

  @HiveField(2)
  final String ?year;

  @HiveField(3)
  final String ?color;

  @HiveField(4)
  final String ?vehicleNumber;

  @HiveField(5)
  final String ?vinNumber;

  @HiveField(6)
  final String ?isTimaraNumber;

  @HiveField(7)
  final List<VehicleDocument> ?documents;

  @HiveField(8)
  final String ?vehicleManufacturerId;

  @HiveField(9)
  final String ? vehicleId;


  VehicleEntity({
      this.vehicleModelId,
      this.vehicleTypeId,
      this.year,
      this.color,
      this.vehicleNumber,
      this.vinNumber,
      this.isTimaraNumber,
      this.documents,
      this.vehicleManufacturerId,
    this.vehicleId
  });

  factory VehicleEntity.empty() => VehicleEntity(
    vehicleModelId: null,
    vehicleTypeId: null,
    year: null,
    color: null,
    vehicleNumber: null,
    vinNumber: null,
    isTimaraNumber: null,
    vehicleId: null,
    documents: [],
  );
}


extension VehicleEntityCopyWith on VehicleEntity {
  VehicleEntity copyWith({
    String? vehicleManufacturerId,
    String? vehicleModelId,
    String? vehicleTypeId,
    String? year,
    String? color,
    String? vehicleNumber,
    String? vinNumber,
    String? isTimaraNumber,
    String? vehicleId,
    List<VehicleDocument>? documents,
  }) {
    return VehicleEntity(
      vehicleManufacturerId : vehicleManufacturerId ?? this.vehicleManufacturerId,
      vehicleModelId: vehicleModelId ?? this.vehicleModelId,
      vehicleTypeId: vehicleTypeId ?? this.vehicleTypeId,
      year: year ?? this.year,
      color: color ?? this.color,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      vinNumber: vinNumber ?? this.vinNumber,
      isTimaraNumber: isTimaraNumber ?? this.isTimaraNumber,
      documents: documents ?? this.documents,
      vehicleId: vehicleId ?? this.vehicleId
    );
  }
}

