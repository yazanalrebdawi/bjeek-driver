import 'package:dartz/dartz.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

import '../../data/models/vehicle.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';

abstract class VehicleRepository {
  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands();
  Future<Either<NetworkExceptions, List<VehicleModel>>> getAllVehicleModels({required vehicleBrand});
  Future<Either<NetworkExceptions, List<VehicleType>>>  getAllVehicleType();

  Future<Either<NetworkExceptions, Unit>> createVehicle({required Vehicle vehicle});

}