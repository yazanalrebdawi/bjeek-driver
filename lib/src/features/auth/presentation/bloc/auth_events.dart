import 'package:equatable/equatable.dart';

abstract class AuthEvents extends Equatable {}

class getOtpEvent extends AuthEvents {
  final String phoneNumber;

  getOtpEvent({required this.phoneNumber});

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
  final String phoneNumber, code, cityId;
  final String ? nationalId, iqamaNumber, passport;

  SignUpEvent({
    required this.phoneNumber,
    required this.code,
    required this.cityId,
    this.passport,
    this.iqamaNumber,
    this.nationalId
  });

  @override
  List<Object?> get props => [phoneNumber, code];
}

class SendOtpEvent extends AuthEvents {
  final String phoneNumber;
  final int processType;

  SendOtpEvent({required this.phoneNumber, required this.processType});

  @override
  List<Object?> get props => [phoneNumber];
}
