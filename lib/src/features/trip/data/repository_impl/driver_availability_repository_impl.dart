import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/trip/data/data_source/driver_availability_remote_data_source.dart';
import 'package:driver_app/src/features/trip/domain/driver_availability_repository.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

class DriverAvailabilityRepositoryImpl implements DriverAvailabilityRepository {
  final DriverAvailabilityRemoteDataSource remoteDataSource;

  DriverAvailabilityRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<NetworkExceptions, Unit>> goOnline() async {
    return await remoteDataSource.goOnline();
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOffline() async {
    return await remoteDataSource.goOffline();
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOnBreak() async {
    return await remoteDataSource.goOnBreak();
  }
}
