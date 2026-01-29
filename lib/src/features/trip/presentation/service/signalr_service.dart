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

class SignalRService  with WidgetsBindingObserver {
  final LocationService locationService;
  HubConnection? _hubConnection;
  StreamSubscription? _locationSubscription;

  String? _accessToken;
  String? _currentTripId;
  Timer? _connectionKeepAliveTimer;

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

  void init() {
    WidgetsBinding.instance.addObserver(this);
    initSignalR();
  }

  Future<void> initSignalR({bool forceReinit = false}) async {
    if (_hubConnection != null && !forceReinit) {
      if (_hubConnection!.state == HubConnectionState.Connected) {
        printGreen('SignalR: Already initialized and connected');
        return;
      }
      if (_hubConnection!.state == HubConnectionState.Disconnected) {
        printBlue('SignalR: Connection exists but disconnected, attempting to reconnect...');
        await startConnection();
        return;
      }
    }

    if (forceReinit && _hubConnection != null) {
      printBlue('SignalR: Force reinitializing - stopping existing connection');
      try {
        await _hubConnection?.stop();
      } catch (e) {
        printWarning('SignalR: Error stopping existing connection: $e');
      }
      _hubConnection = null;
    }

    if (_accessToken == null) {
      _accessToken = await di<AuthLocalDataSource>().getAccessToken();
    }

    printBlue('SignalR: Building new connection...');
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
        .withAutomaticReconnect(retryDelays: [0, 2000, 5000, 10000, 30000, 60000])
        .build();

    // Increased timeouts to handle background state better
    // Server timeout: 5 minutes (allows app to stay in background longer)
    _hubConnection?.serverTimeoutInMilliseconds = 5 * 60 * 1000;
    // Keep-alive interval: 30 seconds (reduces network usage in background)
    _hubConnection?.keepAliveIntervalInMilliseconds = 30000;

    _hubConnection?.onclose(({error}) {
      printRed("SignalR Connection Closed: $error");
      if (_hubConnection?.state == HubConnectionState.Disconnected) {
        printBlue("SignalR: Connection closed, will attempt to reconnect...");
        _reconnectWithDelay();
      }
    });

    _hubConnection?.onreconnecting(({error}) {
      // onreconnecting is called by automatic reconnect mechanism
      // Don't trigger additional reconnection attempts here
      if (error != null) {
        printRed("SignalR Reconnecting due to error: $error");
      } else {
        // Null error usually means automatic reconnect is working (e.g., app in background)
        printBlue("SignalR: Automatic reconnection in progress (app may be in background)");
      }
    });

    _hubConnection?.onreconnected(({connectionId}) {
      printGreen("SignalR Reconnected: $connectionId");
      _setupHandlers();
      _rejoinGroups();
    });

    await startConnection();
    _setupHandlers();
    _startConnectionKeepAlive();
    printGreen('SignalR: Initialization complete');
  }

  void _startConnectionKeepAlive() {
    _connectionKeepAliveTimer?.cancel();
    // Check connection health every 60 seconds (less frequent to save battery in background)
    _connectionKeepAliveTimer = Timer.periodic(Duration(seconds: 60), (timer) async {
      if (_hubConnection == null) return;
      
      final state = _hubConnection!.state;
      
      if (state == HubConnectionState.Disconnected) {
        printBlue('SignalR: Keep-alive check - connection disconnected, reconnecting...');
        await ensureConnected();
      } else if (state == HubConnectionState.Connected) {
        printGreen('SignalR: Keep-alive check - connection healthy');
      } else if (state == HubConnectionState.Reconnecting) {
        printBlue('SignalR: Keep-alive check - already reconnecting, waiting...');
        _reconnectWithDelay();
      }
    });
  }

  void _stopConnectionKeepAlive() {
    _connectionKeepAliveTimer?.cancel();
    _connectionKeepAliveTimer = null;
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
        printBlue("SignalR: Attempting manual reconnection...");
        try {
          await startConnection();
          if (_hubConnection?.state == HubConnectionState.Connected) {
            printGreen("SignalR: Manual reconnection successful");
            _setupHandlers();
            _rejoinGroups();
          } else {
            printWarning("SignalR: Reconnection failed, will retry...");
            _reconnectWithDelay();
          }
        } catch (e) {
          printRed("SignalR: Reconnection error: $e");
          _reconnectWithDelay();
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
    try {
      await _hubConnection!.invoke('JoinTripTracking', args: [tripId]);
      printGreen('SignalR: Joined trip tracking: $tripId');
    } catch (e) {
      printRed('SignalR: Error joining trip tracking: $e');
    }
  }
  Future<void> leaveTripTracking(String tripId) async {
    if (_hubConnection == null || _hubConnection!.state != HubConnectionState.Connected) {
      printRed('SignalR connection is not active');
      return;
    }
    try {
      await _hubConnection!.invoke('LeaveTripTracking', args: [tripId]);
      printGreen('SignalR: Left trip tracking: $tripId');
    } catch (e) {
      printRed('SignalR: Error leaving trip tracking: $e');
    } finally {
      _currentTripId = null;
    }
  }

  void disableRequestListening() {
    _hubConnection?.off("ReceiveNewRequest");
    _hubConnection?.off("RequestCancelled");
    _hubConnection?.off("TripStatusUpdated");
    _hubConnection?.off("TripCompleted");
  }

  Future<void> startConnection() async {
    if (_hubConnection == null) {
      printWarning("SignalR: Cannot start - connection not initialized");
      await initSignalR();
      return;
    }
    
    if (_hubConnection?.state == HubConnectionState.Disconnected) {
      try {
        printBlue("SignalR: Starting connection...");
        await _hubConnection?.stop();
        await _hubConnection?.start();
        printGreen("SignalR: Connected successfully");
      } catch (e) {
        printRed("SignalR Connection Error: $e");
        _reconnectWithDelay();
      }
    } else if (_hubConnection?.state == HubConnectionState.Connected) {
      printGreen("SignalR: Already connected");
    } else {
      printBlue("SignalR: Connection state is ${_hubConnection?.state}, waiting...");
    }
  }

  Future<void> stopConnection() async {
    _stopConnectionKeepAlive();
    disableRequestListening();
    stopLocationUpdates();
    _currentTripId = null;
    if (_hubConnection?.state == HubConnectionState.Connected) {
      await _hubConnection?.stop();
    }
  }

  bool get isConnected => _hubConnection?.state == HubConnectionState.Connected;

  bool get hasConnection => _hubConnection != null;

  HubConnectionState? get connectionState => _hubConnection?.state;

  Future<void> ensureConnected() async {
    if (_hubConnection == null) {
      await initSignalR();
      return;
    }
    
    final state = _hubConnection!.state;
    
    if (state == HubConnectionState.Disconnected) {
      printBlue('SignalR: Connection disconnected, reconnecting...');
      await startConnection();
      _setupHandlers();
      _rejoinGroups();
      _startConnectionKeepAlive();
    } else if (state == HubConnectionState.Connected) {
      printGreen('SignalR: Already connected');
      if (_connectionKeepAliveTimer == null) {
        _startConnectionKeepAlive();
      }
    } else if (state == HubConnectionState.Reconnecting) {
      printBlue('SignalR: Already reconnecting, waiting for automatic reconnect...');
    } else {
      printBlue('SignalR: Connection state is $state, waiting...');
    }
  }

  void startLocationUpdates({String? tripId}) {
    _locationSubscription?.cancel();

     _currentTripId = tripId;



    _locationSubscription = locationService.trackForDriving().listen((location) async {
      // Join trip is done only when request is accepted (in bloc), not on every location update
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

    if (_hubConnection?.state != HubConnectionState.Connected) {
      print("⚠ SignalR not connected, reconnecting...");
      await startConnection();
    }
    printBlue('=========== updating location: lat=$lat, lng=$lng, tripId=$tripId');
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
    WidgetsBinding.instance.removeObserver(this);
    _stopConnectionKeepAlive();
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
    stopConnection();
    _hubConnection?.stop();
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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print("AppLifecycleState: $state");

    if (state == AppLifecycleState.resumed) {
      _reconnectWithDelay();
    } else if (state == AppLifecycleState.paused) {
      _pauseSignalR();
    }
  }
  Future<void> _pauseSignalR() async {
    print("⏸ App in background — stopping SignalR");
    try {
      await _hubConnection?.stop();
    } catch (_) {}
  }

}
