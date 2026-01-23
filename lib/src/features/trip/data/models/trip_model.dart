import 'package:driver_app/src/features/trip/data/models/trip_passenger_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';

part 'trip_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TripModel extends Model{
  final String id;
  final String tripCode;
  final String driverId;
  final String rideRequestId;
  final String rideType;
  final String status;
  final String? vehicleId;

  final String pickupLocationName;
  final double pickupLatitude;
  final double pickupLongitude;

  final DateTime? arrivedAtPickupAt;
  final DateTime? startedAt;
  final DateTime? endedAt;

  final double baseFare;
  final double perMinuteRate;
  final double perKilometerRate;
  final double? totalDistance;
  final int? totalDurationMinutes;
  final double surgeMultiplier;
  final double? waitingCharges;
  final double? bonusAmount;
  final double totalFare;
  final double? tipAmount;
  final double? driverEarnings;

  final String paymentMethod;
  final bool isPaymentConfirmed;

  final String? routePath;
  final bool isPassengerNoShow;

  final String? cancellationReason;
  final DateTime? cancelledAt;

  final String? driverFeedback;
  final double? driverRating;
  final String? incidentReport;

  final int? currentPassengerSequence;

  // final List<TripPassengerModel> passengers;

  TripModel({
    required this.id,
    required this.tripCode,
    required this.driverId,
    required this.rideRequestId,
    required this.rideType,
    required this.status,
    required this.vehicleId,
    required this.pickupLocationName,
    required this.pickupLatitude,
    required this.pickupLongitude,
    this.arrivedAtPickupAt,
    this.startedAt,
    this.endedAt,
    required this.baseFare,
    required this.perMinuteRate,
    required this.perKilometerRate,
    required this.totalDistance,
    required this.totalDurationMinutes,
    required this.surgeMultiplier,
    required this.waitingCharges,
    required this.bonusAmount,
    required this.totalFare,
    required this.tipAmount,
    required this.driverEarnings,
    required this.paymentMethod,
    required this.isPaymentConfirmed,
    required this.routePath,
    required this.isPassengerNoShow,
    this.cancellationReason,
    this.cancelledAt,
    this.driverFeedback,
    required this.driverRating,
    this.incidentReport,
    required this.currentPassengerSequence,
    // required this.passengers,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) =>
      _$TripModelFromJson(json);

  Map<String, dynamic> toJson() => _$TripModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) =>fromJson(json);

}
