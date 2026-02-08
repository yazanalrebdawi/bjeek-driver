import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
import 'package:driver_app/src/features/trip/data/models/trip_status_data.dart';
import 'package:flutter/material.dart';
import 'package:signalr_netcore/signalr_client.dart';
import '../../../../core/dependency_injection/service_locator.dart';
import '../../../auth/data/data_source/local_data_source.dart';
import '../../../vehicle/data/models/create_vehicle_inspection.dart';
import '../../../vehicle/data/models/vehicle_document_state.dart';
import '../../../vehicle/data/models/vehicle_inception_state.dart';

class SignalRService {
  final LocationService locationService;

  HubConnection? _hubConnection;
  StreamSubscription? _locationSubscription;
  String? _currentTripId;
  String? _accessToken;

  // Lock to prevent parallel initialization race conditions
  Future<void>? _initializingFuture;

  // Final streams to prevent Dead Stream bug
  final _newRequestController = StreamController<TripRequestModel>.broadcast();
  final _requestCancelledController = StreamController<dynamic>.broadcast();
  final _tripCompletedController = StreamController<Map<String, dynamic>>.broadcast();
  final _tripStatusController = StreamController<TripStatusData>.broadcast();

  // Vehicle Inspection Streams
  final _vehicleInspectionController = StreamController<VehicleDriverRequestModel>.broadcast();
  final _vInspectionApprovedController = StreamController<VehicleInceptionState>.broadcast();
  final _vInspectionRejectedController = StreamController<VehicleInceptionState>.broadcast();
  final _vDocRejectedController = StreamController<VehicleDocumentState>.broadcast();
  final _vDocsApprovedController = StreamController<VehicleDocumentState>.broadcast();

  // Public Getters
  Stream<TripRequestModel> get onNewRequest => _newRequestController.stream;
  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;
  Stream<Map<String, dynamic>> get onTripCompleted => _tripCompletedController.stream;
  Stream<TripStatusData> get onTripStatusUpdated => _tripStatusController.stream;

  Stream<VehicleDriverRequestModel> get onVehicleInspectionCreated => _vehicleInspectionController.stream;
  Stream<VehicleInceptionState> get onVehicleInspectionApproved => _vInspectionApprovedController.stream;
  Stream<VehicleInceptionState> get onVehicleInspectionRejected => _vInspectionRejectedController.stream;
  Stream<VehicleDocumentState> get onVehicleDocumentRejected => _vDocRejectedController.stream;
  Stream<VehicleDocumentState> get onVehicleDocumentsApproved => _vDocsApprovedController.stream;

  SignalRService({required this.locationService});

  bool get isConnected => _hubConnection?.state == HubConnectionState.Connected;

  // Initialization & Connection
  Future<void> initSignalR() {
    if (_initializingFuture != null) {
      return _initializingFuture!;
    }
    _initializingFuture = _initInternal();
    return _initializingFuture!.whenComplete(() {
      _initializingFuture = null;
    });
  }

  Future<void> _initInternal() async {
    if (isConnected) return;

    if (_hubConnection != null && _hubConnection!.state != HubConnectionState.Disconnected) {
      await _hubConnection?.stop();
    }

    try {
      _accessToken = await di<AuthLocalDataSource>().getAccessToken();

      _hubConnection = HubConnectionBuilder()
          .withUrl(
            ApiUrls.hubUrl,
            options: HttpConnectionOptions(
              accessTokenFactory: () async {
                _accessToken = await di<AuthLocalDataSource>().getAccessToken();
                return _accessToken ?? '';
              },
              transport: HttpTransportType.WebSockets,
              skipNegotiation: true,
            ),
          )
          .withAutomaticReconnect(
            retryDelays: [2000, 5000, 10000, 30000],
          )
          .build();

      // Increased timeouts for drivers
      _hubConnection?.serverTimeoutInMilliseconds = 120 * 1000;
      _hubConnection?.keepAliveIntervalInMilliseconds = 15 * 1000;

      _setupLifecycleHooks();
      _setupHandlers();

      await _hubConnection!.start();

      // Auto-restore trip tracking if we have an active ID
      if (_currentTripId != null) {
        await joinTripTracking(_currentTripId!);
      }
    } catch (e) {
      _hubConnection = null;
    }
  }

  void _setupLifecycleHooks() {
    _hubConnection?.onreconnected(({connectionId}) {
      _setupHandlers();

      // Re-join the trip group because the server forgets us on reconnect
      if (_currentTripId != null) {
        joinTripTracking(_currentTripId!);
      }
    });

    _hubConnection?.onclose(({error}) {
      // AutomaticReconnect will handle retry, no manual action needed
    });
  }

  // Event Handlers
  void _setupHandlers() {
    _registerHandler("ReceiveNewRequest", (args) {
      final request = TripRequestModel.fromJson(args);
      _newRequestController.add(request);
    });

    _registerHandler("TripStatusUpdated", (args) {
      final data = TripStatusData.fromJson(args);
      _tripStatusController.add(data);
    });

    _registerHandler("TripCompleted", (args) {
      _tripCompletedController.add(args);
    });

    _registerHandler("RequestCancelled", (args) {
      _requestCancelledController.add(args);
    });

    // Vehicle Inspection Events
    _registerHandler("CreateVehicleInspection", (args) {
      _vehicleInspectionController.add(VehicleDriverRequestModel.fromJson(args));
    });

    _registerHandler("VehicleInspectionApproved", (args) {
      _vInspectionApprovedController.add(VehicleInceptionState.fromJson(args));
    });

    _registerHandler("VehicleInspectionRejected", (args) {
      _vInspectionRejectedController.add(VehicleInceptionState.fromJson(args));
    });

    _registerHandler("VehicleDocumentRejected", (args) {
      _vDocRejectedController.add(VehicleDocumentState.fromJson(args));
    });

    _registerHandler("VehicleDocumentsApproved", (args) {
      _vDocsApprovedController.add(VehicleDocumentState.fromJson(args));
    });
  }

  void _registerHandler(String methodName, Function(Map<String, dynamic>) onParsed) {
    _hubConnection?.off(methodName);
    _hubConnection?.on(methodName, (args) {
      try {
        if (args != null && args.isNotEmpty) {
          final data = _parseToMap(args.first);
          if (data != null) {
            onParsed(data);
          }
        }
      } catch (e) {
        // Handle parse error
      }
    });
  }

  // Location Streaming
  void startLocationUpdates({String? tripId}) {
    stopLocationUpdates();
    _currentTripId = tripId;

    _locationSubscription = locationService.trackForDriving().listen((location) {
      _invokeUpdateDriverLocation(
        location.latitude,
        location.longitude,
        _currentTripId,
      );
    });
  }

  Future<void> _invokeUpdateDriverLocation(double lat, double lng, String? tripId) async {
    // Prevent hammering: Skip update if disconnected, let auto-reconnect handle it
    if (!isConnected) return;

    try {
      await _hubConnection?.invoke(
        "UpdateDriverLocation",
        args: [lat.toString(), lng.toString(), tripId ?? 'null'],
      );
    } catch (e) {
      // Silent fail allowed for location updates
    }
  }

  void stopLocationUpdates() {
    _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  // Group Management
  Future<void> joinTripTracking(String tripId) async {
    _currentTripId = tripId;
    await ensureConnected();

    try {
      await _hubConnection!.invoke('JoinTripTracking', args: [tripId]);
    } catch (e) {
      // Handle join error
    }
  }

  Future<void> leaveTripTracking(String tripId) async {
    if (_currentTripId == tripId) {
      _currentTripId = null;
    }

    if (!isConnected) return;

    try {
      await _hubConnection!.invoke('LeaveTripTracking', args: [tripId]);
    } catch (e) {
      // Handle leave error
    }
  }

  // Utilities
  Future<void> ensureConnected() async {
    if (!isConnected) {
      await initSignalR();
    }
  }

  Map<String, dynamic>? _parseToMap(dynamic arg) {
    if (arg is Map<String, dynamic>) return arg;
    if (arg is Map) return Map<String, dynamic>.from(arg);
    return null;
  }

  void enableRequestListening() {
    // Wrapper to maintain API compatibility if needed elsewhere
    // Handlers are setup in _setupHandlers, but we can ensure connection here
    ensureConnected();
  }
  
  void disableRequestListening() {
    // Optional: We can choose to stop listening to requests specifically
    // _hubConnection?.off("ReceiveNewRequest");
  }

  // Dispose
  Future<void> dispose() async {
    stopLocationUpdates();
    await _hubConnection?.stop();
    _hubConnection = null;

    await _newRequestController.close();
    await _requestCancelledController.close();
    await _tripCompletedController.close();
    await _tripStatusController.close();
    await _vehicleInspectionController.close();
    await _vInspectionApprovedController.close();
    await _vInspectionRejectedController.close();
    await _vDocRejectedController.close();
    await _vDocsApprovedController.close();
  }
}