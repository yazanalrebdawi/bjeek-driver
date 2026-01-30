import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_draft_document.dart';
import 'package:hive/hive.dart';


part 'vehicle_entity.g.dart';

@HiveType(typeId: 0)
class VehicleEntity extends HiveObject {
  @HiveField(0)
   String ?vehicleModelId;

  @HiveField(1)
   String ?vehicleTypeId;

  @HiveField(2)
   String ?year;

  @HiveField(3)
   String ?color;

  @HiveField(4)
   String ?vehicleNumber;

  @HiveField(5)
   String ?vinNumber;

  @HiveField(6)
   String ?isTimaraNumber;

  @HiveField(7)


  List<VehicleDraftDocument>? draftDocuments;

  @HiveField(8)
   String ?vehicleManufacturerId;

  @HiveField(9)
   String ? vehicleId;


  VehicleEntity({
      this.vehicleModelId,
      this.vehicleTypeId,
      this.year,
      this.color,
      this.vehicleNumber,
      this.vinNumber,
      this.isTimaraNumber,
      this.draftDocuments,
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
    draftDocuments: [],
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
    List<VehicleDraftDocument>? draftDocuments,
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
      draftDocuments: draftDocuments ?? this.draftDocuments,
      vehicleId: vehicleId ?? this.vehicleId
    );
  }
}

