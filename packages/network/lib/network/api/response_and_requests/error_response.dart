import 'package:json_annotation/json_annotation.dart';

part 'error_response.g.dart';


@JsonSerializable()
class ErrorResponse {
  final int? code;
  final String? message;
  final String? details;
  final dynamic data;
  final dynamic validationErrors;

  ErrorResponse({
    required this.code,
    this.message,
    this.details,
    this.data,
    this.validationErrors,
  });

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);
}