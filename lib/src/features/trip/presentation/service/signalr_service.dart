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

  final _newRequestController = StreamController<TripRequestModel>.broadcast();

  Stream<TripRequestModel> get onNewRequest => _newRequestController.stream;

  final _requestCancelledController = StreamController<dynamic>.broadcast();

  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;

  final _tripCompletedController =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get onTripCompleted =>
      _tripCompletedController.stream;

  final _tripStatusController = StreamController<TripStatusData>.broadcast();

  Stream<TripStatusData> get onTripStatusUpdated =>
      _tripStatusController.stream;

  // create vehicle requests

  final _vehicleInspectionController =
      StreamController<VehicleDriverRequestModel>.broadcast();

  Stream<VehicleDriverRequestModel> get onVehicleInspectionCreated =>
      _vehicleInspectionController.stream;

  // vehicle inceptions approved/reject
  final _vehicleInspectionApprovedController =
      StreamController<VehicleInceptionState>.broadcast();

  Stream<VehicleInceptionState> get onVehicleInspectionApproved =>
      _vehicleInspectionApprovedController.stream;

  final _vehicleInspectionRejectedController =
      StreamController<VehicleInceptionState>.broadcast();

  Stream<VehicleInceptionState> get onVehicleInspectionRejected =>
      _vehicleInspectionRejectedController.stream;

  // vehicle document approved / reject

  final _vehicleDocumentRejectedController =
      StreamController<VehicleDocumentState>.broadcast();

  Stream<VehicleDocumentState> get onVehicleDocumentRejected =>
      _vehicleDocumentRejectedController.stream;

  final _vehicleDocumentsApprovedController =
      StreamController<VehicleDocumentState>.broadcast();

  Stream<VehicleDocumentState> get onVehicleDocumentsApproved =>
      _vehicleDocumentsApprovedController.stream;

  final String _hubUrl = ApiUrls.hubUrl;

  SignalRService({required this.locationService});

  Future<void> initSignalR() async {
    if (_hubConnection != null) return;

    // Get access token only if not already initialized
    if (_accessToken == null) {
      _accessToken = await di<AuthLocalDataSource>().getAccessToken();
    }

    print('=============== 1 =====================');

    _hubConnection = HubConnectionBuilder()
        .withUrl(
          _hubUrl,
          options: HttpConnectionOptions(
            accessTokenFactory: () async => _accessToken ?? '',
          ),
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
      printBlue('================ request cancelled =============');
      if (arguments != null && arguments.isNotEmpty) {
        _requestCancelledController.add(arguments.first);
      }
    });

    _hubConnection?.on('TripStatusUpdated', (arguments) {
      printBlue(
        '============== TripStatusUpdated Event Received ======================',
      );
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
            dataMap = Map<String, dynamic>.from(
              firstArg as Map<dynamic, dynamic>,
            );
          }
        } else if (arguments is Map) {
          // arguments is a Map, convert it
          dataMap = Map<String, dynamic>.from(
            arguments as Map<dynamic, dynamic>,
          );
        }

        if (dataMap != null && dataMap.isNotEmpty) {
          printGreen('Parsed data map: $dataMap');

          final tripStatusData = TripStatusData.fromJson(dataMap);
          printGreen('TripStatusData created successfully:');
          printGreen('  - status: ${tripStatusData.status}');
          printGreen('  - message: ${tripStatusData.message}');
          printGreen(
            '  - pickupLocationName: ${tripStatusData.pickupLocationName}',
          );
          printGreen(
            '  - dropoffLocationName: ${tripStatusData.dropoffLocationName}',
          );
          printGreen(
            '  - passengerPhoneNumber: ${tripStatusData.passengerPhoneNumber}',
          );

          if (!_tripStatusController.isClosed) {
            _tripStatusController.add(tripStatusData);
            printGreen(
              '============== ✅ TripStatusData emitted to stream successfully ======================',
            );
          } else {
            printRed(
              "❌ Error: _tripStatusController is closed, cannot emit data",
            );
          }
        } else {
          printRed(
            "❌ Error: Could not parse arguments to Map<String, dynamic>",
          );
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
      printBlue(
        '============== TripCompleted Event Received ======================',
      );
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
            dataMap = Map<String, dynamic>.from(
              firstArg as Map<dynamic, dynamic>,
            );
          }
        } else if (arguments is Map) {
          // arguments is a Map, convert it
          dataMap = Map<String, dynamic>.from(
            arguments as Map<dynamic, dynamic>,
          );
        }

        if (dataMap != null && dataMap.isNotEmpty) {
          printGreen('Parsed payment data map: $dataMap');

          if (!_tripCompletedController.isClosed) {
            _tripCompletedController.add(dataMap);
            printGreen(
              '============== TripCompleted data emitted to stream ======================',
            );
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
    // Note: We keep TripStatusUpdated and TripCompleted listeners active
    // They are needed during trip progress and don't interfere when offline/on break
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

    _vehicleInspectionController.close();
    _vehicleDocumentsApprovedController.close();
    _vehicleDocumentRejectedController.close();
    _vehicleInspectionRejectedController.close();
    _vehicleInspectionApprovedController.close();
  }

  //>>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<

  void enableCreateVehicleInception() {
    _hubConnection?.on("CreateVehicleInspection", (arguments) {
      print("Received CreateVehicleInspection event: $arguments");

      if (arguments != null && arguments.isNotEmpty) {
        try {
          final args = arguments.first as Map<String, dynamic>;
          final data = Map<String, dynamic>.from(args);

          final inspection = VehicleDriverRequestModel.fromJson(data);
          _vehicleInspectionController.add(inspection);

          print("Vehicle inspection added to stream: $inspection");
        } catch (e) {
          print("Error parsing CreateVehicleInspection: $e");
        }
      }
    });
  }

  void enableVehicleApprovedInception() {
    _hubConnection?.on("VehicleInspectionApproved", (arguments) {
      print("Received VehicleInspectionApproved event: $arguments");

      if (arguments != null && arguments.isNotEmpty) {
        try {
          final args = arguments.first as Map<String, dynamic>;
          final data = Map<String, dynamic>.from(args);

          final inspectionApproved = VehicleInceptionState.fromJson(data);

          _vehicleInspectionApprovedController.add(inspectionApproved);

          print(
            "Vehicle inspection approved added to stream: $inspectionApproved",
          );
        } catch (e) {
          print("Error parsing VehicleInspectionApproved: $e");
        }
      }
    });
  }

  void enableVehicleRejectedInception() {
    _hubConnection?.on("VehicleInspectionRejected", (arguments) {
      print("Received VehicleInspectionRejected event: $arguments");

      if (arguments != null && arguments.isNotEmpty) {
        try {
          final args = arguments.first as Map<String, dynamic>;

          final data = Map<String, dynamic>.from(args);

          final rejectedInspection = VehicleInceptionState.fromJson(data);

          _vehicleInspectionRejectedController.add(rejectedInspection);

          print(
            "Vehicle inspection rejected added to stream: $rejectedInspection",
          );
        } catch (e) {
          print("Error parsing VehicleInspectionRejected: $e");
        }
      }
    });
  }

  void enableVehicleDocumentRejected() {
    _hubConnection?.on("VehicleDocumentRejected", (arguments) {
      print("Received VehicleDocumentRejected: $arguments");

      if (arguments != null && arguments.isNotEmpty) {
        try {
          final args = arguments.first as Map<String, dynamic>;

          final data = Map<String, dynamic>.from(args);
          final rejectedDocument = VehicleDocumentState.fromJson(data);

          _vehicleDocumentRejectedController.add(rejectedDocument);

          print("Vehicle document rejected added to stream: $rejectedDocument");
        } catch (e) {
          print("Error parsing VehicleDocumentRejected: $e");
        }
      }
    });
  }

  void enableVehicleDocumentApproved() {
    _hubConnection?.on("VehicleDocumentsApproved", (arguments) {
      print("Received VehicleDocumentsApproved: $arguments");

      if (arguments != null && arguments.isNotEmpty) {
        try {
          final args = arguments.first as Map<String, dynamic>;

          final data = Map<String, dynamic>.from(args);
          final approvedDocument = VehicleDocumentState.fromJson(data);

          _vehicleDocumentsApprovedController.add(approvedDocument);

          print("Vehicle document approved added to stream: $approvedDocument");
        } catch (e) {
          print("Error parsing VehicleDocumentsApproved: $e");
        }
      }
    });
  }
}
