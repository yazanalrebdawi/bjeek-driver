import 'package:driver_app/src/features/payment/data/models/payment_document_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';
import 'bank_model.dart';

part 'payment_account_details.g.dart';

@JsonSerializable(explicitToJson: true)
class PaymentAccountDetailsModel extends Model{
  final String? id;
  final String? userId;
  final String? driverId;
  final BankModel? bank;
  final String? accountHolderName;
  final String? accountNumber;
  final int? paymentMethod;
  final int? status;
  final String? rejectionReason;
  final bool? isFlaggedForFraud;
  final DateTime? verifiedAt;
  final String? verifiedByAdminId;
  final List<PaymentDocumentModel>? documents;
  String ? iban;

  PaymentAccountDetailsModel({
     this.id,
     this.userId,
     this.driverId,
     this.bank,
     this.accountHolderName,
     this.accountNumber,
     this.paymentMethod,
     this.status,
    this.rejectionReason,
     this.isFlaggedForFraud,
    this.verifiedAt,
    this.verifiedByAdminId,
     this.documents,
    this.iban
  });

  factory PaymentAccountDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentAccountDetailsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PaymentAccountDetailsModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) =>PaymentAccountDetailsModel.fromJson(json);
}
