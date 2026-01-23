import 'dart:io';

import 'package:equatable/equatable.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../data/models/create_vehicle_inspection.dart';
import '../../data/models/vehicle_document_state.dart';
import '../../data/models/vehicle_inception_state.dart';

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


class VehicleInspectionCreatedEvent extends VehicleEvents {
  final VehicleDriverRequestModel inspection;
  VehicleInspectionCreatedEvent(this.inspection);

  @override
  List<Object?> get props => [inspection];
}

class VehicleInspectionApprovedEvent extends VehicleEvents {
  final VehicleInceptionState inspection;
  VehicleInspectionApprovedEvent(this.inspection);

  @override
  List<Object?> get props => [inspection];
}

class VehicleInspectionRejectedEvent extends VehicleEvents {
  final VehicleInceptionState inspection;
  VehicleInspectionRejectedEvent(this.inspection);

  @override
  List<Object?> get props => [inspection];
}

class VehicleDocumentRejectedEvent extends VehicleEvents {
  final VehicleDocumentState document;
  VehicleDocumentRejectedEvent(this.document);

  @override
  List<Object?> get props => [document];
}

class VehicleDocumentApprovedEvent extends VehicleEvents {
  final VehicleDocumentState document;
  VehicleDocumentApprovedEvent(this.document);

  @override
  List<Object?> get props => [document];
}

class GetCurrentDriverEvent extends VehicleEvents{
  @override
  List<Object?> get props => [];
}

class UploadVehicleImageEvent extends VehicleEvents {
  final VehicleDocumentType type;

  UploadVehicleImageEvent({required this.type});

  @override
  List<Object?> get props => [];
}

class UploadVehicleImagesListEvent extends VehicleEvents {


  @override
  List<Object?> get props => [];
}