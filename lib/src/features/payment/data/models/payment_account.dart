import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';

part 'payment_account.g.dart';

@JsonSerializable(explicitToJson: true)
class PaymentAccountModel extends Model{
  final String ?id;
  final String accountHolderName;
  final String ? iban;
  final String ? accountNumber;
  final String bankId;

  PaymentAccountModel({
    this.id,
    required this.accountHolderName,
     this.iban,
     this.accountNumber,
    required this.bankId,
  });

  factory PaymentAccountModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentAccountModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PaymentAccountModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json)=>fromJson(json);
}
