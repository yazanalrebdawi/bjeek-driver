import 'package:json_annotation/json_annotation.dart';

part 'payment_document_model.g.dart';

@JsonSerializable()
class PaymentDocumentModel {
  final String id;
  final String paymentAccountId;
  final String documentType;
  final String documentId;
  final String documentUrl;
  final int status;
  final String? rejectionReason;

  PaymentDocumentModel({
    required this.id,
    required this.paymentAccountId,
    required this.documentType,
    required this.documentId,
    required this.documentUrl,
    required this.status,
    this.rejectionReason,
  });

  factory PaymentDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentDocumentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PaymentDocumentModelToJson(this);
}
