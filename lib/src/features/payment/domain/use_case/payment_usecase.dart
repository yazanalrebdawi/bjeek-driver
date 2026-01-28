import 'package:driver_app/src/features/payment/domain/repo/payment_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/payment_account.dart';
import '../../data/models/payment_account_details.dart';

class PaymentUseCase {
   PaymentRepository paymentRepository;

   PaymentUseCase({required this.paymentRepository});

   Future<Either<NetworkExceptions, List<BankModel>>> getALlBanks({
     String ? keyword
   })=>paymentRepository.getALlBanks(keyword: keyword);

   Future<Either<NetworkExceptions, Unit>> createPaymentAccount({
     required PaymentAccountModel model
   })=>paymentRepository.createPaymentAccount(model: model);


   Future<Either<NetworkExceptions, PaymentAccountDetailsModel>> getPaymentAccount()
  =>paymentRepository.getPaymentAccount();
}