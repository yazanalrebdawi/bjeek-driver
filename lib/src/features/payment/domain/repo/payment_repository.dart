import 'package:dartz/dartz.dart';
import 'package:network/network_exception/network_exceptions.dart';

import '../../data/models/bank_model.dart';
import '../../data/models/payment_account.dart';
import '../../data/models/payment_account_details.dart';

abstract class PaymentRepository{
  Future<Either<NetworkExceptions, List<BankModel>>> getALlBanks({
    String ? keyword
  });

  Future<Either<NetworkExceptions, Unit>> createPaymentAccount({
    required PaymentAccountModel model
  });


  Future<Either<NetworkExceptions, PaymentAccountDetailsModel>> getPaymentAccount();
}