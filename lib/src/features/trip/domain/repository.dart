import 'package:dartz/dartz.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../data/models/accept_request_model.dart';
import '../data/models/trip_model.dart';
import '../data/models/trip_details_model.dart';

abstract class TripRepository {
  Future<Either<NetworkExceptions, Unit>> goOnline({
    required double currentLatitude,
    required double currentLongitude,
  });

  Future<Either<NetworkExceptions, Unit>> goOffline();

  Future<Either<NetworkExceptions, Unit>> goOnBreak();

  Future<Either<NetworkExceptions, Unit>> arriveAtPickupPoint({
    required String tripId,
  });

  Future<Either<NetworkExceptions, Unit>> startTrip({required String tripId});

  Future<Either<NetworkExceptions, Unit>> completeTrip({
    required String tripId,
    required String dropOffLatitude,
    required String dropOffLongitude,
  });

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
