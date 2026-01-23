import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:equatable/equatable.dart';

import '../../data/models/accept_request_model.dart';
import '../../data/models/trip_request_model.dart';
import '../../data/models/trip_payment_data.dart';
import '../../data/models/trip_status_data.dart';
import '../../domain/usecase.dart';
import '../../../../core/services/location_service/location_service.dart';
import '../service/signalr_service.dart';

part 'trip_event.dart';
part 'trip_state.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  final TripUseCase tripUseCase;
  final SignalRService signalRService;
  final LocationService locationService;

  StreamSubscription? _newRequestSubscription;
  StreamSubscription? _cancelRequestSubscription;
  StreamSubscription? _tripCompletedSubscription;
  StreamSubscription? _tripStatusUpdatedSubscription;

  TripBloc({
    required this.tripUseCase,
    required this.signalRService,
    required this.locationService,
  }) : super(TripInitial()) {
    _newRequestSubscription = signalRService.onNewRequest.listen((data) {
      add(NewTripRequestReceivedEvent(data));
    });

    _cancelRequestSubscription = signalRService.onRequestCancelled.listen((
      data,
    ) {
      add(TripRequestCancelledEvent(data));
    });

    _tripCompletedSubscription = signalRService.onTripCompleted.listen((data) {
      try {
        final paymentData = TripPaymentData.fromJson(data);
        add(TripCompletedReceivedEvent(paymentData));
      } catch (e) {
        print('Error parsing TripCompleted data: $e');
      }
    });

    _tripStatusUpdatedSubscription = signalRService.onTripStatusUpdated.listen((data) {
      printGreen('TripBloc: Received TripStatusUpdated data - status: ${data.status}, message: ${data.message}');
      add(TripStatusUpdatedReceivedEvent(data));
    });

    on<GoOnlineEvent>(_onGoOnline);
    on<GoOfflineEvent>(_onGoOffline);
    on<GoOnBreakEvent>(_onGoOnBreak);
    on<StartTripLocationUpdateEvent>(_onStartTripLocationUpdate);
    on<NewTripRequestReceivedEvent>(_onNewTripRequestReceived);
    on<TripRequestCancelledEvent>(_onTripRequestCancelled);
    on<RespondToRideRequestEvent>(_onRespondToRideRequest);
    on<ArriveAtPickupPointEvent>(_onArriveAtPickupPoint);
    on<StartTripEvent>(_onStartTrip);
    on<CompleteTripEvent>(_onCompleteTrip);
    on<TripCompletedReceivedEvent>(_onTripCompletedReceived);
    on<TripStatusUpdatedReceivedEvent>(_onTripStatusUpdatedReceived);
    on<ResetToOnlineEvent>(_onResetToOnline);
  }

  Future<void> _onGoOnline(GoOnlineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());

    try {
      // Get current location
      final currentLocation = await locationService.getCurrentLocation();

      await signalRService.initSignalR();

      final result = await tripUseCase.goOnline(
        currentLatitude: currentLocation.latitude,
        currentLongitude: currentLocation.longitude,
      );

      result.fold((error) => emit(TripError(message: error.toString())), (_) {
        signalRService.enableRequestListening();

        signalRService.startLocationUpdates(tripId: null);

        emit(DriverOnline());
      });
    } catch (e) {
      emit(TripError(message: 'Failed to get location: ${e.toString()}'));
    }
  }

  Future<void> _onGoOffline(
    GoOfflineEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.goOffline();
    result.fold((error) => emit(TripError(message: error.toString())), (_) {
      signalRService.disableRequestListening();
      signalRService.stopLocationUpdates();
      emit(DriverOffline());
    });
  }

  Future<void> _onGoOnBreak(
    GoOnBreakEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.goOnBreak();
    result.fold((error) => emit(TripError(message: error.toString())), (_) {
      signalRService.disableRequestListening();
      signalRService.stopLocationUpdates();
      emit(DriverOnBreak());
    });
  }

  void _onStartTripLocationUpdate(
    StartTripLocationUpdateEvent event,
    Emitter<TripState> emit,
  ) {
    signalRService.startLocationUpdates(tripId: event.tripId);
  }

  void _onNewTripRequestReceived(
    NewTripRequestReceivedEvent event,
    Emitter<TripState> emit,
  ) {
    emit(TripRequestReceived(event.requestData));
  }

  void _onTripRequestCancelled(
    TripRequestCancelledEvent event,
    Emitter<TripState> emit,
  ) {
    emit(TripCancelled(event.data));
  }

  Future<void> _onRespondToRideRequest(
    RespondToRideRequestEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.respondToRideRequest(
      rideRequestId: event.rideRequestId,
      accepted: event.accepted,
      rejectionReason: event.rejectionReason,
    );
    result.fold((error) => emit(TripError(message: error.toString())), (
      response,
    ) {
      signalRService.startLocationUpdates(tripId: response.id);
      emit(TripRequestResponded(event.accepted, response));
    });
  }

  Future<void> _onArriveAtPickupPoint(
    ArriveAtPickupPointEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.arriveAtPickupPoint(
      tripId: event.tripId,
    );
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
          printWarning('================== here emitted ==============');
          emit(ArrivedAtPickupPoint(event.tripId));


      },
    );
  }

  Future<void> _onStartTrip(
    StartTripEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.startTrip(tripId: event.tripId);
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) => emit(TripStarted(event.tripId)),
    );
  }

  Future<void> _onCompleteTrip(
    CompleteTripEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.completeTrip(
      tripId: event.tripId,
      dropOffLatitude: event.dropOffLatitude,
      dropOffLongitude: event.dropOffLongitude,
    );
    result.fold(
      (error) => emit(TripError(message: error.toString())),
      (_) {
        // Don't emit TripCompleted here, wait for SignalR event
        // The state will be updated when TripCompletedReceivedEvent is received
      },
    );
  }

  void _onTripCompletedReceived(
    TripCompletedReceivedEvent event,
    Emitter<TripState> emit,
  ) {
    emit(TripCompleted(event.paymentData));
  }

  void _onTripStatusUpdatedReceived(
    TripStatusUpdatedReceivedEvent event,
    Emitter<TripState> emit,
  ) {
    emit(TripStatusUpdated(event.tripStatusData));
  }

  void _onResetToOnline(
    ResetToOnlineEvent event,
    Emitter<TripState> emit,
  ) {
    printBlue('TripBloc: Resetting to online state - clearing all trip data');
    
    // Stop current location updates (with trip-specific tracking)
    signalRService.disableRequestListening();
    signalRService.stopLocationUpdates();
    signalRService.stopLocationUpdates();
    // Re-enable request listening (in case it was disabled)
    signalRService.enableRequestListening();
    
    // Start location updates without trip ID (general tracking)
    signalRService.startLocationUpdates(tripId: null);
    
    printGreen('TripBloc: Reset complete - ready for new requests');
    
    // Emit DriverOnline state
    emit(DriverOnline());
  }

  @override
  Future<void> close() {
    _newRequestSubscription?.cancel();
    _cancelRequestSubscription?.cancel();
    _tripCompletedSubscription?.cancel();
    _tripStatusUpdatedSubscription?.cancel();
    return super.close();
  }
}
