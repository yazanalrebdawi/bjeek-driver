// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentAccountModel _$PaymentAccountModelFromJson(Map<String, dynamic> json) =>
    PaymentAccountModel(
      id: json['id'] as String?,
      accountHolderName: json['accountHolderName'] as String,
      iban: json['iban'] as String?,
      accountNumber: json['accountNumber'] as String?,
      bankId: json['bankId'] as String,
    );

Map<String, dynamic> _$PaymentAccountModelToJson(
        PaymentAccountModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountHolderName': instance.accountHolderName,
      'iban': instance.iban,
      'accountNumber': instance.accountNumber,
      'bankId': instance.bankId,
    };
