import 'package:dartz/dartz.dart';
import 'package:netwoek/failures/failures.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

abstract class AuthRepository {

  Future<Either<NetworkExceptions, String>> getOtp({required String phoneNumber});

  Future<Either<NetworkExceptions, void>> sendOtp({
    required String phoneNumber,
    required int processType,
  });

  Future<Either<NetworkExceptions, void>>connectToken({
    required String phoneNumber,
    required String code,
    String ? cityId,
    String ? nationalId,
    String ? iqamaNumber,
    String ? passport,});
}
