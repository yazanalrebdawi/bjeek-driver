import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:signalr_netcore/signalr_client.dart';

class SignalRService {
  final LocationService locationService;
  HubConnection? _hubConnection;
  StreamSubscription? _locationSubscription;
  

  final _newRequestController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onNewRequest => _newRequestController.stream;

  final _requestCancelledController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;


  final String _hubUrl = "${ApiUrls.domain}/signalr-hub"; 

  SignalRService({required this.locationService});

  Future<void> initSignalR() async {
    if (_hubConnection != null) return;

    _hubConnection = HubConnectionBuilder()
        .withUrl(_hubUrl)
        .withAutomaticReconnect()
        .build();

    _hubConnection?.onclose(({error}) {
      printRed("SignalR Connection Closed: $error");
    });


    _hubConnection?.onreconnecting(({error}) {
      printGreen("SignalR Reconnecting: $error");
    });

    _hubConnection?.onreconnected(({connectionId}) {
      printGreen("SignalR Reconnected: $connectionId");
    });

    await startConnection();
  }

  void enableRequestListening() {
    printBlue("SignalR: Enabling Request Listening");
    _hubConnection?.on("RecieveNewRequest", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        _newRequestController.add(arguments.first);
      }
    });

    _hubConnection?.on("RequestCancelled", (arguments) {
      if (arguments != null && arguments.isNotEmpty) {
        _requestCancelledController.add(arguments.first);
      }
    });
  }

  void disableRequestListening() {
    printBlue("SignalR: Disabling Request Listening");
    _hubConnection?.off("RecieveNewRequest");
    _hubConnection?.off("RequestCancelled");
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
    if (_hubConnection?.state == HubConnectionState.Connected) {
      await _hubConnection?.stop();
    }
  }
  
  void startLocationUpdates({int? tripId}) {
    _locationSubscription?.cancel();
    
    print("SignalR: Starting Location Updates with tripId: $tripId");
    
    _locationSubscription = locationService.trackForDriving().listen((location) {
       if (_hubConnection?.state == HubConnectionState.Connected) {
         _invokeUpdateDriverLocation(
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

  Future<void> _invokeUpdateDriverLocation(double lat, double lng, int? tripId) async {
    try {
      await _hubConnection?.invoke(
        "UpdateDriverLocation", 
        args: [lat, lng, ?tripId]
      );
    } catch (e) {
      printRed("Error sending location update: $e");
    }
  }

  Future<void> invoke(String methodName, {List<Object>? args}) async {
    await _hubConnection?.invoke(methodName, args: args);
  }
  
  void dispose() {
    _newRequestController.close();
    _requestCancelledController.close();
    stopLocationUpdates();
  }
}
