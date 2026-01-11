import 'package:dartz/dartz.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

abstract class DriverAvailabilityRepository {
  Future<Either<NetworkExceptions, Unit>> goOnline();
  Future<Either<NetworkExceptions, Unit>> goOffline();
  Future<Either<NetworkExceptions, Unit>> goOnBreak();
}
