import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/trip/domain/repository.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../data/models/accept_request_model.dart';
import '../data/models/trip_model.dart';
import '../data/models/trip_details_model.dart';

class TripUseCase{

  TripRepository tripRepository;

  TripUseCase({required this.tripRepository});

  Future<Either<NetworkExceptions, Unit>> goOnline({
    required double currentLatitude,
    required double currentLongitude,
  }) => tripRepository.goOnline(
    currentLatitude: currentLatitude,
    currentLongitude: currentLongitude,
  );

  Future<Either<NetworkExceptions, Unit>> goOffline() => tripRepository.goOffline();

  Future<Either<NetworkExceptions, Unit>> goOnBreak() => tripRepository.goOnBreak();

  Future<Either<NetworkExceptions, Unit>> arriveAtPickupPoint({
    required String tripId,
  })=>tripRepository.arriveAtPickupPoint(tripId: tripId);

  Future<Either<NetworkExceptions, Unit>> startTrip({required String tripId})=>
    tripRepository.startTrip(tripId: tripId);

  Future<Either<NetworkExceptions, Unit>> completeTrip({
    required String tripId,
    required String dropOffLatitude,
    required String dropOffLongitude,
  })=>tripRepository.completeTrip(tripId: tripId, dropOffLatitude: dropOffLatitude, dropOffLongitude: dropOffLongitude);

  Future<Either<NetworkExceptions, AcceptRequestModel>> respondToRideRequest({
    required String rideRequestId,
    required bool accepted,
    String? rejectionReason,
  }) => tripRepository.respondToRideRequest(
    rideRequestId: rideRequestId,
    accepted: accepted,
    rejectionReason: rejectionReason,
  );

  Future<Either<NetworkExceptions, TripModel?>> getCurrentTrip() =>
      tripRepository.getCurrentTrip();


  Future<Either<NetworkExceptions, PaginatedList<TripModel>>> getMyTrips({
    String? keyword,
    int? pageNumber,
    int? pageSize,
  })=>tripRepository.getMyTrips(keyword: keyword,pageNumber: pageNumber,pageSize: pageSize);

  Future<Either<NetworkExceptions, TripDetailsModel>> getTripDetails({
    required String id,
  }) => tripRepository.getTripDetails(id: id);
}
