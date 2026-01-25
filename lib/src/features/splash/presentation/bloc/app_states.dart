import 'package:driver_app/src/features/driver/data/models/driver_model.dart';

abstract class AppStates {}


class InitAppState extends AppStates{}


//---------current driver ----------
class LoadingGetCurrentDriver extends AppStates {}
class SuccessGetCurrentDriver extends AppStates {
  DriverModel driverModel;
  int status;

  SuccessGetCurrentDriver({required this.driverModel,required this.status});
}
class ErrorGetCurrentDriver extends AppStates {
  final String message;
  ErrorGetCurrentDriver(this.message);
}
