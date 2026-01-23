import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/mapper/api_response_mapper.dart';
import 'package:network/network/api/response_and_requests/api_response.dart';

import '../network/api/response_and_requests/error_response.dart';

part 'network_exceptions.freezed.dart';

@freezed
abstract class NetworkExceptions with _$NetworkExceptions implements Exception {
  const factory NetworkExceptions.requestCancelled() = RequestCancelled;
  const factory NetworkExceptions.unauthorizedRequest(String reason) =
      UnauthorizedRequest;
  const factory NetworkExceptions.loggingInRequired() = LoggingInRequired;

  const factory NetworkExceptions.badRequest() = BadRequest;

  const factory NetworkExceptions.notFound(String reason) = NotFound;

  const factory NetworkExceptions.methodNotAllowed() = MethodNotAllowed;

  const factory NetworkExceptions.notAcceptable() = NotAcceptable;
  const factory NetworkExceptions.tooManyRequest(String reason) =
      TooManyRequest;

  const factory NetworkExceptions.requestTimeout() = RequestTimeout;

  const factory NetworkExceptions.sendTimeout() = SendTimeout;

  const factory NetworkExceptions.unprocessableEntity(String reason) =
      UnprocessableEntity;

  const factory NetworkExceptions.conflict() = Conflict;

  const factory NetworkExceptions.internalServerError(String reason) = InternalServerError;

  const factory NetworkExceptions.notImplemented() = NotImplemented;

  const factory NetworkExceptions.serviceUnavailable() = ServiceUnavailable;

  const factory NetworkExceptions.noInternetConnection() = NoInternetConnection;

  const factory NetworkExceptions.formatException() = FormatException;

  const factory NetworkExceptions.unableToProcess() = UnableToProcess;

  const factory NetworkExceptions.defaultError(String error) = DefaultError;

  const factory NetworkExceptions.unexpectedError() = UnexpectedError;

  static List<NetworkExceptions> getAllNetworkExceptions() {
    return [
      const NetworkExceptions.badRequest(),
      const NetworkExceptions.unauthorizedRequest(''),
      const NetworkExceptions.conflict(),
      const NetworkExceptions.defaultError(''),
      const NetworkExceptions.formatException(),
      const NetworkExceptions.internalServerError(''),
      const NetworkExceptions.loggingInRequired(),
      const NetworkExceptions.methodNotAllowed(),
      const NetworkExceptions.noInternetConnection(),
      const NetworkExceptions.notFound(''),
      const NetworkExceptions.notAcceptable(),
      const NetworkExceptions.notImplemented(),
      const NetworkExceptions.requestCancelled(),
      const NetworkExceptions.unprocessableEntity(''),
      const NetworkExceptions.unexpectedError(),
      const NetworkExceptions.unableToProcess(),
      const NetworkExceptions.serviceUnavailable(),
      const NetworkExceptions.sendTimeout(),
      const NetworkExceptions.tooManyRequest(''),
    ];
  }

  static NetworkExceptions handleResponse(ApiResponse? response) {

    final error = response?.error ?? ErrorResponse(code: 0, message: "Unknown error");

    int statusCode = response?.statusCode ?? 0;

    switch (statusCode) {
      case 400:
      case 401:
        return NetworkExceptions.unauthorizedRequest(error.message ?? '');
      case 403:
        return NetworkExceptions.defaultError(error.message ?? 'Forbidden');
      case 404:
        return NetworkExceptions.notFound(error.message ?? '');
      case 405:
        return const NetworkExceptions.methodNotAllowed();
      case 409:
        return const NetworkExceptions.conflict();
      case 408:
        return const NetworkExceptions.requestTimeout();
      case 422:
        return NetworkExceptions.unprocessableEntity(error.message ?? '');
      case 429:
        return NetworkExceptions.tooManyRequest(error.message ?? '');
      case 500:
        return NetworkExceptions.internalServerError(error.message ?? '');
      case 503:
        return const NetworkExceptions.serviceUnavailable();
      default:
        var responseCode = statusCode;
        return NetworkExceptions.defaultError(
          "Received invalid status code: $responseCode",
        );
    }
  }

  static NetworkExceptions getException(error) {
    if (error is NetworkExceptions) {
      return error;
    }
    if (error is Exception) {
      try {
        NetworkExceptions networkExceptions;
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              networkExceptions = const NetworkExceptions.requestCancelled();
              break;
            case DioExceptionType.connectionTimeout:
              networkExceptions = const NetworkExceptions.requestTimeout();
              break;
            case DioExceptionType.unknown:
              networkExceptions =
                  const NetworkExceptions.noInternetConnection();
              break;
            case DioExceptionType.receiveTimeout:
              networkExceptions = const NetworkExceptions.sendTimeout();
              break;
            case DioExceptionType.badResponse:
              final apiResp = error.response != null
                  ? ApiResponseMapper.fromResponse(error.response!)
                  : null;
              networkExceptions = NetworkExceptions.handleResponse(apiResp);
              break;

            case DioExceptionType.sendTimeout:
              networkExceptions = const NetworkExceptions.sendTimeout();
              break;
            case DioExceptionType.connectionError:
              networkExceptions =
                  const NetworkExceptions.noInternetConnection();
              break;
            case DioExceptionType.badCertificate:
              networkExceptions = const NetworkExceptions.methodNotAllowed();
              break;
          }
        } else if (error is SocketException) {
          networkExceptions = const NetworkExceptions.noInternetConnection();
        } else {
          networkExceptions = const NetworkExceptions.unexpectedError();
        }
        return networkExceptions;
      } on FormatException {
        return const NetworkExceptions.formatException();
      } catch (_) {
        return const NetworkExceptions.unexpectedError();
      }
    } else {
      if (error.toString().contains("is not a subtype of")) {
        return const NetworkExceptions.unableToProcess();
      } else {
        return const NetworkExceptions.unexpectedError();
      }
    }
  }

  static String getErrorMessage(NetworkExceptions? networkExceptions) {
    //  return getErrorMessageTr(networkExceptions);
    var errorMessage = "";
    networkExceptions?.whenOrNull(notImplemented: () {
          errorMessage = "Not Implemented";
        }, requestCancelled: () {
          errorMessage = "Request Cancelled";
        }, loggingInRequired: () {
          errorMessage = "Log in First";
        }, internalServerError: (String error) {
          errorMessage = error;
        }, notFound: (String reason) {
          errorMessage = reason;
        }, serviceUnavailable: () {
          errorMessage = "Service unavailable";
        }, methodNotAllowed: () {
          errorMessage = "Method Not Allowed";
        }, badRequest: () {
          errorMessage = "Bad request";
        }, unauthorizedRequest: (String error) {
          errorMessage = error;
        }, unprocessableEntity: (String error) {
          errorMessage = error;
        }, unexpectedError: () {
          errorMessage = "Unexpected error occurred";
        }, requestTimeout: () {
          errorMessage = "Connection request timeout";
        }, noInternetConnection: () {
          errorMessage = "No internet connection";
        }, conflict: () {
          errorMessage = "Error due to a conflict";
        }, sendTimeout: () {
          errorMessage = "Send timeout in connection with API server";
        }, unableToProcess: () {
          errorMessage = "Unable to process the data";
        }, defaultError: (String error) {
          errorMessage = error;
        }, formatException: () {
          errorMessage = "Unexpected error occurred";
        }, notAcceptable: () {
          errorMessage = "Not acceptable";
        }, tooManyRequest: (String error) {
          errorMessage = error;
        }) ??
        '';
    return errorMessage;
  }
}
