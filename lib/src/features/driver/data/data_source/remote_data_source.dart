import 'package:dartz/dartz.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:network/network/api/api.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/api/response_and_requests/api_request.dart';
import 'package:network/network_exception/network_exceptions.dart';

abstract class DriverRemoteDataSource {
  Future<Either<NetworkExceptions, DriverModel>> updateDriver({
    required DriverModel model,
  });
}

class DriverRemoteDataSourceImpl extends DriverRemoteDataSource {
  final API api;
  final APICallManager callManager;

  DriverRemoteDataSourceImpl({required this.api,required this.callManager});

  @override
  Future<Either<NetworkExceptions, DriverModel>> updateDriver({
    required DriverModel model,
  }) async {
    return await callManager.callFor<DriverModel>(
      apiMethod:  ()=> api.put(
          ApiRequest(
              url: ApiUrls.updateDriver,
            body: {
              "id": model.id,
              "fullName": model.fullName,
              "userId": model.userId,
              "mobileNumber":  model.mobileNumber,
              "countryCode":  model.countryCode,
              "nationalId":  model.nationalId,
              "iqamaNumber": model.iqamaNumber,
              "passport": model.passport,
              "status": model.status,
             // "isOnline": model.,
              "defaultLanguageId": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
              "picturePath": "string",
              "cityId": model.cityId,
              "licenseId": model.licenseId,
              "safetyTrainingCertificateId": model.safetyTrainingCertificate,
              "backgroundCheckCertificateId": model.backgroundCheckCertificate
            }
          )),
      fromJSon: (json) => DriverModel.fromJson(json),
    );
  }
}
