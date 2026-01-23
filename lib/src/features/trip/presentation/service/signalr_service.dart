import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
import 'package:driver_app/src/features/trip/data/models/trip_status_data.dart';
import 'package:signalr_netcore/signalr_client.dart';

String token = '1BCa3e5116zITHhvFuhrgpE_rtzVMEcU1ReXidEIeJ0';

class SignalRService {
  final LocationService locationService;
  HubConnection? _hubConnection;
  StreamSubscription? _locationSubscription;

  final _newRequestController = StreamController<TripRequestModel>.broadcast();
  Stream<TripRequestModel> get onNewRequest => _newRequestController.stream;

  final _requestCancelledController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;

  final _tripCompletedController = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get onTripCompleted => _tripCompletedController.stream;

  final _tripStatusController = StreamController<TripStatusData>.broadcast();
  Stream<TripStatusData> get onTripStatusUpdated => _tripStatusController.stream;

  final String _hubUrl = ApiUrls.hubUrl;

  SignalRService({required this.locationService});

  Future<void> initSignalR() async {
    if (_hubConnection != null) return;
    print('=============== 1 =====================');

    _hubConnection = HubConnectionBuilder()
        .withUrl(
          _hubUrl,
          options: HttpConnectionOptions(accessTokenFactory: () async => token),
        )
        .withAutomaticReconnect()
        .build();
    print('=============== 2 =====================');

    _hubConnection?.onclose(({error}) {
      printRed("SignalR Connection Closed: $error");
    });
    print('=============== 3 =====================');

    _hubConnection?.onreconnecting(({error}) {
      printGreen("SignalR Reconnecting: $error");
    });
    print('=============== 4 =====================');

    _hubConnection?.onreconnected(({connectionId}) {
      printGreen("SignalR Reconnected: $connectionId");
    });
    print('=============== 5 =====================');

    await startConnection();
    print('=============== 6 =====================');
  }

  void enableRequestListening() {
    printBlue("SignalR: Enabling Request Listening");
    _hubConnection?.on("ReceiveNewRequest", (arguments) {
      printGreen('============== ReceiveNewRequest received: $arguments');
      if (arguments != null && arguments.isNotEmpty) {
        try {
          final data = arguments.first;
          if (data is Map<String, dynamic>) {
            final request = TripRequestModel.fromJson(data);
            printGreen(
              '============== TripRequestModel parsed successfully: ${request.rideRequestId}',
            );
            printGreen(
              '============== EncodedPolyline length: ${request.encodedPolyline.length}',
            );
            _newRequestController.add(request);
          } else {
            printRed(
              "Error: ReceiveNewRequest data is not Map<String, dynamic>, type: ${data.runtimeType}",
            );
          }
        } catch (e, stackTrace) {
          printRed("Error parsing ReceiveNewRequest: $e");
          printRed("Stack trace: $stackTrace");
        }
      } else {
        printRed("Error: ReceiveNewRequest arguments are null or empty");
      }
    });

    _hubConnection?.on("RequestCancelled", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        _requestCancelledController.add(arguments.first);
      }
    });

    _hubConnection?.on('TripStatusUpdated', (arguments) {
      printBlue('============== TripStatusUpdated Event Received ======================');
      printBlue('Arguments type: ${arguments.runtimeType}');
      printBlue('Arguments: $arguments');
      
      try {
        Map<String, dynamic>? dataMap;
        
        if (arguments == null) {
          printRed("Error: TripStatusUpdated arguments are null");
          return;
        }
        
        // Handle different argument formats
        if (arguments is List) {
          if (arguments.isEmpty) {
            printRed("Error: TripStatusUpdated arguments list is empty");
            return;
          }
          dynamic firstArg = arguments.first;
          if (firstArg is Map<String, dynamic>) {
            dataMap = firstArg;
          } else if (firstArg is Map) {
            dataMap = Map<String, dynamic>.from(firstArg as Map<dynamic, dynamic>);
          }
        } else if (arguments is Map) {
          // arguments is a Map, convert it
          dataMap = Map<String, dynamic>.from(arguments as Map<dynamic, dynamic>);
        }
        
        if (dataMap != null && dataMap.isNotEmpty) {
          printGreen('Parsed data map: $dataMap');
          final tripStatusData = TripStatusData.fromJson(dataMap);
          printGreen('TripStatusData created: status=${tripStatusData.status}, message=${tripStatusData.message}');

          
          if (!_tripStatusController.isClosed) {
            _tripStatusController.add(tripStatusData);
            printGreen('============== TripStatusData emitted to stream ======================');
          } else {
            printRed("Error: _tripStatusController is closed");
          }
        } else {
          printRed("Error: Could not parse arguments to Map<String, dynamic>");
        }
      } catch (e, stackTrace) {
        printRed("Error parsing TripStatusUpdated: $e");
        printRed("Stack trace: $stackTrace");
      }
    });

    // Set up TripCompleted listener
    completeTrip();
  }

  void completeTrip() {
    _hubConnection?.on("TripCompleted", (arguments) {
      printBlue('============== TripCompleted Event Received ======================');
      printBlue('Arguments type: ${arguments.runtimeType}');
      printBlue('Arguments: $arguments');
      
      try {
        Map<String, dynamic>? dataMap;
        
        if (arguments == null) {
          printRed("Error: TripCompleted arguments are null");
          return;
        }
        
        // Handle different argument formats
        if (arguments is List) {
          if (arguments.isEmpty) {
            printRed("Error: TripCompleted arguments list is empty");
            return;
          }
          dynamic firstArg = arguments.first;
          
          // If first element is a list, get the first item from that list
          if (firstArg is List && firstArg.isNotEmpty) {
            firstArg = firstArg.first;
          }
          
          if (firstArg is Map<String, dynamic>) {
            dataMap = firstArg;
          } else if (firstArg is Map) {
            dataMap = Map<String, dynamic>.from(firstArg as Map<dynamic, dynamic>);
          }
        } else if (arguments is Map) {
          // arguments is a Map, convert it
          dataMap = Map<String, dynamic>.from(arguments as Map<dynamic, dynamic>);
        }
        
        if (dataMap != null && dataMap.isNotEmpty) {
          printGreen('Parsed payment data map: $dataMap');
          
          if (!_tripCompletedController.isClosed) {
            _tripCompletedController.add(dataMap);
            printGreen('============== TripCompleted data emitted to stream ======================');
          } else {
            printRed("Error: _tripCompletedController is closed");
          }
        } else {
          printRed("Error: Could not parse arguments to Map<String, dynamic>");
        }
      } catch (e, stackTrace) {
        printRed("Error parsing TripCompleted: $e");
        printRed("Stack trace: $stackTrace");
      }
    });
  }

  Future<void> joinTripTracking(String tripId) async {
    if (_hubConnection == null || _hubConnection!.connectionId == null) {
      printRed('SignalR connection is not initialized');
      throw StateError('SignalR connection is not initialized');
    }
    await _hubConnection!.invoke('JoinTripTracking', args: [tripId]);
  }

  void disableRequestListening() {
    printBlue("SignalR: Disabling Request Listening");
    _hubConnection?.off("ReceiveNewRequest");
    _hubConnection?.off("RequestCancelled");
    // Note: We don't disable TripStatusUpdated here as it's needed during trip progress
  }

  Future<void> startConnection() async {
    if (_hubConnection?.state == HubConnectionState.Disconnected) {
      try {
        print('=============== 7 =================');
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
    if (_hubConnection?.state == HubConnectionState.Connected) {
      await _hubConnection?.stop();
    }
  }

  void startLocationUpdates({String? tripId}) {
    _locationSubscription?.cancel();
    printBlue("SignalR: Starting Location Updates with tripId: $tripId");

    _locationSubscription = locationService.trackForDriving().listen((
      location,
    ) async {
      if (tripId != null) {
        printBlue(
          '======== Joining trip tracking for tripId: $tripId =================',
        );
        await joinTripTracking(tripId.toString());
      }

      printGreen('========== location is $location');
      if (_hubConnection?.state == HubConnectionState.Connected) {
        printBlue(
          '======== hub connection in location ${location.latitude} , ${location.longitude} =================',
        );
        await _invokeUpdateDriverLocation(
          location.latitude,
          location.longitude,
          tripId,
        );
      }
    });
  }

  void stopLocationUpdates() {
    print("SignalR: Stopping Location Updates");
    _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  Future<void> _invokeUpdateDriverLocation(
    double lat,
    double lng,
    String? tripId,
  ) async {
    printBlue('=============== here invoke update location =================');
    try {
      printBlue(
        "============= data is $lat, $lng, $tripId ====================",
      );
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
    stopLocationUpdates();
  }
}
