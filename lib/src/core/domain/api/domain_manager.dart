
import 'package:dartz/dartz.dart';
import 'package:network/enums/app_enums.dart';
import 'package:network/exceptions/exceptions.dart';
import 'package:network/extensions/exception_extension.dart';
import 'package:network/failures/failures.dart';
import 'package:network/logger/log.dart';
import 'package:network/manager_base.dart';
import 'package:network/mapper/base_model.dart';
import 'package:network/network/api/api_response.dart';

class RepoDomainCaller {
  Future<Either<Failure, T>> safeCallData<T>(
    Future<T> Function() operation, {
    String? errorLogTag,
    ApiRequestException? exception,
  }) async {
    try {
      final result = await operation();
      return Right(result);
    } on Exception catch (e) {
      Logger.logError(e, errorLogTag ?? "From Domain Operation");
      return Left(e.toFailure());
    } catch (e) {
      Logger.logError(e, errorLogTag ?? "UnknownError");
      return Left(
        (exception ??
                ApiRequestException(
                  code: ExceptionCode.HTTP,
                  message: ExceptionCode.HTTP.extractMessage,
                ))
            .toFailure(),
        // Exception().toFailure()
      );
    }
  }

  ApiResponse checkResponse(ApiResponse response) {
    if (!response.success) {
      throw ApiRequestException(
        message: response.message,
        code: ExceptionCode.UNKNOWN,
      );
    } else {
      return response;
    }
  }

  List<T> checkResponseThenGetListOf<T extends Model>(
    ApiResponse response,
    fromJson,
  ) {
    if (!response.success) {
      throw ApiRequestException(
        message: response.message,
        code: ExceptionCode.UNKNOWN,
      );
    } else {
      final data = Manager.mapper.mapFromList<T>(response.data, fromJson);

      return data;
    }
  }

  T checkResponseThenGetData<T extends Model>(ApiResponse response, fromJson) {
    if (!response.success) {
      throw ApiRequestException(
        message: response.message,
        code: ExceptionCode.UNKNOWN,
      );
    } else {
      final data = Manager.mapper.mapFromJson<T>(response.data, fromJson);

      return data;
    }
  }
}
