import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:driver_app/src/features/trip/data/models/trip_request_model.dart';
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

  late final accessToken;



  final _newRequestController = StreamController<TripRequestModel>.broadcast();
  Stream<TripRequestModel> get onNewRequest => _newRequestController.stream;

  final _requestCancelledController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;

  // create vehicle requests

  final _vehicleInspectionController = StreamController<VehicleDriverRequestModel>.broadcast();

  Stream<VehicleDriverRequestModel> get onVehicleInspectionCreated => _vehicleInspectionController.stream;

  // vehicle inceptions approved/reject
  final _vehicleInspectionApprovedController = StreamController<VehicleInceptionState>.broadcast();

  Stream<VehicleInceptionState> get onVehicleInspectionApproved => _vehicleInspectionApprovedController.stream;

  final _vehicleInspectionRejectedController = StreamController<VehicleInceptionState>.broadcast();

  Stream<VehicleInceptionState> get onVehicleInspectionRejected => _vehicleInspectionRejectedController.stream;

  // vehicle document approved / reject

  final _vehicleDocumentRejectedController = StreamController<VehicleDocumentState>.broadcast();

  Stream<VehicleDocumentState> get onVehicleDocumentRejected => _vehicleDocumentRejectedController.stream;

  final _vehicleDocumentsApprovedController = StreamController<VehicleDocumentState>.broadcast();

  Stream<VehicleDocumentState> get onVehicleDocumentsApproved => _vehicleDocumentsApprovedController.stream;


  final String _hubUrl = ApiUrls.hubUrl;

  SignalRService({required this.locationService});

  Future<void> initSignalR() async {
    accessToken =await di<AuthLocalDataSource>().getAccessToken();

    if (_hubConnection != null) return;
    print('=============== 1 =====================');

    _hubConnection = HubConnectionBuilder()
        .withUrl(_hubUrl , options: HttpConnectionOptions(accessTokenFactory: () async => accessToken))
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
      printGreen('============== argument enable request $arguments');
      if (arguments != null && arguments.isNotEmpty) {
       printGreen('============== ddddd request $arguments');
        try {
          final data = arguments.first as Map<String, dynamic>;
          final request = TripRequestModel.fromJson(data);
          _newRequestController.add(request);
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

    _locationSubscription = locationService.trackForDriving().listen((location) async  {
      if(tripId != null ){
        printBlue('======== Joining trip tracking for tripId: $tripId =================');
       await joinTripTracking(tripId.toString());
      }

      printGreen('========== location is $location');
       if (_hubConnection?.state == HubConnectionState.Connected) {
         printBlue('======== hub connection in location ${location.latitude} , ${location.longitude} =================');
         await _invokeUpdateDriverLocation(
           location.latitude, 
           location.longitude, 
           tripId
         );
       }
    });
  }

  void stopLocationUpdates() {
    print("SignalR: Stopping Location Updates");
    _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  Future<void> _invokeUpdateDriverLocation(double lat, double lng, String? tripId) async {
      printBlue('=============== here invoke update location =================');
    try {
      printBlue("============= data is $lat, $lng, $tripId ====================");
      await _hubConnection?.invoke(
        "UpdateDriverLocation",
        args: [lat.toString(), lng.toString(), tripId != null ? tripId.toString() : 'null'],
      );

    } catch (e) {
      printRed("Error sending location update: $e");
    }
  }
  
  void dispose() {
    _newRequestController.close();
    _requestCancelledController.close();
    _vehicleInspectionController.close();
    stopLocationUpdates();
  }

  //>>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<

   void enableCreateVehicleInception(){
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


   void enableVehicleApprovedInception(){
     _hubConnection?.on("VehicleInspectionApproved", (arguments) {
       print("Received VehicleInspectionApproved event: $arguments");

       if (arguments != null && arguments.isNotEmpty) {
         try {
           final args = arguments.first as Map<String, dynamic>;
           final data = Map<String, dynamic>.from(args);

           final inspectionApproved = VehicleInceptionState.fromJson(data);

           _vehicleInspectionApprovedController.add(inspectionApproved);

           print("Vehicle inspection approved added to stream: $inspectionApproved");
         } catch (e) {
           print("Error parsing VehicleInspectionApproved: $e");
         }
       }
     });
   }

   void enableVehicleRejectedInception(){
     _hubConnection?.on("VehicleInspectionRejected", (arguments) {
       print("Received VehicleInspectionRejected event: $arguments");

       if (arguments != null && arguments.isNotEmpty) {
         try {
           final args = arguments.first as Map<String, dynamic>;

           final data = Map<String, dynamic>.from(args);

           final rejectedInspection = VehicleInceptionState.fromJson(data);

           _vehicleInspectionRejectedController.add(rejectedInspection);

           print("Vehicle inspection rejected added to stream: $rejectedInspection");
         } catch (e) {
           print("Error parsing VehicleInspectionRejected: $e");
         }
       }
     });

   }

   void enableVehicleDocumentRejected(){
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

  void enableVehicleDocumentApproved(){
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
