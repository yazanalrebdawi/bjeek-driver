// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_document_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentDocumentModel _$PaymentDocumentModelFromJson(
        Map<String, dynamic> json) =>
    PaymentDocumentModel(
      id: json['id'] as String,
      paymentAccountId: json['paymentAccountId'] as String,
      documentType: json['documentType'] as String,
      documentId: json['documentId'] as String,
      documentUrl: json['documentUrl'] as String,
      status: (json['status'] as num).toInt(),
      rejectionReason: json['rejectionReason'] as String?,
    );

Map<String, dynamic> _$PaymentDocumentModelToJson(
        PaymentDocumentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'paymentAccountId': instance.paymentAccountId,
      'documentType': instance.documentType,
      'documentId': instance.documentId,
      'documentUrl': instance.documentUrl,
      'status': instance.status,
      'rejectionReason': instance.rejectionReason,
    };
