import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../../driver/data/models/driver_model.dart';
import '../../../payment/data/models/bank_model.dart';
import '../../data/models/media_model.dart';
import '../../../payment/data/models/payment_account.dart';
import '../../data/models/vehicle.dart';
import '../../data/models/vehicle_document.dart';
import '../../data/models/vehicle_manufacturer.dart';
import '../../data/models/vehicle_model.dart';
import '../../data/models/vehicle_type.dart';

abstract class VehicleRepository {
  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands();

  Future<Either<NetworkExceptions, List<VehicleModel>>> getAllVehicleModels({
    required vehicleBrand,
  });

  Future<Either<NetworkExceptions, List<VehicleType>>> getAllVehicleType();

  Future<Either<NetworkExceptions, Unit>> createVehicle({
    required Vehicle vehicle,
  });

  Future<Either<NetworkExceptions, MediaModel>> uploadImage({
    required File file,
    required String entityName,
  });

  Future<Either<NetworkExceptions, List<MediaModel>>> uploadListOfMedia({
    required List<File> files,
    required String entityName,
  });

  Future<Either<NetworkExceptions, PaginatedList<VehicleDocument>>>
  getFilteredDocuments({
    required int documentState,
    required String vehicleId,
    required int pageSize,
    required int pageNumber,
    String? keyword,
  });

  Future<Either<NetworkExceptions, VehicleDocument>> resubmitDocument({
    required int documentType,
    required String vehicleId,
    required String documentUrl,
  });

  Future<Either<NetworkExceptions, DriverModel>> getCurrentDriver();
}
