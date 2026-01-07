import 'package:dio/dio.dart';
import '../network/api/response_and_requests/api_response.dart';
import '../network/api/response_and_requests/error_response.dart';

class ApiResponseMapper {

  static ApiResponse<T> fromResponse<T>(
      Response response, {
        T Function(Object?)? fromJsonT,
      }) {
    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    bool success = statusCode >= 200 && statusCode < 300;

    ErrorResponse? error;
    dynamic result;

    if (data is Map<String, dynamic>) {
      if (data['error'] != null) {
        final err = data['error'];

        // If err is a Map (normal API)
        if (err is Map<String, dynamic>) {
          error = ErrorResponse(
            code: err['code'],
            message: err['message'] ?? 'Unknown error',
            details: err['details'],
            data: err['data'],
            validationErrors: err['validationErrors'],
          );

          if (!success && result == null) {
            result = err['message']; // fallback
          }
        }
        // If err is a String (token endpoint)
        else if (err is String) {
          error = ErrorResponse(
            code: null,
            message: data['error_description'] ?? err,
            details: null,
            data: null,
            validationErrors: null,
          );

          if (!success && result == null) {
            result = data['error_description'] ?? err;
          }
        }
      }

      if (data['result'] != null) {
        result = fromJsonT != null ? fromJsonT(data['result']) : data['result'];
      } else if (data['data'] != null) {
        result = fromJsonT != null ? fromJsonT(data['data']) : data['data'];
      }
    } else {
      // data is not a Map
      result = fromJsonT != null ? fromJsonT(data) : data;
    }

    return ApiResponse<T>(
      result: result,
      success: success,
      statusCode: statusCode,
      error: error,
      unAuthorizedRequest: data is Map<String, dynamic> ? data['unAuthorizedRequest'] : null,
      abp: data is Map<String, dynamic> ? data['__abp'] : null,
      targetUrl: data is Map<String, dynamic> ? data['targetUrl'] : null,
    );
  }

/*
  static ApiResponse<T> fromResponse<T>(Response response, {T Function(Object?)? fromJsonT}) {
    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    bool success = statusCode >= 200 && statusCode < 300;

    ErrorResponse? error;
    dynamic result;

    if (data is Map<String, dynamic>) {
      if (data['error'] != null) {
        final err = data['error'];
        error = ErrorResponse(
          code: err['code'],
          message: err['message'] ?? 'Unknown error',
          details: err['details'],
          data: err['data'],
          validationErrors: err['validationErrors'],
        );

        if (!success && result == null) {
          result = err['message']; // أو err['data'] لو حابب
        }
      }

      if (data['result'] != null) {
        result = fromJsonT != null ? fromJsonT(data['result']) : data['result'];
      } else if (data['data'] != null) {
        result = fromJsonT != null ? fromJsonT(data['data']) : data['data'];
      }
    } else {
      result = fromJsonT != null ? fromJsonT(data) : data;
    }

    return ApiResponse<T>(
      result: result,
      success: success,
      statusCode: statusCode,
      error: error,
      unAuthorizedRequest: data is Map<String, dynamic> ? data['unAuthorizedRequest'] : null,
      abp: data is Map<String, dynamic> ? data['__abp'] : null,
      targetUrl: data is Map<String, dynamic> ? data['targetUrl'] : null,
    );
  }
*/


  static Response toDioResponse<T>(ApiResponse<T> apiResponse) {
    final Map<String, dynamic> data = {};

    if (apiResponse.error != null) {
      data['error'] = {
        'code': apiResponse.error!.code,
        'message': apiResponse.error!.message,
        'details': apiResponse.error!.details,
        'data': apiResponse.error!.data,
        'validationErrors': apiResponse.error!.validationErrors,
      };
    }

    if (apiResponse.result != null) {
      data['result'] = apiResponse.result;
    }

    if (apiResponse.unAuthorizedRequest != null) {
      data['unAuthorizedRequest'] = apiResponse.unAuthorizedRequest;
    }
    if (apiResponse.abp != null) {
      data['__abp'] = apiResponse.abp;
    }
    if (apiResponse.targetUrl != null) {
      data['targetUrl'] = apiResponse.targetUrl;
    }

    return Response(
      data: data,
      statusCode: apiResponse.statusCode,
      requestOptions: RequestOptions(
        path: '',
      ),
    );
  }
}




