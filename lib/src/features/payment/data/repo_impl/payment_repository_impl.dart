import 'package:driver_app/src/features/payment/data/data_source/remote_data_source.dart';
import 'package:driver_app/src/features/payment/data/models/payment_account_details.dart';
import '../../domain/repo/payment_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/payment_account.dart';

class PaymentRepositoryImpl extends PaymentRepository {
  PaymentRemoteDataSource paymentRemoteDataSource;
  PaymentRepositoryImpl({required this.paymentRemoteDataSource});


  @override
  Future<Either<NetworkExceptions, List<BankModel>>> getALlBanks({String? keyword})async {
    return await paymentRemoteDataSource.getALlBanks(keyword: keyword);
  }

  @override
  Future<Either<NetworkExceptions, Unit>> createPaymentAccount({required PaymentAccountModel model}) async{
    return await paymentRemoteDataSource.createPaymentAccount(model: model);
  }

  @override
  Future<Either<NetworkExceptions, PaymentAccountDetailsModel>> getPaymentAccount() async{
    return await paymentRemoteDataSource.getPaymentAccount();
  }

}