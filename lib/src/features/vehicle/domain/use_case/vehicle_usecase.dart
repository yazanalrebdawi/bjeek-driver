import 'dart:async';
import 'dart:io' show File;
import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/vehicle/domain/repository/vehicle_repository.dart';
import 'package:network/network/api/paginated_api_response.dart';
import '../../../driver/data/models/driver_model.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../data/models/media_model.dart';
import '../../data/models/vehicle.dart';
import '../../data/models/vehicle_document.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';

class VehicleUseCase {
  VehicleRepository vehicleRepository;

  VehicleUseCase({required this.vehicleRepository});

  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands()=>vehicleRepository.getAllBrands();
  Future<Either<NetworkExceptions, List<VehicleModel>>> getAllVehicleModels({required vehicleBrand})=>vehicleRepository.getAllVehicleModels(vehicleBrand: vehicleBrand);
  Future<Either<NetworkExceptions, List<VehicleType>>> getAllVehicleType()=>vehicleRepository.getAllVehicleType();

  Future<Either<NetworkExceptions, Unit>> createVehicle({required Vehicle vehicle})=>vehicleRepository.createVehicle(vehicle: vehicle);

  Future<Either<NetworkExceptions, MediaModel>> uploadImage({
    required File file,
    required String entityName,
  })=>vehicleRepository.uploadImage(file: file, entityName: entityName);


  Future<Either<NetworkExceptions, List<MediaModel>>> uploadListOfMedia({
    required List<File> files,
    required String entityName,
  })=>vehicleRepository.uploadListOfMedia(files: files, entityName: entityName);


  Future<Either<NetworkExceptions, PaginatedList<VehicleDocument>>> getFilteredDocuments({
    required int documentState,
    required String vehicleId,
    required int pageSize,
    required int pageNumber,
    String? keyword,
  })=>vehicleRepository.getFilteredDocuments(documentState: documentState, vehicleId: vehicleId, pageSize: pageSize, pageNumber: pageNumber,keyword: keyword);

  Future<Either<NetworkExceptions, VehicleDocument>> resubmitDocument({
    required int documentType,
    required String vehicleId,
    required String documentUrl,
  })=>vehicleRepository.resubmitDocument(documentType: documentType, vehicleId: vehicleId, documentUrl: documentUrl);

  Future<Either<NetworkExceptions, DriverModel>> getCurrentDriver()=>vehicleRepository.getCurrentDriver();


}