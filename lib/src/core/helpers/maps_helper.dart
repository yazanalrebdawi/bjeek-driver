class MapsHelper {

  static Map<String, String> map = {
    "national_id": "الهوية",
    "iqama_number": "الإقامة",
    "passport": "جواز السفر",
  };

  static final Map<int, String> driverStatusMap = {
    1: 'PendingVerification ',
    2: 'PendingResubmission',///
    3: 'Verified',
    4: 'PendingActivation',
    5: 'Active',
    6: 'Suspended',///
    7: 'Blocked',///
    8: 'PendingAddVehicle '
  };

  Map<int,String> documentStatus =
  {
    0: "PendingVerification",
    1: "Approved" ,
    2: "Rejected",
  };

  // approved 3/4/5
  // rejected 2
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






