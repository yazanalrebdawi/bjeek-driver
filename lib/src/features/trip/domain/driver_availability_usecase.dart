import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/trip/domain/driver_availability_repository.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

class DriverAvailabilityUseCase {
  final DriverAvailabilityRepository repository;

  DriverAvailabilityUseCase({required this.repository});

  Future<Either<NetworkExceptions, Unit>> goOnline() => repository.goOnline();

  Future<Either<NetworkExceptions, Unit>> goOffline() => repository.goOffline();

  Future<Either<NetworkExceptions, Unit>> goOnBreak() => repository.goOnBreak();
}
