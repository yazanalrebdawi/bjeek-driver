import 'package:dartz/dartz.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:netwoek/network/api/api.dart';
import 'package:netwoek/network/api/api_call_manager.dart';
import 'package:netwoek/network/api/response_and_requests/api_request.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

abstract class DriverAvailabilityRemoteDataSource {
  Future<Either<NetworkExceptions, Unit>> goOnline();
  Future<Either<NetworkExceptions, Unit>> goOffline();
  Future<Either<NetworkExceptions, Unit>> goOnBreak();
}

class DriverAvailabilityRemoteDataSourceImpl implements DriverAvailabilityRemoteDataSource {
  final API api;
  final APICallManager callManager;

  DriverAvailabilityRemoteDataSourceImpl({required this.api, required this.callManager});

  @override
  Future<Either<NetworkExceptions, Unit>> goOnline() async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(url: ApiUrls.goOnline),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOffline() async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(url: ApiUrls.goOffline),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOnBreak() async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(url: ApiUrls.goOnBreak),
      ),
    );
  }
}
