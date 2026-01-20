class TripRequestModel {
  final String rideRequestId;
  final String bookingId;
  final TripLocation pickupLocation;
  final TripLocation dropoffLocation;
  final double estimatedFare;
  final double distanceKm;
  final double durationMinutes;
  final RequestPassenger passenger;
  final int timeoutSeconds;
  final String encodedPolyline;

  TripRequestModel({
    required this.rideRequestId,
    required this.bookingId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.estimatedFare,
    required this.distanceKm,
    required this.durationMinutes,
    required this.passenger,
    required this.encodedPolyline,
    required this.timeoutSeconds,
  });

  factory TripRequestModel.fromJson(Map<String, dynamic> json) {
    return TripRequestModel(
      rideRequestId: json['rideRequestId']?.toString() ?? '',
      bookingId: json['bookingId']?.toString() ?? '',
      encodedPolyline: json['encodedPolyline']?.toString() ?? '',
      pickupLocation: TripLocation.fromJson(json['pickupLocation'] ?? {}),
      dropoffLocation: TripLocation.fromJson(json['dropoffLocation'] ?? {}),
      estimatedFare: (json['estimatedFare'] as num?)?.toDouble() ?? 0.0,
      distanceKm: (json['distanceKm'] as num?)?.toDouble() ?? 0.0,
      durationMinutes: (json['durationMinutes'] as num?)?.toDouble() ?? 0.0,
      passenger: RequestPassenger.fromJson(json['passenger'] ?? {}),
      timeoutSeconds: (json['timeoutSeconds'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  String toString() {
    return 'TripRequestModel(rideRequestId: $rideRequestId, bookingId: $bookingId, estimatedFare: $estimatedFare)';
  }
}

class TripLocation {
  final double lat;
  final double lng;
  final String address;

  TripLocation({
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory TripLocation.fromJson(Map<String, dynamic> json) {
    return TripLocation(
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0.0,
      address: json['address']?.toString() ?? '',
    );
  }
}

class RequestPassenger {
  final String name;

  RequestPassenger({required this.name});

  factory RequestPassenger.fromJson(Map<String, dynamic> json) {
    return RequestPassenger(
      name: json['name']?.toString() ?? '',
    );
  }
}
