import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/auth/domain/repoaitory/auth_repository.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../data/models/city_model.dart';

class AuthUseCase {
  AuthRepository authRepository;

  AuthUseCase({required this.authRepository});

  Future<Either<NetworkExceptions, void>> sendOtp({
    required String phoneNumber,
    required int processType,
  }) => authRepository.sendOtp(
    phoneNumber: phoneNumber,
    processType: processType,
  );

  Future<Either<NetworkExceptions, String>> getOtp({
    required String phoneNumber,
  }) => authRepository.getOtp(phoneNumber: phoneNumber);

  Future<Either<NetworkExceptions, void>> connectToken({
    String ? fullName ,
    required String phoneNumber,
    required String code,
    String? cityId,
    String? nationalId,
    String? iqamaNumber,
    String? passport,
  }) => authRepository.connectToken(
    fullName: fullName,
    phoneNumber: phoneNumber,
    code: code,
    cityId: cityId,
    nationalId: nationalId,
    iqamaNumber: iqamaNumber,
    passport: passport,
  );


  Future<Either<NetworkExceptions, List<CityModel>>> getAllCity({
    String ? keyword,
  })=>authRepository.getAllCity();

  Future<Either<NetworkExceptions, void>> logout() => authRepository.logout();
}
