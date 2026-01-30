import 'dart:io';
import '../../../../core/helpers/maps_helper.dart';
import '../../data/models/vehicle_document.dart';
import '../../domain/entity/vehicle_draft_document.dart';

class VehicleMapperHelper {
  static int mapDriverStatusStringToInt(String status) {
    final entry = MapsHelper.driverStatusMap.entries.firstWhere(
          (element) => element.value.toLowerCase() == status.toLowerCase(),
      orElse: () => MapEntry(-1, 'Unknown'),
    );
    return entry.key;
  }

  static VehicleDocumentType mapIntToDocumentType(int type) {
    return VehicleDocumentType.values.firstWhere((e) => e.index == type);
  }



  static Map<VehicleDocumentType, String?> mapDocumentsToImageUrls(
      List<VehicleDocument> documentsList) {
    final Map<VehicleDocumentType, String?> imageUrls = {};

    for (final doc in documentsList){
      final documentType = mapIntToDocumentType(doc.documentType);

      imageUrls[documentType] = doc.documentUrl.isNotEmpty
          ? doc.documentUrl
          : null;
  }

    return imageUrls;
  }


  static Map<VehicleDocumentType, File?> mapDocumentsToImageFiles(
      List<VehicleDraftDocument> documentsList,
      ) {
    final Map<VehicleDocumentType, File?> imageFiles = {};

    for (final doc in documentsList) {
      final documentType = mapIntToDocumentType(doc.documentType);

      imageFiles[documentType] = doc.localPath.isNotEmpty
          ? File(doc.localPath)
          : null;
    }

    return imageFiles;
  }
}
