import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/trip/data/models/trip_model.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';
import '../../domain/repository.dart';
import '../data_source/remote_data_source.dart';

class TripRepositoryImpl extends TripRepository{

  TripRemoteDataSource tripRemoteDataSource ;

  TripRepositoryImpl(this.tripRemoteDataSource);

  @override
  Future<Either<NetworkExceptions, Unit>> arriveAtPickupPoint({required int tripId})async {
    return await tripRemoteDataSource.arriveAtPickupPoint(tripId: tripId);
  }

  @override
  Future<Either<NetworkExceptions, TripModel>> completeTrip({required int tripId, required num dropOffLatitude, required num dropOffLongitude}) async{
    return await tripRemoteDataSource.completeTrip(tripId: tripId, dropOffLatitude: dropOffLatitude, dropOffLongitude: dropOffLongitude);
  }

  @override
  Future<Either<NetworkExceptions, Unit>> startTrip({required int tripId})async{
    return await tripRemoteDataSource.startTrip(tripId: tripId);
  }

}