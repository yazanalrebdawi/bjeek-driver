import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:network/network_exception/network_exceptions.dart';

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

//---------update driver ----------

class UpdateDriverLoadingState extends AppStates {}

class UpdateDriverSuccessState extends AppStates {
  final DriverModel driver;

  UpdateDriverSuccessState(this.driver);
}

class UpdateDriverErrorState extends AppStates {
  final String error;

  UpdateDriverErrorState(this.error);
}