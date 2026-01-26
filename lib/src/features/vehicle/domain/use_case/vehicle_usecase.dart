import 'dart:async';
import 'dart:io' show File;
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:driver_app/src/features/vehicle/domain/repository/vehicle_repository.dart';
import '../../../driver/data/models/driver_model.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/media_model.dart';
import '../../data/models/payment_account.dart';
import '../../data/models/vehicle.dart';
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


  Future<Either<NetworkExceptions, List<BankModel>>> getALlBanks({
    String ? keyword
  })=>vehicleRepository.getALlBanks(keyword: keyword);

  Future<Either<NetworkExceptions, Unit>> createPaymentAccount({
    required PaymentAccountModel model
  })=>vehicleRepository.createPaymentAccount(model: model);

  Future<Either<NetworkExceptions, DriverModel>> getCurrentDriver()=>vehicleRepository.getCurrentDriver();
}