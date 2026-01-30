import 'package:dartz/dartz.dart';
import 'package:network/network/api/api.dart';
import 'package:network/network/api/api_call_manager.dart';
import 'package:network/network/api/response_and_requests/api_request.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../../../core/domain/api/api_urls.dart';
import '../models/bank_model.dart';
import '../models/payment_account.dart';
import '../models/payment_account_details.dart';

abstract class PaymentRemoteDataSource{
  Future<Either<NetworkExceptions, List<BankModel>>> getALlBanks({
    String? keyword,
  });

  Future<Either<NetworkExceptions, Unit>> createPaymentAccount({
    required PaymentAccountModel model,
  });

  Future<Either<NetworkExceptions, PaymentAccountDetailsModel>> getPaymentAccount();



}


class PaymentRemoteDataSourceImpl extends PaymentRemoteDataSource{

  final API api;
  final APICallManager callManager;

  PaymentRemoteDataSourceImpl({required this.api, required this.callManager});



  @override
  Future<Either<NetworkExceptions, List<BankModel>>> getALlBanks({
    String? keyword,
  }) async {
    return await callManager.callForListOf<BankModel>(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiUrls.getAllBanks,
          params: {if (keyword != null) "keyword": keyword},
        ),
      ),
      fromJSon: (json) => BankModel.fromJson(json),
    );
  }

  @override
  Future<Either<NetworkExceptions, Unit>> createPaymentAccount({
    required PaymentAccountModel model,
  }) async {
    return await callManager.callForEmptyResponse(
      apiMethod: () => api.post(
        ApiRequest(url: ApiUrls.createPaymentAccount, body: {
          'accountHolderName': model.accountHolderName,
          if(model.iban!=null && model.iban!.isNotEmpty)'iban': model.iban,
          if(model.accountNumber!=null && model.accountNumber!.isNotEmpty)'accountNumber': model.accountNumber,
          'bankId': model.bankId,
        }),
      ),
    );
  }

  @override
  Future<Either<NetworkExceptions, PaymentAccountDetailsModel>> getPaymentAccount()
  async{
    return await callManager.callFor<PaymentAccountDetailsModel>(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiUrls.getPaymentAccountDetails,
        ),
      ),
      fromJSon: (json) => PaymentAccountDetailsModel.fromJson(json),
    );
  }
}