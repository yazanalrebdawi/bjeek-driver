import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';

import '../../../../core/helpers/maps_helper.dart';

part 'vehicle_document.g.dart';

@HiveType(typeId: 1)
class VehicleDocument extends Model {
  @HiveField(0)
  final String documentUrl;
  @HiveField(1)
  final int documentType;
  @HiveField(2)
  final String? vehicleId;
  @HiveField(3)
  final String? id;
  @HiveField(4)
  final String? documentStatus;
  @HiveField(5)
  final String? reason;
  @HiveField(6)
  final int? rejectionAttemptCount;

  VehicleDocument({
    required this.documentUrl,
    required this.documentType,
    this.vehicleId,
    this.id,
    this.documentStatus,
    this.reason,
    this.rejectionAttemptCount,
  });

  factory VehicleDocument.fromJson(Map<String, dynamic> json) =>
      VehicleDocument(
        documentUrl: json['documentUrl'],
        documentType: VehicleDocumentTypeMapper.fromJson(json['documentType']),
        vehicleId: json['vehicleId'],
        id: json['id'],
        documentStatus: json['documentStatus'],
        reason: json['reason'],
        rejectionAttemptCount: json['rejectionAttemptCount'],
      );

  Map<String, dynamic> toJson() {
    return {
      'documentUrl': documentUrl,
      'documentType': documentType,
      'vehicleId': vehicleId,
      'id': id,
      'documentStatus': documentStatus,
      'reason': reason,
      'rejectionAttemptCount': rejectionAttemptCount,
    };
  }
  @override
  Model fromJson(Map<String, dynamic> json) => VehicleDocument.fromJson(json);
}

class VehicleDocumentTypeMapper {
  static int fromJson(dynamic value) {
    if (value is int) return value;

    if (value is String) {
      switch (value.toLowerCase()) {
        case 'frontpicture':
          return VehicleDocumentType.frontPicture.index;
        case 'backpicture':
          return VehicleDocumentType.backPicture.index;
        case 'interiorpicture':
          return VehicleDocumentType.interiorPicture.index;
        case 'sideleftpicture':
          return VehicleDocumentType.sideLeftPicture.index;
        case 'siderightpicture':
          return VehicleDocumentType.sideRightPicture.index;
        case 'insurance':
          return VehicleDocumentType.insurance.index;
        case 'istimara':
          return VehicleDocumentType.istimara.index;
        default:
          return VehicleDocumentType.none.index;
      }
    }

    return VehicleDocumentType.none.index;
  }
}
