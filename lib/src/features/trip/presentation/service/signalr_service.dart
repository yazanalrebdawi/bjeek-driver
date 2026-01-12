import 'dart:async';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/services/location_service/location_service.dart';
import 'package:driver_app/src/core/utils/prints.dart';
import 'package:signalr_netcore/signalr_client.dart';

String token = '1LaiZzQyWt9VGXNU-FQ-zxR_iKLYyCOoh8cd2TC0ITY';

class SignalRService {
  final LocationService locationService;
  HubConnection? _hubConnection;
  StreamSubscription? _locationSubscription;
  

  final _newRequestController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onNewRequest => _newRequestController.stream;

  final _requestCancelledController = StreamController<dynamic>.broadcast();
  Stream<dynamic> get onRequestCancelled => _requestCancelledController.stream;


  final String _hubUrl = ApiUrls.hubUrl;

  SignalRService({required this.locationService});

  Future<void> initSignalR() async {
    if (_hubConnection != null) return;
    print('=============== 1 =====================');

    _hubConnection = HubConnectionBuilder()
        .withUrl(_hubUrl , options: HttpConnectionOptions(accessTokenFactory: () async => token))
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
    _hubConnection?.on("RecieveNewRequest", (arguments) {
      printGreen('============== argument enable request $arguments');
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
  
  void startLocationUpdates({int? tripId}) {
    _locationSubscription?.cancel();
    
    printBlue("SignalR: Starting Location Updates with tripId: $tripId");
    
    _locationSubscription = locationService.trackForDriving().listen((location) async  {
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

  Future<void> _invokeUpdateDriverLocation(double lat, double lng, int? tripId) async {
      printBlue('=============== here invoke update location =================');
    try {
      printBlue("============= data is $lat, $lng, $tripId ====================");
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
