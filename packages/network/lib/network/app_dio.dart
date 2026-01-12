import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:netwoek/durations/duration_manager.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';

class AppDio {
  late final Dio _dio;

  AppDio() {
    _dio = Dio();
    initDio();
    addLogger();
  }

  Dio get instance => _dio;

  void initDio() {
    _dio.options.headers = {
      "Accept": "application/json",
      "Content-Type":"application/json",
      "Accept-Language":"ar",
      "Authorization" : "Bearer 1LaiZzQyWt9VGXNU-FQ-zxR_iKLYyCOoh8cd2TC0ITY"
    };
    _dio.options.baseUrl = ApiUrls.domain;
    _dio.options.connectTimeout = DurationManager.apiTimeout;
    _dio.options.receiveTimeout = DurationManager.apiReceiveTimeout;

  }

  void addFieldToHeader(Map<String, dynamic> data) {
    _dio.options.headers.addAll(data);
  }

  void addTokenToHeader(String userToken) {
    log('save to token');

    _dio.options.headers.addAll({
      'Authorization': 'Bearer $userToken',
    });
  }

  void addLogger() {
    _dio.interceptors.add(PrettyDioLogger(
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
        }));
  }
}
