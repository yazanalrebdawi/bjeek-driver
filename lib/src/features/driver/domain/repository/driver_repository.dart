import 'package:dartz/dartz.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../data/models/driver_model.dart';

abstract class DriverRepository {

  Future<Either<NetworkExceptions,DriverModel>> updateDriver({required DriverModel model});
}