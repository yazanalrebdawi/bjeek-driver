import 'package:equatable/equatable.dart';

import '../../../../../core/helpers/maps_helper.dart';
import '../../../data/models/vehicle_document.dart';

abstract class MediaEvents extends Equatable {}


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


class GetFilteredDocuments extends MediaEvents {
  final int documentState;
  final String vehicleId;
  final int pageSize;
  final int pageNumber;
  final String? keyword;

  GetFilteredDocuments({required this.documentState,
    required this.vehicleId, this.pageSize = 10, this.pageNumber = 1,
    this.keyword
  });

  @override
  List<Object?> get props => [];
}

class GetRejectedDocuments extends MediaEvents {
  final int documentState;
  final String vehicleId;
  final int pageSize;
  final int pageNumber;
  final String? keyword;

  GetRejectedDocuments({this.documentState=2,
    required this.vehicleId, this.pageSize = 10, this.pageNumber = 1,
    this.keyword
  });

  @override
  List<Object?> get props => [];
}


class AddRejectedDocsEvent extends MediaEvents {
  VehicleDocument newDoc;

  AddRejectedDocsEvent({required this.newDoc});

  @override
  List<Object?> get props => throw UnimplementedError();

}