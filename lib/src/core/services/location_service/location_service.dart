import 'package:geolocator/geolocator.dart';
import '../../domain/models/app_location_model.dart';

abstract class LocationService {
  Stream<AppLocation> trackEverySixMinutes();
  Stream<AppLocation> trackForDriving();
  Future<AppLocation> getCurrentLocation();
}

class GeolocatorLocationService implements LocationService {
  static const _intervalSixMinutes = Duration(minutes: 6);
  static const _intervalThreeSeconds = Duration(seconds: 3);

  @override
  Stream<AppLocation> trackEverySixMinutes() async* {
    await _ensurePermission();
    

    while (true) {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      yield AppLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        timestamp: DateTime.now(),
      );

      await Future.delayed(_intervalSixMinutes);
    }
  }

  @override
  Stream<AppLocation> trackForDriving() async* {
    await _ensurePermission();

   
    while (true) {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      yield AppLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        timestamp: DateTime.now(),
      );

      await Future.delayed(_intervalThreeSeconds);
    }
  }

  @override
  Future<AppLocation> getCurrentLocation() async {
    await _ensurePermission();
    
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    
    return AppLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: DateTime.now(),
    );
  }

  Future<void> _ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('Location services disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied');
    }
  }
}
