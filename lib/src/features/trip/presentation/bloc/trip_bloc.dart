import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:equatable/equatable.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../data/models/accept_request_model.dart';
import '../../data/models/trip_request_model.dart';
import '../../data/models/trip_payment_data.dart';
import '../../data/models/trip_status_data.dart';
import '../../data/models/trip_model.dart';
import '../../data/models/trip_details_model.dart';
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

  String? _lastTripId;
  bool _lastKnownDriverOnline = false;

  TripStatusData _createTripStatusDataFromModel(TripModel tripModel) {
    String message = '';
    final status = tripModel.status?.toLowerCase() ?? '';
    if (status.contains('arrived') || status == 'arrivedatpickup') {
      message = 'وصل السائق إلى نقطة الاستلام';
    } else if (status.contains('inprogress') ||
        status.contains('started') ||
        status == 'active') {
      message = 'الرحلة قيد التنفيذ';
    } else if (status == 'requestaccepted') {
      message = 'تم قبول الطلب';
    } else {
      message = 'الرحلة قيد التنفيذ';
    }

    String phoneNumber = '';
    if (tripModel.passengers.isNotEmpty) {
      phoneNumber = '';
    }

    return TripStatusData(
      status: tripModel.status ?? '',
      message: message,
      pickupLocationName: tripModel.pickupLocationName ?? '',
      dropoffLocationName: tripModel.dropOffLocationName ?? '',
      passengerPhoneNumber: phoneNumber,
    );
  }

  TripBloc({
    required this.tripUseCase,
    required this.signalRService,
    required this.locationService,
  }) : super(TripInitial()) {
    _newRequestSubscription = signalRService.onNewRequest.listen((data) {
      add(NewTripRequestReceivedEvent(data));
    });

    _cancelRequestSubscription = signalRService.onRequestCancelled.listen((data) {
      add(TripRequestCancelledEvent(data));
    });

    _tripCompletedSubscription = signalRService.onTripCompleted.listen((data) {
      try {
        final paymentData = TripPaymentData.fromJson(data);
        add(TripCompletedReceivedEvent(paymentData));
      } catch (e) {
        // Handle parsing error
      }
    });

    _tripStatusUpdatedSubscription = signalRService.onTripStatusUpdated.listen((data) {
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
    on<GetCurrentTripEvent>(_onGetCurrentTrip);
    on<SyncDriverStatusFromGetCurrentDriverEvent>(_onSyncDriverStatusFromGetCurrentDriver);
    on<GetMyTripsEvent>(_getMyTrips);
    on<GetTripDetailsEvent>(_getTripDetails);
  }

  Future<void> _onGoOnline(GoOnlineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());

    try {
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

  Future<void> _onSyncDriverStatusFromGetCurrentDriver(
    SyncDriverStatusFromGetCurrentDriverEvent event,
    Emitter<TripState> emit,
  ) async {
    _lastKnownDriverOnline = event.isOnline;
    if (event.isOnline) {
      emit(TripLoading());
      try {
        await signalRService.initSignalR();
        signalRService.enableRequestListening();
        signalRService.startLocationUpdates(tripId: null);
        emit(DriverOnline());
      } catch (e) {
        _lastKnownDriverOnline = false;
        emit(DriverOffline());
      }
    } else {
      signalRService.disableRequestListening();
      signalRService.stopLocationUpdates();
      emit(DriverOffline());
    }
  }

  Future<void> _onGoOffline(GoOfflineEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    final result = await tripUseCase.goOffline();
    result.fold((error) => emit(TripError(message: error.toString())), (_) {
      signalRService.disableRequestListening();
      signalRService.stopLocationUpdates();
      emit(DriverOffline());
    });
  }

  Future<void> _onGoOnBreak(GoOnBreakEvent event, Emitter<TripState> emit) async {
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
    _lastTripId = null;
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
    result.fold((error) => emit(TripError(message: error.toString())), (response) {
      if (event.accepted) {
        _lastTripId = response.id;
        signalRService.joinTripTracking(response.id);
      }
      signalRService.startLocationUpdates(
        tripId: event.accepted ? response.id : null,
      );
      emit(TripRequestResponded(event.accepted, response));
    });
  }

  Future<void> _onArriveAtPickupPoint(
    ArriveAtPickupPointEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.arriveAtPickupPoint(tripId: event.tripId);
    result.fold((error) => emit(TripError(message: error.toString())), (_) {
      _lastTripId = event.tripId;
      emit(ArrivedAtPickupPoint(event.tripId));
    });
  }

  Future<void> _onStartTrip(
    StartTripEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(TripLoading());
    final result = await tripUseCase.startTrip(tripId: event.tripId);
    result.fold((error) => emit(TripError(message: error.toString())), (_) {
      _lastTripId = event.tripId;
      emit(TripStarted(event.tripId));
    });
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
    result.fold((error) => emit(TripError(message: error.toString())), (_) {
      signalRService.leaveTripTracking(event.tripId);
    });
  }

  void _onTripCompletedReceived(
    TripCompletedReceivedEvent event,
    Emitter<TripState> emit,
  ) {
    emit(TripCompleted(event.paymentData));
  }

  TripStatusData? tripStatusData;
  void _onTripStatusUpdatedReceived(
    TripStatusUpdatedReceivedEvent event,
    Emitter<TripState> emit,
  ) {
    final currentState = state;
    tripStatusData = event.tripStatusData;
    emit(TripStatusUpdated(tripStatusData!));

    if (currentState is ArrivedAtPickupPoint) {
      emit(currentState.copyWith(statusData: tripStatusData));
    } else if (currentState is TripStarted) {
      emit(currentState.copyWith(statusData: tripStatusData));
    } else {
      final status = tripStatusData!.status.toLowerCase();
      if (status.contains('arrived') || status == 'arrivedatpickup') {
        emit(
          ArrivedAtPickupPoint(_lastTripId ?? '', statusData: tripStatusData),
        );
      } else if (status.contains('inprogress') || status.contains('started')) {
        emit(TripStarted(_lastTripId ?? '', statusData: tripStatusData));
      } else {
        emit(TripStatusUpdated(tripStatusData!));
      }
    }
  }

  void _onResetToOnline(ResetToOnlineEvent event, Emitter<TripState> emit) {
    _lastTripId = null;
    signalRService.stopLocationUpdates();
    // Do not toggle request listening; service is persistent
    emit(DriverOnline());
  }

  Future<void> _onGetCurrentTrip(
    GetCurrentTripEvent event,
    Emitter<TripState> emit,
  ) async {
    try {
      await signalRService.initSignalR();
      signalRService.enableRequestListening();

      final result = await tripUseCase.getCurrentTrip();

      result.fold(
        (error) {
          emit(_lastKnownDriverOnline ? DriverOnline() : DriverOffline());
        },
        (tripModel) {
          if (tripModel == null) {
            emit(_lastKnownDriverOnline ? DriverOnline() : DriverOffline());
            return;
          }

          _lastTripId = tripModel.id;
          signalRService.startLocationUpdates(tripId: tripModel.id);
          signalRService.joinTripTracking(tripModel.id);

          emit(CurrentTripLoaded(tripModel));

          final statusData = _createTripStatusDataFromModel(tripModel);
          tripStatusData = statusData;
          final status = tripModel.status?.toLowerCase();

          if (status == 'requestaccepted') {
            final acceptRequestModel = AcceptRequestModel(
              driverId: tripModel.driverId,
              rideRequestId: tripModel.rideRequestId.toString(),
              id: tripModel.id,
              encodedPolyline: tripModel.encodedPolyline ?? '',
              encodedDriverPolyline: tripModel.encodedDriverPolyline,
            );
            emit(TripRequestResponded(true, acceptRequestModel));
          } else if (status!.contains('arrived') || status == 'arrivedatpickup') {
            emit(ArrivedAtPickupPoint(tripModel.id, statusData: statusData));
          } else if (status.contains('inprogress') ||
              status.contains('started') ||
              status == 'active') {
            emit(TripStarted(tripModel.id, statusData: statusData));
          } else if (status == 'completed') {
            emit(DriverOnline());
          } else {
            emit(DriverOnline());
          }
        },
      );
    } catch (e) {
      emit(_lastKnownDriverOnline ? DriverOnline() : DriverOffline());
    }
  }

  List<TripModel> tripsList = [];

  Future<void> _getMyTrips(GetMyTripsEvent event, Emitter<TripState> emit) async {
    emit(LoadingGetMyTrips());

    final result = await tripUseCase.getMyTrips(
      keyword: event.keyword,
      pageNumber: event.pageNumber,
      pageSize: event.pageSize,
    );

    result.fold(
      (error) {
        emit(ErrorGetMyTrips(NetworkExceptions.getErrorMessage(error)));
      },
      (trips) {
        tripsList = trips.items;
        emit(SuccessGetMyTrips(trips));
      },
    );
  }

  Future<void> _getTripDetails(
    GetTripDetailsEvent event,
    Emitter<TripState> emit,
  ) async {
    emit(LoadingGetTripDetails());

    final result = await tripUseCase.getTripDetails(id: event.tripId);

    result.fold(
      (error) {
        emit(ErrorGetTripDetails(NetworkExceptions.getErrorMessage(error)));
      },
      (tripDetails) {
        emit(SuccessGetTripDetails(tripDetails));
      },
    );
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