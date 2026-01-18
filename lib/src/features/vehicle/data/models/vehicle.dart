import 'package:driver_app/src/features/vehicle/data/models/vehicle_document.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vehicle.g.dart';

@JsonSerializable(explicitToJson: true)
class Vehicle {
  final String vehicleModelId;
  final String vehicleTypeId;
  final int year;
  final String color;
  final String vehicleNumber;
  final String vinNumber;
  @JsonKey(name: 'istimaraNumber')
  final String isTimaraNumber;
  final String ?driverId;
  final String ? userId;
  final List<VehicleDocument> documents;

  Vehicle({
    required this.vehicleModelId,
    required this.vehicleTypeId,
    required this.year,
    required this.color,
    required this.vehicleNumber,
    required this.vinNumber,
    required this.isTimaraNumber,
    this.driverId,
    this.userId,
    required this.documents,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) =>
      _$VehicleFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleToJson(this);


  Vehicle copyWith({
    String? vehicleModelId,
    String? vehicleTypeId,
    String? year,
    String? color,
    String? vehicleNumber,
    String? vinNumber,
    String? isTimaraNumber,
    String? driverId,
    String? userId,
    List<VehicleDocument>? documents,
  }) {
    return Vehicle(
      vehicleModelId: vehicleModelId ?? this.vehicleModelId,
      vehicleTypeId: vehicleTypeId ?? this.vehicleTypeId,
      year: year!=null ? int.tryParse(year) ?? this.year : this.year ,
      color: color ?? this.color,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      vinNumber: vinNumber ?? this.vinNumber,
      isTimaraNumber: isTimaraNumber ?? this.isTimaraNumber,
      driverId: driverId ?? this.driverId,
      userId: userId ?? this.userId,
      documents: documents ?? this.documents,
    );
  }

  @override
  String toString() {
    return 'Vehicle{vehicleModelId: $vehicleModelId, vehicleTypeId: $vehicleTypeId, year: $year, color: $color, vehicleNumber: $vehicleNumber, vinNumber: $vinNumber, isTimaraNumber: $isTimaraNumber, driverId: $driverId, userId: $userId, documents: $documents}';
  }
}


