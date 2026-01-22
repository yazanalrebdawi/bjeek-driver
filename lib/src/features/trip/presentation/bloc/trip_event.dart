part of 'trip_bloc.dart';

abstract class TripEvent extends Equatable {
  const TripEvent();

  @override
  List<Object?> get props => [];
}

class GoOnlineEvent extends TripEvent {}

class GoOfflineEvent extends TripEvent {}

class GoOnBreakEvent extends TripEvent {}

class StartTripLocationUpdateEvent extends TripEvent {
  final String tripId;
  const StartTripLocationUpdateEvent({required this.tripId});

  @override
  List<Object?> get props => [tripId];
}

class NewTripRequestReceivedEvent extends TripEvent {
  final TripRequestModel requestData;
  const NewTripRequestReceivedEvent(this.requestData);

  @override
  List<Object?> get props => [requestData];
}

class TripRequestCancelledEvent extends TripEvent {
  final dynamic data;
  const TripRequestCancelledEvent(this.data);

  @override
  List<Object?> get props => [data];
}

class RespondToRideRequestEvent extends TripEvent {
  final String rideRequestId;
  final bool accepted;
  final String? rejectionReason;
  const RespondToRideRequestEvent({
    required this.rideRequestId,
    required this.accepted,
    this.rejectionReason,
  });

  @override
  List<Object?> get props => [rideRequestId, accepted, rejectionReason];
}

class ArriveAtPickupPointEvent extends TripEvent {
  final String tripId;
  const ArriveAtPickupPointEvent({required this.tripId});

  @override
  List<Object?> get props => [tripId];
}
