import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

class Failure extends Equatable {
  final String message;
  final int? errorCode;

  const Failure({
    required this.message,
     this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];


  factory Failure.fromException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      
        return Failure(message: 'Internet error');
      case DioExceptionType.sendTimeout:
        return Failure(message: 'Internet error');
      case DioExceptionType.receiveTimeout:
        return Failure(message: 'Internet error');
      case DioExceptionType.badCertificate:
        return Failure(message: 'Internet error');

      case DioExceptionType.badResponse:
        if (e.response!.statusCode! > 400 && e.response!.statusCode! < 500) {
          return Failure(message: e.response!.data['erros']);
        } else if (e.response!.statusCode! >= 500) {
          return Failure(message: e.response!.data['message']);
        } else {
          return Failure(message: 'Error happened, Try again');
        }

      case DioExceptionType.cancel:
        return Failure(message: 'Error by user cancellation');
      case DioExceptionType.connectionError:
        return Failure(message: 'Check Your Internet');
      case DioExceptionType.unknown:
        return Failure(message: 'Error happened, Try again');
    }
  }

}