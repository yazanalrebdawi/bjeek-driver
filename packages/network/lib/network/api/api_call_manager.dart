// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:dartz/dartz.dart';
import 'package:netwoek/manager_base.dart';
import 'package:netwoek/network.dart';
import 'package:netwoek/network/api/response_and_requests/api_response.dart';
import '../../network_exception/network_exceptions.dart';

abstract class APICallManager {
  Future<Either<NetworkExceptions, List<T>>> callForListOf<T extends Model>(
      {required Future<ApiResponse> Function() apiMethod,
      required T Function(Map<String, dynamic> fromJSon) fromJSon});

  Future<Either<NetworkExceptions, T>> callFor<T extends Model>(
      {required Future<ApiResponse> Function() apiMethod,
      required T Function(Map<String, dynamic> fromJSon) fromJSon});


  Future<Either<NetworkExceptions, T>> callForPrimitive<T>(
      {required Future<ApiResponse> Function() apiMethod});


  Future<Either<NetworkExceptions, Unit>> callForEmptyResponse({required Future<ApiResponse<dynamic>> Function() apiMethod});
}

class APICallManagerImpl implements APICallManager {
  @override
  Future<Either<NetworkExceptions, T>> callFor<T extends Model>(
      {required Future<ApiResponse> Function() apiMethod,
      required T Function(Map<String, dynamic> fromJSon) fromJSon}) async {
    try {
      final response = await apiMethod();
      if (response.success==true &&  response.result != null) {
        final dynamic rawData = response.result;
        final data = Manager.mapper.mapFromJson<T>(rawData, fromJSon);
        return Right(data);
      } else {
        throw NetworkExceptions.handleResponse(response);
      }
    } catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<T>>> callForListOf<T extends Model>(
      {required Future<ApiResponse> Function() apiMethod,
      required T Function(Map<String, dynamic> fromJSon) fromJSon}) async {
    try {
      final response = await apiMethod();

      if (response.success==true &&
          response.result != null &&
          response.result is List) {
        final dynamic rawData = response.result;
        final data = Manager.mapper.mapFromList<T>(rawData, fromJSon);
        return Right(data);
      } else {
        throw NetworkExceptions.handleResponse(response);
      }
    } catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }



  @override
  Future<Either<NetworkExceptions, T>> callForPrimitive<T>({
    required Future<ApiResponse> Function() apiMethod,
  }) async {
    try {
      final response = await apiMethod();

      if (response.success == true && response.result!=null) {
        return Right(response.result as T);
      } else {
        throw NetworkExceptions.handleResponse(response);
      }
    } catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }


  @override
  Future<Either<NetworkExceptions, Unit>> callForEmptyResponse({required Future<ApiResponse<dynamic>> Function() apiMethod})async {
    try {
      final response = await apiMethod();

      if (response.success == true) {
        return const Right(unit);
      } else {
        throw NetworkExceptions.handleResponse(response);
      }
    } catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }





}
