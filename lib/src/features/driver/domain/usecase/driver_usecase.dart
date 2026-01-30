

import 'package:dartz/dartz.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../data/models/driver_model.dart';
import '../repository/driver_repository.dart';

class DriverUsecase {

  DriverRepository driverRepository;


  DriverUsecase({required this.driverRepository});

  Future<Either<NetworkExceptions,DriverModel>> updateDriver({required DriverModel model})=> driverRepository.updateDriver(model: model);
}