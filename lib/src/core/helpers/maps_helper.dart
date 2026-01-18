class MapsHelper {

  static Map<String, String> map = {
    "national_id": "الهوية",
    "iqama_number": "الإقامة",
    "passport": "جواز السفر",
  };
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