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

class StartTripEvent extends TripEvent {
  final String tripId;
  const StartTripEvent({required this.tripId});

  @override
  List<Object?> get props => [tripId];
}

class CompleteTripEvent extends TripEvent {
  final String tripId;
  final String dropOffLatitude;
  final String dropOffLongitude;
  const CompleteTripEvent({
    required this.tripId,
    required this.dropOffLatitude,
    required this.dropOffLongitude,
  });

  @override
  List<Object?> get props => [tripId, dropOffLatitude, dropOffLongitude];
}

class TripCompletedReceivedEvent extends TripEvent {
  final TripPaymentData paymentData;
  const TripCompletedReceivedEvent(this.paymentData);

  @override
  List<Object?> get props => [paymentData];
}

class TripStatusUpdatedReceivedEvent extends TripEvent {
  final TripStatusData tripStatusData;
  const TripStatusUpdatedReceivedEvent(this.tripStatusData);

  @override
  List<Object?> get props => [tripStatusData];
}

class ResetToOnlineEvent extends TripEvent {
  const ResetToOnlineEvent();
}

class GetCurrentTripEvent extends TripEvent {
  const GetCurrentTripEvent();
}

/// Sync TripBloc state from getCurrentDriver response (e.g. when opening app).
/// If isOnline: init SignalR, start location, emit DriverOnline; else emit DriverOffline.
class SyncDriverStatusFromGetCurrentDriverEvent extends TripEvent {
  final bool isOnline;
  const SyncDriverStatusFromGetCurrentDriverEvent({required this.isOnline});

  @override
  List<Object?> get props => [isOnline];
}

class GetMyTripsEvent extends TripEvent {
  final String? keyword;
  final int? pageNumber;
  final int? pageSize;

  GetMyTripsEvent({
    this.keyword,
    this.pageNumber,
    this.pageSize,
  });

  @override
  List<Object?> get props => [];
}

class GetTripDetailsEvent extends TripEvent {
  final String tripId;

  const GetTripDetailsEvent({required this.tripId});

  @override
  List<Object?> get props => [tripId];
}