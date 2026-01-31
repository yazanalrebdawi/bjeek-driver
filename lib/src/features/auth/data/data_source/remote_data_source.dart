import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/auth/data/models/city_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:network/network/api/api.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/api/response_and_requests/api_request.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../../../../notification_service.dart';
import '../../../../core/domain/api/api_urls.dart';
import '../models/auth_model.dart';

abstract class AuthRemoteDataSource {
  Future<Either<NetworkExceptions, AuthModel>> connectToken({
    String? fullName,
    required String phoneNumber,
    required String code,
    String? cityId,
    String? nationalId,
    String? iqamaNumber,
    String? passport,
  });

  Future<Either<NetworkExceptions, void>> sendOtp({
    required String phoneNumber,
    required int processType,
  });

  Future<Either<NetworkExceptions, String>> getOtp({
    required String phoneNumber,
  });

  Future<Either<NetworkExceptions, List<CityModel>>> getAllCity({
    String? keyword,
  });

  Future<Either<NetworkExceptions, AuthModel>> refreshToken({
    required String refreshToken,
  });

  Future<Either<NetworkExceptions, void>> logout();
}

class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  final API api;
  final APICallManager callManager;

  AuthRemoteDataSourceImpl({required this.api, required this.callManager});

  @override
  Future<Either<NetworkExceptions, void>> sendOtp({
    required String phoneNumber,
    required int processType,
  }) async {
    try {
      final response = await api.post(
        ApiRequest(
          url: ApiUrls.sendOtp,
          body: {"phoneNumber": phoneNumber, "processType": processType},
        ),
      );
      if (response.statusCode == 204) {
        return const Right(unit);
      } else {
        throw NetworkExceptions.handleResponse(response);
      }
    } on NetworkExceptions catch (e) {
      return left(NetworkExceptions.getException(e));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> getOtp({
    required String phoneNumber,
  }) async {
    return await callManager.callForPrimitive<String>(
      apiMethod: () => api.get(
        ApiRequest(url: ApiUrls.getOtp, params: {"phoneNumber": phoneNumber}),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, AuthModel>> connectToken({
    String? fullName,
    required String phoneNumber,
    required String code,
    String? cityId,
    String? nationalId,
    String? iqamaNumber,
    String? passport,
  }) async {
    final fcmToken = await NotificationService.instance.getFcmToken();

    return await callManager.callFor<AuthModel>(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.connectToken,
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          body: {
            "full_name": fullName,
            "phone_number": phoneNumber,
            "code": code,
            "city_id": cityId,
            if (nationalId != null) "national_id": nationalId,
            if (iqamaNumber != null) "iqama_number": iqamaNumber,
            if (passport != null) "passport": passport,
            "grant_type": "phone_otp",
            "client_id": "Flutter_Mobile_Client",
            "scope": "AuthService openid offline_access",
            "user_type": "driver",
            "fcm_token": fcmToken ?? "",
          },
        ),
      ),
      fromJSon: (Map<String, dynamic> fromJSon) => AuthModel.fromJson(fromJSon),
    );
  }

  @override
  Future<Either<NetworkExceptions, List<CityModel>>> getAllCity({
    String? keyword,
  }) async {
    return await callManager.callForListOf(
      apiMethod: () => api.get(
        ApiRequest(url: ApiUrls.getAllCity, params: {"keyword": keyword}),
      ),
      fromJSon: (json) => CityModel.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, AuthModel>> refreshToken({
    required String refreshToken,
  }) async {
    return await callManager.callFor<AuthModel>(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.connectToken,
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          body: {
            "grant_type": "refresh_token",
            "client_id": "Flutter_Mobile_Client",
            "refresh_token": refreshToken,
            "scope": "AuthService openid offline_access",
          },
        ),
      ),
      fromJSon: (Map<String, dynamic> fromJSon) => AuthModel.fromJson(fromJSon),
    );
  }

  @override
  Future<Either<NetworkExceptions, void>> logout() async {
    try {
      final response = await api.post(
        ApiRequest(url: ApiUrls.logout),
      );
      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Right(unit);
      } else {
        final error = NetworkExceptions.handleResponse(response);
        return Left(error);
      }
    } catch (e, stackTrace) {
      return Left(NetworkExceptions.getException(e));
    }
  }
}
