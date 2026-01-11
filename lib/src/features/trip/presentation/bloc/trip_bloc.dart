import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:driver_app/src/features/trip/domain/driver_availability_usecase.dart';

import '../service/signalr_service.dart';

part 'trip_event.dart';
part 'trip_state.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  final DriverAvailabilityUseCase driverAvailabilityUseCase;
  final SignalRService signalRService;
  
  StreamSubscription? _newRequestSubscription;
  StreamSubscription? _cancelRequestSubscription;

  TripBloc({
    required this.driverAvailabilityUseCase,
    required this.signalRService,
  }) : super(TripInitial()) {

    _initSignalRListeners();

    on<GoOnlineEvent>(_onGoOnline);
    on<GoOfflineEvent>(_onGoOffline);
    on<GoOnBreakEvent>(_onGoOnBreak);
    on<NewTripRequestReceivedEvent>(_onNewTripRequestReceived);
    on<TripRequestCancelledEvent>(_onTripRequestCancelled);
  }

  void _initSignalRListeners() {
    signalRService.initSignalR();

    _newRequestSubscription = signalRService.onNewRequest.listen((data) {
      add(NewTripRequestReceivedEvent(data));
    });

    _cancelRequestSubscription = signalRService.onRequestCancelled.listen((data) {
      add(TripRequestCancelledEvent(data));
    });
  }

  Future<void> _onGoOnline(GoOnlineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await driverAvailabilityUseCase.goOnline();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        signalRService.startLocationUpdates(tripId: null);
        emit(DriverOnline());
      },
    );
  }

  Future<void> _onGoOffline(GoOfflineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await driverAvailabilityUseCase.goOffline();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        signalRService.stopLocationUpdates();
        emit(DriverOffline());
      },
    );
  }

  Future<void> _onGoOnBreak(GoOnBreakEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await driverAvailabilityUseCase.goOnBreak();
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        signalRService.stopLocationUpdates();
        emit(DriverOnBreak());
      },
    );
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
