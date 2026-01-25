import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';

import '../durations/duration_manager.dart';

class AppDio {
  late final Dio _dio;
  String? accessToken;
  get isLoggedIn => accessToken != null ? true : false;

  AppDio() {
    _dio = Dio();
    initDio();
    addLogger();
  }

  Dio get instance => _dio;

  void initDio() {
    _dio.options
      ..baseUrl = ApiUrls.domain
      ..connectTimeout = DurationManager.apiTimeout
      ..receiveTimeout = DurationManager.apiReceiveTimeout
      ..headers = {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Accept-Language": "ar",
      };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await di<AuthLocalDataSource>().getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          // Remove Accept-Language header if requested
          if (options.headers['_removeAcceptLanguage'] == true) {
            options.headers.remove('Accept-Language');
            options.headers.remove('_removeAcceptLanguage');
          }

          return handler.next(options);
        },
      ),
    );
  }

  void addFieldToHeader(Map<String, dynamic> data) {
    _dio.options.headers.addAll(data);
  }

  void addTokenToHeader(String userToken) {
    log('save to token');

    _dio.options.headers.addAll({'Authorization': 'Bearer $userToken'});
  }

  void addLogger() {
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
        filter: (options, args) {
          if (options.path.contains('/posts')) {
            return false;
          }

          return !args.isResponse || !args.hasUint8ListData;
        },
      ),
    );
  }
}
