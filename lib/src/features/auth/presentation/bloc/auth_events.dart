import 'package:equatable/equatable.dart';

abstract class AuthEvents extends Equatable {}

class GetOtpEvent extends AuthEvents {
  final String phoneNumber;

  GetOtpEvent({required this.phoneNumber});

  @override
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvents {
  final String phoneNumber, code;

  LoginEvent({required this.phoneNumber, required this.code});

  @override
  List<Object?> get props => [phoneNumber, code];
}

class SignUpEvent extends AuthEvents {
  final String phoneNumber,fullName, code, cityId,docType, documentNumber;

  SignUpEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.code,
    required this.cityId,
    required this.docType,
    required this.documentNumber
  });

  @override
  List<Object?> get props => [phoneNumber,fullName, code,cityId,docType,documentNumber];
}

class SendOtpEvent extends AuthEvents {
  final String phoneNumber;
  final int processType;

  SendOtpEvent({required this.phoneNumber, required this.processType});

  @override
  List<Object?> get props => [phoneNumber];
}

class GetAllCityEvent extends AuthEvents{

  final String ? keyword;

  GetAllCityEvent({this.keyword});

  @override
  List<Object?> get props => [keyword];

}

class LogoutEvent extends AuthEvents {
  @override
  List<Object?> get props => [];
}