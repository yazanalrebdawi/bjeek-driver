class TripStatusData {
  final String status;
  final String message;
  final String pickupLocationName;
  final String dropoffLocationName;
  final String passengerPhoneNumber;

  TripStatusData({
    required this.status,
    required this.message,
    required this.pickupLocationName,
    required this.dropoffLocationName,
    required this.passengerPhoneNumber,
  });

  factory TripStatusData.fromJson(Map<String, dynamic> json) {
    return TripStatusData(
      status: json['status']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
      pickupLocationName: json['pickupLocationName']?.toString() ?? '',
      dropoffLocationName: json['dropoffLocationName']?.toString() ?? '',
      passengerPhoneNumber: json['passengerPhoneNumber']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'pickupLocationName': pickupLocationName,
      'dropoffLocationName': dropoffLocationName,
      'passengerPhoneNumber': passengerPhoneNumber,
    };
  }
}
