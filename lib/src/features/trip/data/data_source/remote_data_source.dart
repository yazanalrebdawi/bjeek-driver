import 'package:dartz/dartz.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:network/network/api/api.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network/api/response_and_requests/api_request.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../../../core/utils/prints.dart';
import '../models/accept_request_model.dart';
import '../models/trip_model.dart';
import '../models/trip_details_model.dart';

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

  Future<Either<NetworkExceptions, TripModel?>> getCurrentTrip();

  Future<Either<NetworkExceptions, PaginatedList<TripModel>>> getMyTrips({
    String? keyword,
    int? pageNumber,
    int? pageSize,
  });

  Future<Either<NetworkExceptions, TripDetailsModel>> getTripDetails({
    required String id,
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
    return await callManager.callFor<AcceptRequestModel>(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.respondToRideRequest,
          body: {
            "rideRequestId": rideRequestId,
            "accepted": accepted,
            if (!accepted)
              "rejectionReason": rejectionReason ?? "Driver declined",
          },
          withoutAcceptLanguage: true,
        ),
      ),
      fromJSon: (json) => AcceptRequestModel.fromJson(json),
    );
    // final response = await Dio().post(
    //   ApiUrls.respondToRideRequest,
    //   data: {
    //     "rideRequestId": rideRequestId,
    //     "accepted": accepted,
    //     if (!accepted) "rejectionReason": rejectionReason ?? "Driver declined",
    //   },
    // );
    //
    // if (response.statusCode == 200) {
    //   return Right(AcceptRequestModel.fromJson(response.data['result']));
    // } else {
    //   return Left(
    //     NetworkExceptions.notFound(response.statusMessage ?? "some errors"),
    //   );
    // }
  }

  @override
  Future<Either<NetworkExceptions, TripModel?>> getCurrentTrip() async {
    try {
      final response = await api.get(ApiRequest(url: ApiUrls.getCurrentTrip));

      printBlue(
        '🔄 GetCurrentTrip response - success: ${response.success}, statusCode: ${response.statusCode}',
      );
      printBlue('🔄 GetCurrentTrip response - result: ${response.result}');
      printBlue(
        '🔄 GetCurrentTrip response - result type: ${response.result.runtimeType}',
      );

      if (response.success == true) {
        if (response.result == null) {
          printBlue('ℹ️ No active trip found - result is null');
          return const Right(null);
        }

        if (response.result is String) {
          final resultString = response.result as String;
          if (resultString.isEmpty || resultString.trim().isEmpty) {
            printBlue('ℹ️ No active trip found - result is empty string');
            return const Right(null);
          }
        }

        if (response.result is! Map) {
          printBlue(
            'ℹ️ No active trip found - result is not a Map, type: ${response.result.runtimeType}',
          );
          return const Right(null);
        }

        final resultMap = response.result as Map;

        if (resultMap.isEmpty) {
          printBlue('ℹ️ No active trip found - result is empty map');
          return const Right(null);
        }

        try {
          final resultMapStringDynamic = Map<String, dynamic>.from(resultMap);

          if (resultMapStringDynamic.values.every((v) => v == null)) {
            printBlue(
              'ℹ️ No active trip found - result map contains only null values',
            );
            return const Right(null);
          }
          if (response.result != null) {
            final trip = TripModel.fromJson(response.result);
            printGreen('✅ Active trip found: ${trip.id}');
            return Right(trip);
          }
          return const Right(null);
        } catch (parseError, stackTrace) {
          printRed('❌ Error parsing trip model: $parseError');
          printRed('❌ Stack trace: $stackTrace');
          return const Right(null);
        }
      } else {
        if (response.statusCode == 404 || response.statusCode == 204) {
          printBlue(
            'ℹ️ No active trip found - status code: ${response.statusCode}',
          );
          return const Right(null);
        }
        printRed('❌ Error response: ${response.statusCode}');
        return Left(NetworkExceptions.handleResponse(response));
      }
    } catch (error, stackTrace) {
      printRed('❌ Exception in getCurrentTrip: $error');
      printRed('❌ Stack trace: $stackTrace');

      final errorString = error.toString().toLowerCase();
      if (errorString.contains('404') ||
          errorString.contains('not found') ||
          errorString.contains('no trip') ||
          errorString.contains('204')) {
        printBlue('ℹ️ No active trip found - error indicates no trip: $error');
        return const Right(null);
      }
      return Left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, PaginatedList<TripModel>>> getMyTrips({
    String? keyword,
    int? pageNumber,
    int? pageSize,
  }) async {
    return await callManager.callForPaginatedList<TripModel>(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiUrls.getMyTrips,
          params: {
            if (keyword != null) 'Keyword': keyword,
            if (pageNumber != null) 'PageNumber': pageNumber,
            if (pageSize != null) 'PageSize': pageSize,
          },
        ),
      ),
      fromJson: (json) => TripModel.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, TripDetailsModel>> getTripDetails({
    required String id,
  }) async {
    try {
      final response = await api.get(
        ApiRequest(url: ApiUrls.getTripDetails, params: {'Id': id}),
      );

      printBlue(
        '🔄 GetTripDetails response - success: ${response.success}, statusCode: ${response.statusCode}',
      );
      printBlue('🔄 GetTripDetails response - result: ${response.result}');
      printBlue(
        '🔄 GetTripDetails response - result type: ${response.result.runtimeType}',
      );

      if (response.success == true) {
        if (response.result == null) {
          printRed('❌ Trip details not found - result is null');
          return Left(NetworkExceptions.notFound('Trip details not found'));
        }

        if (response.result is! Map) {
          printRed(
            '❌ Trip details response is not a Map, type: ${response.result.runtimeType}',
          );
          return Left(
            NetworkExceptions.notFound('Invalid trip details response'),
          );
        }

        final resultMap = response.result as Map;

        if (resultMap.isEmpty) {
          printRed('❌ Trip details response is empty');
          return Left(NetworkExceptions.notFound('Trip details not found'));
        }

        try {
          final resultMapStringDynamic = Map<String, dynamic>.from(resultMap);
          final tripDetails = TripDetailsModel.fromJson(resultMapStringDynamic);
          printGreen('✅ Trip details loaded: ${tripDetails.id}');
          return Right(tripDetails);
        } catch (parseError, stackTrace) {
          printRed('❌ Error parsing trip details model: $parseError');
          printRed('❌ Stack trace: $stackTrace');
          return Left(NetworkExceptions.getException(parseError));
        }
      } else {
        if (response.statusCode == 404) {
          printRed('❌ Trip details not found - status code: 404');
          return Left(NetworkExceptions.notFound('Trip details not found'));
        }
        printRed('❌ Error response: ${response.statusCode}');
        return Left(NetworkExceptions.handleResponse(response));
      }
    } catch (error, stackTrace) {
      printRed('❌ Exception in getTripDetails: $error');
      printRed('❌ Stack trace: $stackTrace');
      return Left(NetworkExceptions.getException(error));
    }
  }
}
