import 'package:equatable/equatable.dart';

import '../../../driver/data/models/driver_model.dart';

abstract class AppEvents extends Equatable{}

class GetCurrentDriverEvent extends AppEvents{
  bool cashNewVales;

  GetCurrentDriverEvent({this.cashNewVales=false});

  @override
  List<Object?> get props => [];
}


class UpdateDriverEvent extends AppEvents {
  final DriverModel ? model;

  UpdateDriverEvent({required this.model});

  @override
  List<Object?> get props => [];
}