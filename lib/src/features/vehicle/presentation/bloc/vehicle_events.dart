import 'package:equatable/equatable.dart';

import '../../data/models/vehicle.dart';

abstract class VehicleEvents extends Equatable {}

class ChangeStepEvent extends VehicleEvents {
  final int index;

  ChangeStepEvent({required this.index});

  @override
  List<Object?> get props => [];
}

class FetchBrandsEvent extends VehicleEvents {
  @override
  List<Object?> get props => [];
}

class FetchModelsEvent extends VehicleEvents {
  final String brandId;

  FetchModelsEvent(this.brandId);

  @override
  List<Object?> get props => [];
}

class FetchTypesEvent extends VehicleEvents {
  @override
  List<Object?> get props => [];
}

class CreateVehicleEvent extends VehicleEvents {
  final Vehicle vehicle;
  CreateVehicleEvent(this.vehicle);

  @override
  List<Object?> get props => [];
}
