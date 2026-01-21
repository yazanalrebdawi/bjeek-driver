import 'dart:io';

import 'package:equatable/equatable.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../data/models/payment_account.dart';
import '../../data/models/vehicle.dart';

abstract class VehicleEvents extends Equatable {}

class ChangeStepEvent extends VehicleEvents {
  final int index;

  ChangeStepEvent({required this.index});

  @override
  List<Object?> get props => [index];
}

class GetAllBrandsEvent extends VehicleEvents {
  @override
  List<Object?> get props => [];
}

class GetAllModelsEvent extends VehicleEvents {
  final String brandId;

  GetAllModelsEvent(this.brandId);

  @override
  List<Object?> get props => [brandId];
}

class GetAllTypesEvent extends VehicleEvents {
  @override
  List<Object?> get props => [];
}

class CreateVehicleEvent extends VehicleEvents {

  @override
  List<Object?> get props => [];
}

class UploadVehicleImageEvent extends VehicleEvents {
  final VehicleDocumentType type;

  UploadVehicleImageEvent({required this.type});

  @override
  List<Object?> get props => [];
}

class GetAllBanksEvent extends VehicleEvents {
  final String? keyword;

  GetAllBanksEvent({this.keyword});

  @override
  List<Object?> get props => [keyword];
}

class CreatePaymentAccountEvent extends VehicleEvents {


  @override
  List<Object?> get props => [];
}


class ResetVehicleEvent extends VehicleEvents {

  @override
  List<Object?> get props => [];
}

class LockStepsEvent extends VehicleEvents {

  @override
  List<Object?> get props => [];
}
