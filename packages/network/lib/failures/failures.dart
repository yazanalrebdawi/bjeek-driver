import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import '../network_exception/network_exceptions.dart';


class Failure extends Equatable {
  final String message;
  final int? errorCode;

  const Failure({
    required this.message,
     this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];


  factory Failure.fromNetworkException(NetworkExceptions exception) {
    return Failure(
      message: NetworkExceptions.getErrorMessage(exception),
    );
  }

}