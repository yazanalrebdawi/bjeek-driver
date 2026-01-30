import 'dart:io';

import 'package:equatable/equatable.dart';

import '../../../../../core/helpers/maps_helper.dart';
import '../../../data/models/vehicle_document.dart';

abstract class MediaEvents extends Equatable {}


class UploadVehicleImageEvent extends MediaEvents {
  final File file;
  final VehicleDocumentType type;
  bool isRejectedImage;
  String ? vehicleId;

  UploadVehicleImageEvent({required this.type,this.isRejectedImage = false,required this.file, this.vehicleId});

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
  List<Object?> get props => [];

}

class ResubmitDocsEvent extends MediaEvents {
  final String vehicleId;
  final int type;
  final String url;

  ResubmitDocsEvent({required this.vehicleId,required this.type,required this.url});

  @override
  List<Object?> get props => [];

}