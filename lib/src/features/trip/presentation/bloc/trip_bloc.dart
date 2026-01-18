import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../data/models/accept_request_model.dart';
import '../../data/models/trip_request_model.dart';
import '../../domain/usecase.dart';
import '../service/signalr_service.dart';

part 'trip_event.dart';
part 'trip_state.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  final TripUseCase tripUseCase;
  final SignalRService signalRService;
  
  StreamSubscription? _newRequestSubscription;
  StreamSubscription? _cancelRequestSubscription;

  TripBloc({
    required this.tripUseCase,
    required this.signalRService,
  }) : super(TripInitial()) {
    
    _newRequestSubscription = signalRService.onNewRequest.listen((data) {
      add(NewTripRequestReceivedEvent(data));
    });

    _cancelRequestSubscription = signalRService.onRequestCancelled.listen((data) {
      add(TripRequestCancelledEvent(data));
    });

    on<GoOnlineEvent>(_onGoOnline);
    on<GoOfflineEvent>(_onGoOffline);
    on<GoOnBreakEvent>(_onGoOnBreak);
    on<StartTripLocationUpdateEvent>(_onStartTripLocationUpdate);
    on<NewTripRequestReceivedEvent>(_onNewTripRequestReceived);
    on<TripRequestCancelledEvent>(_onTripRequestCancelled);
    on<RespondToRideRequestEvent>(_onRespondToRideRequest);
  }

  Future<void> _onGoOnline(GoOnlineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    
    await signalRService.initSignalR();

    final result = await tripUseCase.goOnline();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        signalRService.enableRequestListening();
        
        signalRService.startLocationUpdates(tripId: null);
        
        emit(DriverOnline());
      },
    );
  }

  Future<void> _onGoOffline(GoOfflineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await tripUseCase.goOffline();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        signalRService.disableRequestListening();
        signalRService.stopLocationUpdates();
        emit(DriverOffline());
      },
    );
  }

  Future<void> _onGoOnBreak(GoOnBreakEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await tripUseCase.goOnBreak();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        signalRService.disableRequestListening();
        signalRService.stopLocationUpdates();
        emit(DriverOnBreak());
      },
    );
  }

  void _onStartTripLocationUpdate(StartTripLocationUpdateEvent event, Emitter<TripState> emit) {
    signalRService.startLocationUpdates(tripId: event.tripId);
  }

  void _onNewTripRequestReceived(NewTripRequestReceivedEvent event, Emitter<TripState> emit) {
    emit(TripRequestReceived(event.requestData));
  }

  void _onTripRequestCancelled(TripRequestCancelledEvent event, Emitter<TripState> emit) {
    emit(TripCancelled(event.data));
  }

  Future<void> _onRespondToRideRequest(RespondToRideRequestEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await tripUseCase.respondToRideRequest(
      rideRequestId: event.rideRequestId,
      accepted: event.accepted,
      rejectionReason: event.rejectionReason,
    );
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (response) {
        signalRService.startLocationUpdates(tripId: response.id);
        emit(TripRequestResponded(event.accepted , response));
      },
    );
  }

  @override
  Future<void> close() {
    _newRequestSubscription?.cancel();
    _cancelRequestSubscription?.cancel();
    return super.close();
  }
}
