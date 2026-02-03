import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/trip/data/models/trip_model.dart';
import 'package:driver_app/src/features/trip/data/models/trip_details_model.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../domain/repository.dart';
import '../data_source/remote_data_source.dart';
import '../models/accept_request_model.dart';

class TripRepositoryImpl extends TripRepository{

  TripRemoteDataSource tripRemoteDataSource ;

  TripRepositoryImpl({required this.tripRemoteDataSource});

  @override
  Future<Either<NetworkExceptions, Unit>> arriveAtPickupPoint({required String tripId})async {
    return await tripRemoteDataSource.arriveAtPickupPoint(tripId: tripId);
  }

  @override
  Future<Either<NetworkExceptions, Unit>> completeTrip({required String tripId, required String dropOffLatitude, required String dropOffLongitude}) async{
    return await tripRemoteDataSource.completeTrip(tripId: tripId, dropOffLatitude: dropOffLatitude, dropOffLongitude: dropOffLongitude);
  }

  @override
  Future<Either<NetworkExceptions, Unit>> startTrip({required String tripId})async{
    return await tripRemoteDataSource.startTrip(tripId: tripId);
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOnline({
    required double currentLatitude,
    required double currentLongitude,
  }) async {
    return await tripRemoteDataSource.goOnline(
      currentLatitude: currentLatitude,
      currentLongitude: currentLongitude,
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOffline() async {
    return await tripRemoteDataSource.goOffline();
  }

  @override
  Future<Either<NetworkExceptions, Unit>> goOnBreak() async {
    return await tripRemoteDataSource.goOnBreak();
  }

  @override
  Future<Either<NetworkExceptions, AcceptRequestModel>> respondToRideRequest({
    required String rideRequestId,
    required bool accepted,
    String? rejectionReason,
  }) async {
    return await tripRemoteDataSource.respondToRideRequest(
      rideRequestId: rideRequestId,
      accepted: accepted,
      rejectionReason: rejectionReason,
    );
  }

  @override
  Future<Either<NetworkExceptions, PaginatedList<TripModel>>> getMyTrips({
    String? keyword,
    int? pageNumber,
    int? pageSize,
  }) async => await tripRemoteDataSource.getMyTrips(
    keyword: keyword,
    pageSize: pageSize,
    pageNumber: pageNumber,
  );


  @override
  Future<Either<NetworkExceptions, TripModel?>> getCurrentTrip() async {
    return await tripRemoteDataSource.getCurrentTrip();
  }

  @override
  Future<Either<NetworkExceptions, TripDetailsModel>> getTripDetails({
    required String id,
  }) async => await tripRemoteDataSource.getTripDetails(id: id);
}
