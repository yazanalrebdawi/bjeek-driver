import 'dart:async';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/dependency_injection/service_locator.dart';
import 'package:driver_app/src/core/domain/local_data_source/secure_storage_service.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';
import 'package:driver_app/src/features/auth/data/data_source/remote_data_source.dart';
import 'package:driver_app/src/core/routes/routes_config.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import '../durations/duration_manager.dart';

class AppDio {
  late final Dio _dio;

  /// 🔐 refresh control
  bool _isRefreshing = false;
  final List<Completer<Response>> _queue = [];

  AppDio() {
    _dio = Dio();
    _initDio();
    _addLogger();
  }

  Dio get instance => _dio;

  // ================= INIT =================
  void _initDio() {
    _dio.options
      ..baseUrl = ApiUrls.domain
      ..connectTimeout = DurationManager.apiTimeout
      ..receiveTimeout = DurationManager.apiReceiveTimeout
      ..headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Accept-Language': 'ar',
      };

    _dio.interceptors.add(
      InterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  // ================= REQUEST =================
  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await di<AuthLocalDataSource>().getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // optional language removal
    if (options.headers['_removeAcceptLanguage'] == true) {
      options.headers.remove('Accept-Language');
      options.headers.remove('_removeAcceptLanguage');
    }

    handler.next(options);
  }

  // ================= ERROR =================
  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response?.statusCode != 401) {
      return handler.next(error);
    }

    log('🔴 ========== 401 UNAUTHORIZED DETECTED ==========');
    log(
      '🔴 Request: ${error.requestOptions.method} ${error.requestOptions.path}',
    );
    log(
      '🔴 Response: ${error.response?.statusCode} - ${error.response?.statusMessage}',
    );

    final options = error.requestOptions;

    // ❌ never retry twice
    if (_isRetried(options)) {
      log('⚠️ Request already retried, rejecting...');
      return handler.reject(error);
    }

    // ❌ never refresh refresh-token request
    if (_isRefreshRequest(options)) {
      log('⚠️ Refresh token request failed, cannot retry refresh');
      _failAll(error);
      return handler.reject(error);
    }

    // 🟡 if refresh in progress → wait
    if (_isRefreshing) {
      log(
        '🟡 Refresh already in progress, queuing request... (Queue size: ${_queue.length})',
      );
      final completer = Completer<Response>();
      _queue.add(completer);
      return handler.resolve(await completer.future);
    }

    log('🔄 Starting token refresh process...');
    _isRefreshing = true;

    try {
      final refreshToken = await di<SecureStorageService>().read(
        SecureKeys.refreshToken,
      );

      if (refreshToken == null || refreshToken.isEmpty) {
        log('❌ No refresh token found in storage');
        _failAll(error);
        return handler.reject(error);
      }

      log(
        '✅ Refresh token found in storage (${refreshToken.substring(0, 20)}...)',
      );
      log('🔄 Calling refresh token API...');

      final result = await di<AuthRemoteDataSource>().refreshToken(
        refreshToken: refreshToken,
      );

      await result.fold(
        (failure) async {
          log('❌ ========== TOKEN REFRESH FAILED ==========');
          log('❌ Error: $failure');
          log('❌ Error type: ${failure.runtimeType}');
          _failAll(error);
          handler.reject(error);
        },
        (authModel) async {
          log('✅ ========== TOKEN REFRESH SUCCESS ==========');
          log(
            '✅ New access token: ${authModel.accessToken.substring(0, 30)}...',
          );
          log('✅ Token type: ${authModel.tokenType}');
          log('✅ Expires in: ${authModel.expiresIn} seconds');
          log('✅ Saving new token to storage...');

          await di<AuthLocalDataSource>().saveToken(authModel);
          log('✅ Token saved successfully');

          options.headers['Authorization'] = 'Bearer ${authModel.accessToken}';
          options.extra['__retried__'] = true;

          log(
            '🔄 Retrying original request: ${options.method} ${options.path}',
          );
          final response = await _dio.fetch(options);
          log('✅ Original request succeeded after token refresh');

          // 🔁 release queued requests
          if (_queue.isNotEmpty) {
            log('🔄 Releasing ${_queue.length} queued request(s)...');
            for (final completer in _queue) {
              final queuedOptions = options.copyWith();
              queuedOptions.extra['__retried__'] = true;
              queuedOptions.headers['Authorization'] =
                  'Bearer ${authModel.accessToken}';
              completer.complete(await _dio.fetch(queuedOptions));
            }
            log('✅ All queued requests completed');
          }

          _queue.clear();
          _isRefreshing = false;
          log('✅ ========== REFRESH PROCESS COMPLETE ==========');
          handler.resolve(response);
        },
      );
    } catch (e, stackTrace) {
      log('🔥 ========== REFRESH EXCEPTION ==========');
      log('🔥 Exception: $e');
      log('🔥 Stack trace: $stackTrace');
      _failAll(error);
      handler.reject(error);
    }
  }

  // ================= HELPERS =================
  bool _isRetried(RequestOptions options) =>
      options.extra['__retried__'] == true;

  bool _isRefreshRequest(RequestOptions options) =>
      options.path.contains('/connect/token') &&
      options.data is Map &&
      (options.data as Map)['grant_type'] == 'refresh_token';

  void _failAll(DioException error) {
    log('❌ ========== REFRESH TOKEN FAILED - CLEARING SESSION ==========');
    _isRefreshing = false;

    if (_queue.isNotEmpty) {
      log('❌ Failing ${_queue.length} queued request(s)...');
      for (final completer in _queue) {
        completer.completeError(error);
      }
    }

    _queue.clear();
    log('🗑️ Clearing all tokens from storage...');
    di<AuthLocalDataSource>().clearToken();
    log('🚪 Navigating to login page...');

    // Navigate to login page when refresh token fails
    AppRoutes.configs.go(RoutesPath.loginPage);
    log('✅ Navigation to login page completed');
    log('❌ ========== SESSION CLEARED ==========');
  }

  // ================= LOGGER =================
  void _addLogger() {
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
      ),
    );
  }

  // ================= LEGACY METHODS (for backward compatibility) =================
  void addFieldToHeader(Map<String, dynamic> data) {
    _dio.options.headers.addAll(data);
  }

  void addTokenToHeader(String userToken) {
    log('save to token');
    _dio.options.headers.addAll({'Authorization': 'Bearer $userToken'});
  }
}
