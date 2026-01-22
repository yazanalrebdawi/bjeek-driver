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
  const ArrivedAtPickupPoint();
}
