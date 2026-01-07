// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse<T> _$ApiResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ApiResponse<T>(
  result: _$nullableGenericFromJson(json['result'], fromJsonT),
  targetUrl: json['targetUrl'] as String?,
  success: json['success'] as bool?,
  error: json['error'] == null
      ? null
      : ErrorResponse.fromJson(json['error'] as Map<String, dynamic>),
  unAuthorizedRequest: json['unAuthorizedRequest'] as bool?,
  abp: json['__abp'] as bool?,
  statusCode: (json['statusCode'] as num?)?.toInt(),
);

Map<String, dynamic> _$ApiResponseToJson<T>(
  ApiResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'result': _$nullableGenericToJson(instance.result, toJsonT),
  'targetUrl': instance.targetUrl,
  'success': instance.success,
  'error': instance.error?.toJson(),
  'unAuthorizedRequest': instance.unAuthorizedRequest,
  '__abp': instance.abp,
  'statusCode': instance.statusCode,
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);
