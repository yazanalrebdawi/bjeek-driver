import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
import 'package:driver_app/src/features/trip/data/models/trip_status_data.dart';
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

  String? _accessToken;
  String? _currentTripId; // Track current trip ID for re-joining on reconnect

  final _newRequestController = StreamController<TripRequestModel>.broadcast();
  Stream<TripRequestModel> get onNewRequest => _newRequestController.stream;

  final _requestCancelledController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;

  final _tripCompletedController = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get onTripCompleted => _tripCompletedController.stream;

  final _tripStatusController = StreamController<TripStatusData>.broadcast();
  Stream<TripStatusData> get onTripStatusUpdated => _tripStatusController.stream;

  final _vehicleInspectionController = StreamController<VehicleDriverRequestModel>.broadcast();
  Stream<VehicleDriverRequestModel> get onVehicleInspectionCreated => _vehicleInspectionController.stream;

  final _vehicleInspectionApprovedController = StreamController<VehicleInceptionState>.broadcast();
  Stream<VehicleInceptionState> get onVehicleInspectionApproved => _vehicleInspectionApprovedController.stream;

  final _vehicleInspectionRejectedController = StreamController<VehicleInceptionState>.broadcast();
  Stream<VehicleInceptionState> get onVehicleInspectionRejected => _vehicleInspectionRejectedController.stream;

  final _vehicleDocumentRejectedController = StreamController<VehicleDocumentState>.broadcast();
  Stream<VehicleDocumentState> get onVehicleDocumentRejected => _vehicleDocumentRejectedController.stream;

  final _vehicleDocumentsApprovedController = StreamController<VehicleDocumentState>.broadcast();
  Stream<VehicleDocumentState> get onVehicleDocumentsApproved => _vehicleDocumentsApprovedController.stream;

  final String _hubUrl = ApiUrls.hubUrl;

  SignalRService({required this.locationService});

  Future<void> initSignalR() async {
    if (_hubConnection != null) return;

    if (_accessToken == null) {
      _accessToken = await di<AuthLocalDataSource>().getAccessToken();
    }

    _hubConnection = HubConnectionBuilder()
        .withUrl(
      _hubUrl,
      options: HttpConnectionOptions(
        accessTokenFactory: () async {
          _accessToken = await di<AuthLocalDataSource>().getAccessToken();
          return _accessToken ?? '';
        },
      ),
    )
        .withAutomaticReconnect(retryDelays: [0, 2000, 5000, 10000, 30000])
        .build();

    _hubConnection?.serverTimeoutInMilliseconds = 60 * 1000;
    _hubConnection?.keepAliveIntervalInMilliseconds = 15000;

    _hubConnection?.onclose(({error}) {
      printRed("SignalR Connection Closed: $error");
      if (_hubConnection?.state == HubConnectionState.Disconnected) {
        _reconnectWithDelay();
      }
    });

    _hubConnection?.onreconnecting(({error}) {
      printGreen("SignalR Reconnecting: $error");
    });

    _hubConnection?.onreconnected(({connectionId}) {
      printGreen("SignalR Reconnected: $connectionId");
      _setupHandlers();
      _rejoinGroups();
    });

    await startConnection();
    _setupHandlers();
  }

  void _setupHandlers() {
    enableRequestListening();
    enableCreateVehicleInception();
    enableVehicleApprovedInception();
    enableVehicleRejectedInception();
    enableVehicleDocumentRejected();
    enableVehicleDocumentApproved();
  }

  Future<void> _rejoinGroups() async {
    if (_currentTripId != null) {
      printBlue("Re-joining trip tracking for: $_currentTripId");
      try {
        await joinTripTracking(_currentTripId!);
      } catch (e) {
        printRed("Failed to re-join trip tracking: $e");
      }
    }
  }

  void _reconnectWithDelay() {
    Future.delayed(Duration(seconds: 5), () async {
      if (_hubConnection?.state == HubConnectionState.Disconnected) {
        printBlue("Attempting manual reconnection...");
        await startConnection();
        if (_hubConnection?.state == HubConnectionState.Connected) {
          _setupHandlers();
          _rejoinGroups();
        }
      }
    });
  }

  void enableRequestListening() {
    printBlue("SignalR: Enabling Request Listening");

    _hubConnection?.off("ReceiveNewRequest");
    _hubConnection?.off("RequestCancelled");
    _hubConnection?.off("TripStatusUpdated");
    _hubConnection?.off("TripCompleted");

    _hubConnection?.on("ReceiveNewRequest", (arguments) {
      printGreen('============== ReceiveNewRequest received: $arguments');
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = arguments.first;
          if (data is Map<String, dynamic>) {
            final request = TripRequestModel.fromJson(data);
            _newRequestController.add(request);
          }
        } catch (e) {
          printRed("Error parsing ReceiveNewRequest: $e");
        }
      }
    });

    _hubConnection?.on("RequestCancelled", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        _requestCancelledController.add(arguments.first);
      }
    });

    _hubConnection?.on('TripStatusUpdated', (arguments) {
      try {
        if (arguments != null && arguments.isNotEmpty) {
          final dataMap = _parseToMap(arguments.first);
          if (dataMap != null) {
            final tripStatusData = TripStatusData.fromJson(dataMap);
            if (!_tripStatusController.isClosed) {
              _tripStatusController.add(tripStatusData);
            }
          }
        }
      } catch (e) {
        printRed("Error parsing TripStatusUpdated: $e");
      }
    });

    _hubConnection?.on("TripCompleted", (arguments) {
      try {
        if (arguments != null && arguments.isNotEmpty) {
          final dataMap = _parseToMap(arguments.first);
          if (dataMap != null && !_tripCompletedController.isClosed) {
            _tripCompletedController.add(dataMap);
          }
        }
      } catch (e) {
        printRed("Error parsing TripCompleted: $e");
      }
    });
  }

  Map<String, dynamic>? _parseToMap(dynamic arg) {
    if (arg is Map<String, dynamic>) return arg;
    if (arg is Map) return Map<String, dynamic>.from(arg);
    return null;
  }

  Future<void> joinTripTracking(String tripId) async {
    _currentTripId = tripId;
    if (_hubConnection == null || _hubConnection!.state != HubConnectionState.Connected) {
      printRed('SignalR connection is not active');
      return;
    }
    await _hubConnection!.invoke('JoinTripTracking', args: [tripId]);
  }

  void disableRequestListening() {
    _hubConnection?.off("ReceiveNewRequest");
    _hubConnection?.off("RequestCancelled");
    _hubConnection?.off("TripStatusUpdated");
    _hubConnection?.off("TripCompleted");
  }

  Future<void> startConnection() async {
    if (_hubConnection?.state == HubConnectionState.Disconnected) {
      try {
        await _hubConnection?.start();
        printGreen("SignalR Connected");
      } catch (e) {
        printRed("SignalR Connection Error: $e");
      }
    }
  }

  Future<void> stopConnection() async {
    disableRequestListening();
    stopLocationUpdates();
    _currentTripId = null;
    if (_hubConnection?.state == HubConnectionState.Connected) {
      await _hubConnection?.stop();
    }
  }

  void startLocationUpdates({String? tripId}) {
    _locationSubscription?.cancel();
    if (tripId != null) _currentTripId = tripId;

    _locationSubscription = locationService.trackForDriving().listen((location) async {
      if (_currentTripId != null && _hubConnection?.state == HubConnectionState.Connected) {
        await joinTripTracking(_currentTripId!);
      }

      if (_hubConnection?.state == HubConnectionState.Connected) {
        await _invokeUpdateDriverLocation(
          location.latitude,
          location.longitude,
          _currentTripId,
        );
      }
    });
  }

  void stopLocationUpdates() {
    _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  Future<void> _invokeUpdateDriverLocation(double lat, double lng, String? tripId) async {
    try {
      await _hubConnection?.invoke(
        "UpdateDriverLocation",
        args: [
          lat.toString(),
          lng.toString(),
          tripId != null ? tripId.toString() : 'null',
        ],
      );
    } catch (e) {
      printRed("Error sending location update: $e");
    }
  }

  void dispose() {
    _newRequestController.close();
    _requestCancelledController.close();
    _tripCompletedController.close();
    _tripStatusController.close();
    _vehicleInspectionController.close();
    _vehicleDocumentsApprovedController.close();
    _vehicleDocumentRejectedController.close();
    _vehicleInspectionRejectedController.close();
    _vehicleInspectionApprovedController.close();
    stopLocationUpdates();
  }

  void enableCreateVehicleInception() {
    _hubConnection?.off("CreateVehicleInspection");
    _hubConnection?.on("CreateVehicleInspection", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = _parseToMap(arguments.first);
          if (data != null) {
            _vehicleInspectionController.add(VehicleDriverRequestModel.fromJson(data));
          }
        } catch (e) { print("Error: $e"); }
      }
    });
  }

  void enableVehicleApprovedInception() {
    _hubConnection?.off("VehicleInspectionApproved");
    _hubConnection?.on("VehicleInspectionApproved", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = _parseToMap(arguments.first);
          if (data != null) {
            _vehicleInspectionApprovedController.add(VehicleInceptionState.fromJson(data));
          }
        } catch (e) { print("Error: $e"); }
      }
    });
  }

  void enableVehicleRejectedInception() {
    _hubConnection?.off("VehicleInspectionRejected");
    _hubConnection?.on("VehicleInspectionRejected", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = _parseToMap(arguments.first);
          if (data != null) {
            _vehicleInspectionRejectedController.add(VehicleInceptionState.fromJson(data));
          }
        } catch (e) { print("Error: $e"); }
      }
    });
  }

  void enableVehicleDocumentRejected() {
    _hubConnection?.off("VehicleDocumentRejected");
    _hubConnection?.on("VehicleDocumentRejected", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = _parseToMap(arguments.first);
          if (data != null) {
            _vehicleDocumentRejectedController.add(VehicleDocumentState.fromJson(data));
          }
        } catch (e) { print("Error: $e"); }
      }
    });
  }

  void enableVehicleDocumentApproved() {
    _hubConnection?.off("VehicleDocumentsApproved");
    _hubConnection?.on("VehicleDocumentsApproved", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = _parseToMap(arguments.first);
          if (data != null) {
            _vehicleDocumentsApprovedController.add(VehicleDocumentState.fromJson(data));
          }
        } catch (e) { print("Error: $e"); }
      }
    });
  }
}
