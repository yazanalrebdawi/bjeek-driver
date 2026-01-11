import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:driver_app/src/features/trip/domain/driver_availability_usecase.dart';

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
    
    // Subscribe to streams, but signalRService won't emit unless enabled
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
  }

  Future<void> _onGoOnline(GoOnlineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    
    // Ensure SignalR is initialized
    await signalRService.initSignalR();

    final result = await tripUseCase.goOnline();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        // 1. Listen to events
        signalRService.enableRequestListening();
        
        // 2. Start location updates with null tripId (Online but no trip yet)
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
        // Stop listening and updates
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
        // Stop listening and updates
        signalRService.disableRequestListening();
        signalRService.stopLocationUpdates();
        emit(DriverOnBreak());
      },
    );
  }

  void _onStartTripLocationUpdate(StartTripLocationUpdateEvent event, Emitter<TripState> emit) {
    // When driver gets a trip, update the location service with tripId
    signalRService.startLocationUpdates(tripId: event.tripId);
  }

  void _onNewTripRequestReceived(NewTripRequestReceivedEvent event, Emitter<TripState> emit) {
    emit(TripRequestReceived(event.requestData));
  }

  void _onTripRequestCancelled(TripRequestCancelledEvent event, Emitter<TripState> emit) {
    emit(TripCancelled(event.data));
  }

  @override
  Future<void> close() {
    _newRequestSubscription?.cancel();
    _cancelRequestSubscription?.cancel();
    return super.close();
  }
}
