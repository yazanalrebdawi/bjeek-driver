import '../../data/models/bank_model.dart';

abstract class PaymentStates {}


class InitPaymentState extends PaymentStates{

}


//--------------get all banks -------
class LoadingGetAllBanks extends PaymentStates {}

class SuccessGetAllBanks extends PaymentStates {
  final List<BankModel> banks;

  SuccessGetAllBanks(this.banks);
}

class ErrorGetAllBanks extends PaymentStates {
  final String message;

  ErrorGetAllBanks(this.message);
}

//---------payment account----------
class LoadingCreatePaymentAccount extends PaymentStates {}

class SuccessCreatePaymentAccount extends PaymentStates {}

class ErrorCreatePaymentAccount extends PaymentStates {
  final String message;

  ErrorCreatePaymentAccount(this.message);
}


