import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:network/network/api/api.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/api/response_and_requests/api_request.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../presentation/service/signalr_service.dart';
import '../models/accept_request_model.dart';
import '../models/trip_model.dart';

abstract class TripRemoteDataSource {
  Future<Either<NetworkExceptions, Unit>> arriveAtPickupPoint({
    required String tripId,
  });

  Future<Either<NetworkExceptions, Unit>> startTrip({required String tripId});

  Future<Either<NetworkExceptions, Unit>> completeTrip({
    required String tripId,
    required String dropOffLatitude,
    required String dropOffLongitude,
  });

  Future<Either<NetworkExceptions, Unit>> goOnline({
    required double currentLatitude,
    required double currentLongitude,
  });

  Future<Either<NetworkExceptions, Unit>> goOffline();

  Future<Either<NetworkExceptions, Unit>> goOnBreak();

  Future<Either<NetworkExceptions, AcceptRequestModel>> respondToRideRequest({
    required String rideRequestId,
    required bool accepted,
    String? rejectionReason,
  });
}

class TripRemoteDataSourceImpl extends TripRemoteDataSource {
  final API api;
  final APICallManager callManager;

  TripRemoteDataSourceImpl({required this.api, required this.callManager});

  @override
  Future<Either<NetworkExceptions, Unit>> arriveAtPickupPoint({
    required String tripId,
  }) async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.arriveAtPickupPoint,
          params: {"tripId": tripId},
        ),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> completeTrip({
    required String tripId,
    required String dropOffLatitude,
    required String dropOffLongitude,
  }) async {
    // return await callManager.callFor<TripModel>(
    //   apiMethod: () => api.post(
    //     ApiRequest(
    //       url: ApiUrls.completeTrip,
    //       body: {
    //         "tripId": tripId,
    //         "dropoffLatitude": dropOffLatitude,
    //         "dropoffLongitude": dropOffLongitude,
    //       },
    //     ),
    //   ),
    //   fromJSon: (json) => TripModel.fromJson(json),
    // );
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.completeTrip,
          body: {
            "tripId": tripId,
            "dropoffLatitude": dropOffLatitude,
            "dropoffLongitude": dropOffLongitude,
          },
        ),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> startTrip({
    required String tripId,
  }) async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(url: ApiUrls.startTrip, params: {"tripId": tripId}),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOnline({
    required double currentLatitude,
    required double currentLongitude,
  }) async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.goOnline,
          body: {
            "currentLatitude": currentLatitude,
            "currentLongitude": currentLongitude,
          },
        ),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOffline() async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(ApiRequest(url: ApiUrls.goOffline)),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOnBreak() async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(ApiRequest(url: ApiUrls.goOnBreak)),
    );
  }

  @override
  Future<Either<NetworkExceptions, AcceptRequestModel>> respondToRideRequest({
    required String rideRequestId,
    required bool accepted,
    String? rejectionReason,
  }) async {
    // return await callManager.callFor<AcceptRequestModel>(
    //   apiMethod: () => api.post(
    //     ApiRequest(
    //       url: ApiUrls.respondToRideRequest,
    //       body: {
    //         "rideRequestId": rideRequestId,
    //         "accepted": accepted,
    //         if (!accepted)
    //           "rejectionReason": rejectionReason ?? "Driver declined",
    //       },
    // ),
    // ),
    //   fromJSon: (json) => AcceptRequestModel.fromJson(json),
    // );
    final headers = {"Authorization": "Bearer $token"};
    final response = await Dio().post(
      ApiUrls.respondToRideRequest,
      options: Options(headers: headers),
      data: {
        "rideRequestId": rideRequestId,
        "accepted": accepted,
        if (!accepted) "rejectionReason": rejectionReason ?? "Driver declined",
      },
    );

    if (response.statusCode == 200) {
      return Right(AcceptRequestModel.fromJson(response.data['result']));
    } else {
      return Left(
        NetworkExceptions.notFound(response.statusMessage ?? "some errors"),
      );
    }
  }
}
