// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_account_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentAccountDetailsModel _$PaymentAccountDetailsModelFromJson(
        Map<String, dynamic> json) =>
    PaymentAccountDetailsModel(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      driverId: json['driverId'] as String?,
      bank: json['bank'] == null
          ? null
          : BankModel.fromJson(json['bank'] as Map<String, dynamic>),
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      paymentMethod: (json['paymentMethod'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      rejectionReason: json['rejectionReason'] as String?,
      isFlaggedForFraud: json['isFlaggedForFraud'] as bool?,
      verifiedAt: json['verifiedAt'] == null
          ? null
          : DateTime.parse(json['verifiedAt'] as String),
      verifiedByAdminId: json['verifiedByAdminId'] as String?,
      documents: (json['documents'] as List<dynamic>?)
          ?.map((e) => PaymentDocumentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      iban: json['iban'] as String?,
    );

Map<String, dynamic> _$PaymentAccountDetailsModelToJson(
        PaymentAccountDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'driverId': instance.driverId,
      'bank': instance.bank?.toJson(),
      'accountHolderName': instance.accountHolderName,
      'accountNumber': instance.accountNumber,
      'paymentMethod': instance.paymentMethod,
      'status': instance.status,
      'rejectionReason': instance.rejectionReason,
      'isFlaggedForFraud': instance.isFlaggedForFraud,
      'verifiedAt': instance.verifiedAt?.toIso8601String(),
      'verifiedByAdminId': instance.verifiedByAdminId,
      'documents': instance.documents?.map((e) => e.toJson()).toList(),
      'iban': instance.iban,
    };
