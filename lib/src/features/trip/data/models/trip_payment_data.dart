class TripPaymentData {
  final double finalFare;
  final double distance;
  final double time;

  TripPaymentData({
    required this.finalFare,
    required this.distance,
    required this.time,
  });

  factory TripPaymentData.fromJson(Map<String, dynamic> json) {
    return TripPaymentData(
      finalFare: (json['finalFare'] as num?)?.toDouble() ?? 0.0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      time: (json['time'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'finalFare': finalFare,
      'distance': distance,
      'time': time,
    };
  }
}
