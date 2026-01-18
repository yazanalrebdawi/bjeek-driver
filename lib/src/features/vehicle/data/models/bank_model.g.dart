// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankModel _$BankModelFromJson(Map<String, dynamic> json) => BankModel(
      id: json['id'] as String,
      name: json['name'] as String,
      swiftCode: json['swiftCode'] as String,
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$BankModelToJson(BankModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'swiftCode': instance.swiftCode,
      'isActive': instance.isActive,
    };
