import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

import 'error_response.dart';

part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true, explicitToJson: true)
class ApiResponse<T> {
  final T? result;
  final String? targetUrl;
  final bool ?success;
  final ErrorResponse? error;
  final bool ?unAuthorizedRequest;
  @JsonKey(name: '__abp')
  final bool ?abp;
  final int? statusCode;


  ApiResponse({
    this.result,
    this.targetUrl,
    this.success,
    this.error,
    this.unAuthorizedRequest,
    this.abp,
    this.statusCode
  });



 // bool get success => statusCode == 200 || statusCode==204;



  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object? json) fromJsonT,
      ) => _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => _$ApiResponseToJson(this, toJsonT);
}
