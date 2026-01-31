import 'package:dartz/dartz.dart';
import 'package:network/failures/failures.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../data/models/city_model.dart';

abstract class AuthRepository {

  Future<Either<NetworkExceptions, String>> getOtp({required String phoneNumber});

  Future<Either<NetworkExceptions, void>> sendOtp({
    required String phoneNumber,
    required int processType,
  });

  Future<Either<NetworkExceptions, void>>connectToken({
    String ? fullName ,
    required String phoneNumber,
    required String code,
    String ? cityId,
    String ? nationalId,
    String ? iqamaNumber,
    String ? passport,});


  Future<Either<NetworkExceptions, List<CityModel>>> getAllCity({
    String ? keyword,
  });

  Future<Either<NetworkExceptions, void>> logout();
}
