import 'package:equatable/equatable.dart';

abstract class PaymentEvents extends Equatable{}

class GetAllBanksEvent extends PaymentEvents {
  final String? keyword;

  GetAllBanksEvent({this.keyword});

  @override
  List<Object?> get props => [keyword];
}

class CreatePaymentAccountEvent extends PaymentEvents {
  @override
  List<Object?> get props => [];
}

class GetPaymentAccountDetails extends PaymentEvents {
  @override
  List<Object?> get props => [];
}