import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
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
    _hubConnection = HubConnectionBuilder()
        .withUrl(_hubUrl)
        .withAutomaticReconnect()
        .build();

    // _hubConnection?.onclose((error) {
    //   print("SignalR Connection Closed: $error");
    // });
    //
    // _hubConnection?.onreconnecting((error) {
    //   print("SignalR Reconnecting: $error");
    // });
    //
    // _hubConnection?.onreconnected((connectionId) {
    //   print("SignalR Reconnected: $connectionId");
    // });

    _registerListeners();

    await startConnection();
  }

  void _registerListeners() {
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

  Future<void> startConnection() async {
    if (_hubConnection?.state == HubConnectionState.Disconnected) {
      try {
        await _hubConnection?.start();
        print("SignalR Connected");
      } catch (e) {
        print("SignalR Connection Error: $e");
      }
    }
  }

  Future<void> stopConnection() async {
     stopLocationUpdates();
    if (_hubConnection?.state == HubConnectionState.Connected) {
      await _hubConnection?.stop();
    }
  }
  
  void startLocationUpdates({int? tripId}) {
    _locationSubscription?.cancel();
    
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
    _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  Future<void> _invokeUpdateDriverLocation(double lat, double lng, int? tripId) async {
    try {
      await _hubConnection?.invoke(
        "UpdateDriverLocation", 
        args: [lat, lng, tripId ?? -1]
      );
    } catch (e) {
      print("Error sending location update: $e");
    }
  }

  // General invoke method
  Future<void> invoke(String methodName, {List<Object>? args}) async {
    await _hubConnection?.invoke(methodName, args: args);
  }
  
  void dispose() {
    _newRequestController.close();
    _requestCancelledController.close();
    stopLocationUpdates();
  }
}
