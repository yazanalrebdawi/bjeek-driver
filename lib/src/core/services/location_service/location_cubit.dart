import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/models/app_location_model.dart';
import 'location_service.dart';

class LocationCubit extends Cubit<AppLocation?> {
  final LocationService service;
  StreamSubscription<AppLocation>? _sub;

  LocationCubit(this.service) : super(null);

  void startTracking() {
    _sub = service.trackEverySixMinutes().listen(emit);
  }

  void stopTracking() {
    _sub?.cancel();
  }

  @override
  Future<void> close() {
    stopTracking();
    return super.close();
  }
}
