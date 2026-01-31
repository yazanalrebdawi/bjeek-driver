import 'package:driver_app/src/features/vehicle/data/models/vehicle_document.dart';

import '../../../../../core/helpers/maps_helper.dart';
import '../../../../payment/data/models/bank_model.dart';
import '../../../data/models/create_vehicle_inspection.dart';
import '../../../data/models/vehicle_document_state.dart';
import '../../../data/models/vehicle_inception_state.dart';
import '../../../data/models/vehicle_manufacturer.dart';
import '../../../data/models/vehicle_model.dart';
import '../../../data/models/vehicle_type.dart';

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
//---------current driver ----------
class LoadingGetCurrentDriver extends VehicleStates {}
class SuccessGetCurrentDriver extends VehicleStates {

}
class ErrorGetCurrentDriver extends VehicleStates {
  final String message;
  ErrorGetCurrentDriver(this.message);
}

class sign extends VehicleStates {

}
//----inception states

class VehicleInspectionCreatedState extends VehicleStates {
  final VehicleDriverRequestModel inspection;
  VehicleInspectionCreatedState(this.inspection);
}

class VehicleInspectionApprovedState extends VehicleStates {
  final VehicleInceptionState inspection;
  VehicleInspectionApprovedState(this.inspection);
}

class VehicleInspectionRejectedState extends VehicleStates {
  final VehicleInceptionState inspection;
  VehicleInspectionRejectedState(this.inspection);
}

//----document states


class VehicleDocumentRejectedState extends VehicleStates {
  final VehicleDocument document;
  VehicleDocumentRejectedState(this.document);
}

class VehicleDocumentApprovedState extends VehicleStates {
  final VehicleDocumentState document;
  VehicleDocumentApprovedState(this.document);
}

class VehicleUpdatedState extends VehicleStates{}

class VehicleDraftRestoredState extends VehicleStates{}

class StepsLockedState extends VehicleStates {

}