 import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/driver/domain/repository/driver_repository.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../data_source/remote_data_source.dart';
import '../models/driver_model.dart';

class DriverRepositoryImpl extends DriverRepository {

  DriverRemoteDataSource driverRemoteDataSource;


  DriverRepositoryImpl({required this.driverRemoteDataSource});

  @override
  Future<Either<NetworkExceptions,DriverModel>> updateDriver({required DriverModel model})
  async=> await driverRemoteDataSource.updateDriver(model: model);

}