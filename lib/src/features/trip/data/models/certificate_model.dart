import 'package:json_annotation/json_annotation.dart';

import 'package:network/mapper/base_model.dart';

part 'certificate_model.g.dart';

@JsonSerializable()
class CertificateModel extends Model {
  final String id;
  final String number;
  final DateTime issueDate;
  final DateTime expiry;
  final String frontScan;
  final String backScan;

  CertificateModel({
    required this.id,
    required this.number,
    required this.issueDate,
    required this.expiry,
    required this.frontScan,
    required this.backScan,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) =>
      _$CertificateModelFromJson(json);

  Map<String, dynamic> toJson() => _$CertificateModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) {
    return CertificateModel.fromJson(json);
  }
}
