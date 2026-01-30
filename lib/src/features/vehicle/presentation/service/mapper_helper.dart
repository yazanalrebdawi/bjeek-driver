import 'dart:io';
import '../../../../core/helpers/maps_helper.dart';
import '../../data/models/vehicle_document.dart';
import '../../domain/entity/vehicle_draft_document.dart';

class VehicleMapperHelper {
  static int mapDriverStatusStringToInt(String status) {
    final normalized = status.toLowerCase().replaceAll(' ', '').replaceAll('_', '');
    final int? id = MapsHelper.driverStatusFromApiString(status);
    if (id != null) return id;
    // Fallback: try matching by driverStatusMap key via value (legacy)
    for (final entry in MapsHelper.driverStatusMap.entries) {
      if (entry.value.toLowerCase().replaceAll('_', '') == normalized) return entry.key;
    }
    return -1;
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
