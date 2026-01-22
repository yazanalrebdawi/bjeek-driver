import '../../../../core/helpers/maps_helper.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';

abstract class VehicleStates {}

class InitVehicleState extends VehicleStates{}

class ChangeStepState extends VehicleStates{}




// ------------------- Brands -------------------
class LoadingGetAllBrands extends VehicleStates {}
class SuccessGetAllBrands extends VehicleStates {
  final List<VehicleBrand> brands;
  SuccessGetAllBrands(this.brands);
}
class ErrorGetAllBrands extends VehicleStates {
  final String message;
  ErrorGetAllBrands(this.message);
}

// ------------------- Models -------------------
class LoadingGetAllModels extends VehicleStates {}
class SuccessGetAllModels extends VehicleStates {
  final List<VehicleModel> models;
  SuccessGetAllModels(this.models);
}
class ErrorGetAllModels extends VehicleStates {
  final String message;
  ErrorGetAllModels(this.message);
}

// ------------------- Types -------------------
class LoadingGetAllTypes extends VehicleStates {}
class SuccessGetAllTypes extends VehicleStates {
  final List<VehicleType> types;
  SuccessGetAllTypes(this.types);
}
class ErrorGetAllTypes extends VehicleStates {
  final String message;
  ErrorGetAllTypes(this.message);
}

// ------------------- Vehicle Creation -------------------
class LoadingCreateVehicle extends VehicleStates {}
class SuccessCreateVehicle extends VehicleStates {}
class ErrorCreateVehicle extends VehicleStates {
  final String message;
  ErrorCreateVehicle(this.message);
}

//--------------------- Upload Image --------------------

class LoadingUploadImageState extends VehicleStates {
  final VehicleDocumentType type;
  LoadingUploadImageState(this.type);
}

class SuccessUploadImageState extends VehicleStates {
  final VehicleDocumentType type;
  final String url;
  SuccessUploadImageState({required this.type, required this.url});
}

class ErrorUploadImageState extends VehicleStates {
  final VehicleDocumentType type;
  final String message;
  ErrorUploadImageState({required this.type, required this.message});
}

class RefreshImagesState extends VehicleStates {}


//--------------get all banks -------
class LoadingGetAllBanks extends VehicleStates {}

class SuccessGetAllBanks extends VehicleStates {
  final List<BankModel> banks;

  SuccessGetAllBanks(this.banks);
}

class ErrorGetAllBanks extends VehicleStates {
  final String message;

  ErrorGetAllBanks(this.message);
}

//---------payment account----------
class LoadingCreatePaymentAccount extends VehicleStates {}

class SuccessCreatePaymentAccount extends VehicleStates {}

class ErrorCreatePaymentAccount extends VehicleStates {
  final String message;

  ErrorCreatePaymentAccount(this.message);
}

class StepsLockedState extends VehicleStates {

}