import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/auth/data/models/city_model.dart';
import 'package:driver_app/src/features/auth/domain/repoaitory/auth_repository.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../data_source/local_data_source.dart';
import '../data_source/remote_data_source.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRemoteDataSource authRemoteDataSource;
  AuthLocalDataSource authLocalDataSource;

  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.authLocalDataSource,
  });

  @override
  Future<Either<NetworkExceptions, String>> getOtp({
    required String phoneNumber,
  }) async {
    final response = await authRemoteDataSource.getOtp(
      phoneNumber: phoneNumber,
    );
    return response.fold(
      (error) {
        return left(error);
      },
      (otp) {
        return right(otp);
      },
    );
  }

  @override
  Future<Either<NetworkExceptions, void>> sendOtp({
    required String phoneNumber,
    required int processType,
  }) async {
    return authRemoteDataSource.sendOtp(
      phoneNumber: phoneNumber,
      processType: processType,
    );
  }

  @override
  Future<Either<NetworkExceptions, void>> connectToken({
    String? fullName,
    required String phoneNumber,
    required String code,
    String? cityId,
    String? nationalId,
    String? iqamaNumber,
    String? passport,
  }) async {
    final response = await authRemoteDataSource.connectToken(
      fullName: fullName,
      phoneNumber: phoneNumber,
      code: code,
      cityId: cityId,
      nationalId: nationalId,
      iqamaNumber: iqamaNumber,
      passport: passport,
    );

    return response.fold(
      (error) {
        return Left(error);
      },
      (authModel) async {
        await authLocalDataSource.saveToken(authModel);
        return const Right(Unit);
      },
    );
  }

  @override
  Future<Either<NetworkExceptions, List<CityModel>>> getAllCity({
    String? keyword,
  }) {
    return authRemoteDataSource.getAllCity(keyword: keyword);
  }

  @override
  Future<Either<NetworkExceptions, void>> logout() async {
    try {
      final response = await authRemoteDataSource.logout();
      return response.fold(
        (error) {
          return Left(error);
        },
        (_) async {
          await authLocalDataSource.clearToken();
          return const Right(Unit);
        },
      );
    } catch (e, stackTrace) {
      return Left(NetworkExceptions.getException(e));
    }
  }
}
