import 'package:json_annotation/json_annotation.dart';

import 'package:network/mapper/base_model.dart';
import 'driver_details_model.dart';
import 'trip_passenger_model.dart';

part 'trip_details_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TripDetailsModel extends Model {
  final String id;
  final String tripCode;
  final String driverId;
  final DriverDetailsModel? driver;
  final String? rideRequestId;
  final String? rideType;
  final String? status;
  final String? vehicleId;
  final String? pickupLocationName;
  final double? pickupLatitude;
  final double? pickupLongitude;
  final String? dropoffLocationName;
  final double? dropoffLatitude;
  final double? dropoffLongitude;
  final DateTime? arrivedAtPickupAt;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final double? baseFare;
  final double? perMinuteRate;
  final double? perKilometerRate;
  final double? totalDistance;
  final int? totalDurationMinutes;
  final double? surgeMultiplier;
  final double? waitingCharges;
  final double? bonusAmount;
  final double? totalFare;
  final double? tipAmount;
  final double? driverEarnings;
  final String? paymentMethod;
  final bool? isPaymentConfirmed;
  final String? routePath;
  final bool? isPassengerNoShow;
  final String? cancellationReason;
  final DateTime? cancelledAt;
  final String? driverFeedback;
  final double? driverRating;
  final String? incidentReport;
  final int? currentPassengerSequence;
  final String? encodedPolyline;
  final String? encodedDriverPolyline;
  final List<TripPassengerModel>? passengers;

  TripDetailsModel({
    required this.id,
    required this.tripCode,
    required this.driverId,
    this.driver,
    this.rideRequestId,
    this.rideType,
    this.status,
    this.vehicleId,
    this.pickupLocationName,
    this.pickupLatitude,
    this.pickupLongitude,
    this.dropoffLocationName,
    this.dropoffLatitude,
    this.dropoffLongitude,
    this.arrivedAtPickupAt,
    this.startedAt,
    this.endedAt,
    this.baseFare,
    this.perMinuteRate,
    this.perKilometerRate,
    this.totalDistance,
    this.totalDurationMinutes,
    this.surgeMultiplier,
    this.waitingCharges,
    this.bonusAmount,
    this.totalFare,
    this.tipAmount,
    this.driverEarnings,
    this.paymentMethod,
    this.isPaymentConfirmed,
    this.routePath,
    this.isPassengerNoShow,
    this.cancellationReason,
    this.cancelledAt,
    this.driverFeedback,
    this.driverRating,
    this.incidentReport,
    this.currentPassengerSequence,
    this.encodedPolyline,
    this.encodedDriverPolyline,
    this.passengers,
  });

  factory TripDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$TripDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$TripDetailsModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) {
    return TripDetailsModel.fromJson(json);
  }
}
