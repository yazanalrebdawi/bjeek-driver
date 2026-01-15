import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';

abstract class VehicleStates {}

class InitVehicleState extends VehicleStates{}

class ChangeStepState extends VehicleStates{}




// ------------------- Brands -------------------
class VehicleBrandsLoading extends VehicleStates {}
class VehicleBrandsSuccess extends VehicleStates {
  final List<VehicleBrand> brands;
  VehicleBrandsSuccess(this.brands);
}
class VehicleBrandsError extends VehicleStates {
  final String message;
  VehicleBrandsError(this.message);
}

// ------------------- Models -------------------
class VehicleModelsLoading extends VehicleStates {}
class VehicleModelsSuccess extends VehicleStates {
  final List<VehicleModel> models;
  VehicleModelsSuccess(this.models);
}
class VehicleModelsError extends VehicleStates {
  final String message;
  VehicleModelsError(this.message);
}

// ------------------- Types -------------------
class VehicleTypesLoading extends VehicleStates {}
class VehicleTypesSuccess extends VehicleStates {
  final List<VehicleType> types;
  VehicleTypesSuccess(this.types);
}
class VehicleTypesError extends VehicleStates {
  final String message;
  VehicleTypesError(this.message);
}

// ------------------- Vehicle Creation -------------------
class CreateVehicleLoading extends VehicleStates {}
class CreateVehicleSuccess extends VehicleStates {}
class CreateVehicleError extends VehicleStates {
  final String message;
  CreateVehicleError(this.message);
}