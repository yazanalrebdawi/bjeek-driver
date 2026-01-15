import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/vehicle/domain/repository/vehicle_repository.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';
import '../../data/models/vehicle.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';

class VehicleUseCase {
  VehicleRepository vehicleRepository;

  VehicleUseCase({required this.vehicleRepository});

  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands()=>vehicleRepository.getAllBrands();
  Future<Either<NetworkExceptions, List<VehicleModel>>> getAllVehicleModels({required vehicleBrand})=>vehicleRepository.getAllVehicleModels(vehicleBrand: vehicleBrand);
  Future<Either<NetworkExceptions, List<VehicleType>>> getAllVehicleType()=>vehicleRepository.getAllVehicleType();

  Future<Either<NetworkExceptions, Unit>> createVehicle({required Vehicle vehicle})=>vehicleRepository.createVehicle(vehicle: vehicle);
}