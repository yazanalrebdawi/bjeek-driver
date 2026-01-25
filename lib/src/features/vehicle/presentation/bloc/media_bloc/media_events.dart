import 'package:equatable/equatable.dart';

import '../../../../../core/helpers/maps_helper.dart';

abstract class MediaEvents extends Equatable{}


class UploadVehicleImageEvent extends MediaEvents {
  final VehicleDocumentType type;

  UploadVehicleImageEvent({required this.type});

  @override
  List<Object?> get props => [];
}

class UploadVehicleImagesListEvent extends MediaEvents {


  @override
  List<Object?> get props => [];
}