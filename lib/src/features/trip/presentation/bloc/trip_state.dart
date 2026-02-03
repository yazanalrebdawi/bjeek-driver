part of 'trip_bloc.dart';

abstract class TripState extends Equatable {
  const TripState();
  
  @override
  List<Object?> get props => [];
}

class TripInitial extends TripState {}

class TripLoading extends TripState {}

class DriverOnline extends TripState {}

class DriverOffline extends TripState {}

class DriverOnBreak extends TripState {}

class TripError extends TripState {
  final String message;

  const TripError({required this.message});

  @override
  List<Object> get props => [message];
}

class TripRequestReceived extends TripState {
  final TripRequestModel requestData;
  const TripRequestReceived(this.requestData);
  
  @override
  List<Object?> get props => [requestData];
}

class TripCancelled extends TripState {
  final dynamic data;
  const TripCancelled(this.data);

  @override
  List<Object?> get props => [data];
}

class TripRequestResponded extends TripState {
  final bool accepted;
  final AcceptRequestModel acceptRequestModel;
  const TripRequestResponded(this.accepted , this.acceptRequestModel);

  @override
  List<Object?> get props => [accepted];
}

class ArrivedAtPickupPoint extends TripState {
  final String tripId;
  final TripStatusData? statusData;
  
  const ArrivedAtPickupPoint(this.tripId, {this.statusData});

  ArrivedAtPickupPoint copyWith({TripStatusData? statusData}) {
    return ArrivedAtPickupPoint(tripId, statusData: statusData ?? this.statusData);
  }

  @override
  List<Object?> get props => [tripId, statusData];
}

class TripStarted extends TripState {
  final String tripId;
  final TripStatusData? statusData;
  
  const TripStarted(this.tripId, {this.statusData});

  TripStarted copyWith({TripStatusData? statusData}) {
    return TripStarted(tripId, statusData: statusData ?? this.statusData);
  }

  @override
  List<Object?> get props => [tripId, statusData];
}

class TripCompleted extends TripState {
  final TripPaymentData paymentData;
  const TripCompleted(this.paymentData);

  @override
  List<Object?> get props => [paymentData];
}

class TripStatusUpdated extends TripState {
  final TripStatusData tripStatusData;
  const TripStatusUpdated(this.tripStatusData);

  @override
  List<Object?> get props => [tripStatusData];
}

class CurrentTripLoaded extends TripState {
  final TripModel tripModel;
  const CurrentTripLoaded(this.tripModel);

  @override
  List<Object?> get props => [tripModel];
}

/// ===== Get My Trips =====
class LoadingGetMyTrips extends TripState {}

class SuccessGetMyTrips extends TripState {
  final PaginatedList<TripModel> trips;

  SuccessGetMyTrips(this.trips);
}

class ErrorGetMyTrips extends TripState {
  final String message;

  ErrorGetMyTrips(this.message);
}

/// ===== Get Trip Details =====
class LoadingGetTripDetails extends TripState {}

class SuccessGetTripDetails extends TripState {
  final TripDetailsModel tripDetails;

  SuccessGetTripDetails(this.tripDetails);

  @override
  List<Object?> get props => [tripDetails];
}

class ErrorGetTripDetails extends TripState {
  final String message;

  ErrorGetTripDetails(this.message);

  @override
  List<Object?> get props => [message];
}