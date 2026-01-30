import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:driver_app/src/features/payment/data/models/bank_model.dart';
import 'package:driver_app/src/features/payment/data/models/payment_account.dart';

import 'package:driver_app/src/features/vehicle/data/models/vehicle.dart';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_document.dart';

import 'package:driver_app/src/features/vehicle/data/models/vehicle_manufacturer.dart';

import 'package:driver_app/src/features/vehicle/data/models/vehicle_model.dart';

import 'package:driver_app/src/features/vehicle/data/models/vehicle_type.dart';
import 'package:network/network/api/paginated_api_response.dart';

import 'package:network/network_exception/network_exceptions.dart';

import '../../domain/repository/vehicle_repository.dart';
import '../data_source/remote_data_source.dart';
import '../models/media_model.dart';

class VehicleRepositoryImpl extends VehicleRepository {
  VehicleRemoteDataSource vehicleRemoteDataSource;

  VehicleRepositoryImpl({required this.vehicleRemoteDataSource});

  @override
  Future<Either<NetworkExceptions, Unit>> createVehicle({
    required Vehicle vehicle,
  }) async {
    return await vehicleRemoteDataSource.createVehicle(vehicle: vehicle);
  }

  @override
  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands() async {
    return await vehicleRemoteDataSource.getAllBrands();
  }

  @override
  Future<Either<NetworkExceptions, List<VehicleModel>>> getAllVehicleModels({
    required vehicleBrand,
  }) async {
    return await vehicleRemoteDataSource.getBrandModel(
      vehicleBrand: vehicleBrand,
    );
  }

  @override
  Future<Either<NetworkExceptions, List<VehicleType>>>
  getAllVehicleType() async {
    return await vehicleRemoteDataSource.getAllVehicleType();
  }

  @override
  Future<Either<NetworkExceptions, MediaModel>> uploadImage({
    required File file,
    required String entityName,
  }) async {
    return await vehicleRemoteDataSource.uploadMedia(
      file: file,
      entityName: entityName,
    );
  }

  @override
  Future<Either<NetworkExceptions, DriverModel>> getCurrentDriver() async {
    return await vehicleRemoteDataSource.getCurrentDriver();
  }

  @override
  Future<Either<NetworkExceptions, List<MediaModel>>> uploadListOfMedia({
    required List<File> files,
    required String entityName,
  }) async {
    return await vehicleRemoteDataSource.uploadListOfMedia(
      files: files,
      entityName: entityName,
    );
  }

  @override
  Future<Either<NetworkExceptions, PaginatedList<VehicleDocument>>>
  getFilteredDocuments({
    required int documentState,
    required String vehicleId,
    required int pageSize,
    required int pageNumber,
    String? keyword,
  }) async {
    return await vehicleRemoteDataSource.getFilteredDocuments(
      documentState: documentState,
      vehicleId: vehicleId,
      pageSize: pageSize,
      pageNumber: pageNumber,
      keyword: keyword,
    );
  }

  Future<Either<NetworkExceptions, VehicleDocument>> resubmitDocument({
    required int documentType,
    required String vehicleId,
    required String documentUrl,
  }) async => await vehicleRemoteDataSource.resubmitDocument(
    documentType: documentType,
    vehicleId: vehicleId,
    documentUrl: documentUrl,
  );
}
