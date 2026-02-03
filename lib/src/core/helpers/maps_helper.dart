import 'package:easy_localization/easy_localization.dart';

class MapsHelper {

  /// Returns document type map with translation keys
  /// Use getTranslatedMap() to get translated values
  static Map<String, String> map = {
    "national_id": "national_id",
    "iqama_number": "iqama_number",
    "passport": "passport",
  };

  /// Returns document type map with translated values
  static Map<String, String> getTranslatedMap() {
    return {
      "national_id": "national_id".tr(),
      "iqama_number": "iqama_number".tr(),
      "passport": "passport".tr(),
    };
  }

  /// Translation keys for driver status. Use with .tr() e.g. MapsHelper.driverStatusKey(status).tr()
  static final Map<int, String> driverStatusMap = {
    1: 'pending_verification',
    2: 'pending_resubmission',
    3: 'verified',
    4: 'pending_activation',
    5: 'active',
    6: 'suspended',
    7: 'blocked',
    8: 'pending_add_vehicle',
  };

  Map<int,String> documentStatus =
  {
    0: "PendingVerification",
    1: "Approved" ,
    2: "Rejected",
  };

  // approved 3/4/5
  // rejected 2

  /// API returns driverStatus as string; map normalized (lowercase, no spaces/underscores) to int.
  static final Map<String, int> _driverStatusApiToInt = {
    'pendingverification': 1,
    'pendingresubmission': 2,
    'verified': 3,
    'pendingactivation': 4,
    'active': 5,
    'suspended': 6,
    'blocked': 7,
    'pendingaddvehicle': 8,
  };

  static String driverStatusKey(int status) =>
      driverStatusMap[status] ?? 'active';

  static int? driverStatusFromApiString(String status) {
    final key = status.toLowerCase().replaceAll(' ', '').replaceAll('_', '');
    return _driverStatusApiToInt[key];
  }
}


enum VehicleDocumentType {
  none,             // 0
  frontPicture,     // 1
  backPicture,      // 2
  interiorPicture,  // 3
  sideLeftPicture,  // 4
  sideRightPicture, // 5
  insurance,        // 6
  istimara          // 7
}






