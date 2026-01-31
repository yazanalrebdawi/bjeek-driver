import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_document.dart';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_manufacturer.dart';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_model.dart';
import 'package:driver_app/src/features/vehicle/data/models/vehicle_type.dart';
import 'package:network/enums/app_enums.dart';
import 'package:network/network.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/api/media_option.dart';
import 'package:network/network/api/paginated_api_response.dart';
import 'package:network/network/api/response_and_requests/api_request.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../../../core/domain/api/api_urls.dart';
import '../models/media_model.dart';
import '../models/vehicle.dart';

abstract class VehicleRemoteDataSource {
  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands();

  Future<Either<NetworkExceptions, List<VehicleModel>>> getBrandModel({
    required vehicleBrand,
  });

  Future<Either<NetworkExceptions, List<VehicleType>>> getAllVehicleType();

  Future<Either<NetworkExceptions, Unit>> createVehicle({
    required Vehicle vehicle,
  });

  Future<Either<NetworkExceptions, MediaModel>> uploadMedia({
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

class VehicleRemoteDataSourceImpl extends VehicleRemoteDataSource {
  final API api;
  final APICallManager callManager;

  VehicleRemoteDataSourceImpl({required this.api, required this.callManager});

  @override
  Future<Either<NetworkExceptions, List<VehicleBrand>>> getAllBrands() async {
    return await callManager.callForListOf(
      apiMethod: () =>
          api.get(ApiRequest(url: ApiUrls.getAllVehicleManufacturer)),
      fromJSon: (json) => VehicleBrand.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, List<VehicleModel>>> getBrandModel({
    required vehicleBrand,
  }) async {
    return await callManager.callForListOf(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiUrls.getAllVehicleModel,
          params: {"makeId": vehicleBrand},
        ),
      ),
      fromJSon: (json) => VehicleModel.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, List<VehicleType>>>
  getAllVehicleType() async {
    return await callManager.callForListOf(
      apiMethod: () => api.get(ApiRequest(url: ApiUrls.getAllVehicleType)),
      fromJSon: (json) => VehicleType.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> createVehicle({
    required Vehicle vehicle,
  }) async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(url: ApiUrls.createVehicle, body: vehicle.toJson()),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, DriverModel>> getCurrentDriver() async {
    return await callManager.callFor<DriverModel>(
      apiMethod: () => api.get(ApiRequest(url: ApiUrls.getCurrentDriver)),
      fromJSon: (json) => DriverModel.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, MediaModel>> uploadMedia({
    required File file,
    required String entityName,
  }) async {
    final media = MediaOption(
      files: [file],
      key: "file",
      requestType: RequestType.POST,
    );

    return await callManager.callFor<MediaModel>(
      apiMethod: () => api.uploadMedia(
        ApiRequest(
          url: ApiUrls.uploadDocument,
          media: media,
          body: {"entityName": entityName},
        ),
      ),
      fromJSon: (Map<String, dynamic> fromJSon) => MediaModel.fromJson(fromJSon),
    );
  }

  @override
  Future<Either<NetworkExceptions, List<MediaModel>>> uploadListOfMedia({
    required List<File> files,
    required String entityName,
  }) async {
    final media = MediaOption(
      files: files,
      key: 'files',
     // keys: files.asMap().keys.map((i) => 'files[$i]').toList(),
      requestType: RequestType.POST,
    );

    return await callManager.callForListOf<MediaModel>(
      apiMethod: () => api.uploadMedia(
        ApiRequest(
          url: ApiUrls.uploadListDocument,
          media: media,
          body: {"entityName": entityName},
          headers: {'Content-Type': 'multipart/form-data'},
        ),
      ),
      fromJSon: (Map<String, dynamic> fromJSon) =>
          MediaModel.fromJson(fromJSon),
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
    return await callManager.callForPaginatedList<VehicleDocument>(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiUrls.filterDocument,
          body: {
            "pageNumber": pageNumber,
            "pageSize": pageSize,
            "filters": [
              {"propertyName": "vehicleId", "operator": 0, "value": vehicleId},
              if(documentState!=-1){
                "propertyName": "documentStatus",
                "operator": 0,
                "value": documentState,
              },
            ],
          },
        ),
      ),
      fromJson: (json) => VehicleDocument.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, VehicleDocument>> resubmitDocument({
    required int documentType,
    required String vehicleId,
    required String documentUrl,
  }) async {
    return await callManager.callFor<VehicleDocument>(
      apiMethod: () => api.post(ApiRequest(
          url: ApiUrls.resubmitDocument,
          body: {
            "vehicleId": vehicleId,
            "documentType": documentType,
            "documentUrl": documentUrl
          }
      )),
      fromJSon: (json) => VehicleDocument.fromJson(json),
    );
  }
}
