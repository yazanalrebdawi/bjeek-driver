import 'package:driver_app/src/features/trip/data/models/trip_passenger_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/mapper/base_model.dart';

part 'trip_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TripModel extends Model {
  final String id;
  final String tripCode;
  final String driverId;
  final String? rideRequestId;
  final String? rideType;
  final String? status;
  final String? vehicleId;

  final String? pickupLocationName;
  final double? pickupLatitude;
  final double? pickupLongitude;

  @JsonKey(name: 'dropoffLocationName')
  final String? dropOffLocationName;
  @JsonKey(name: 'dropoffLatitude')
  final double? dropOffLatitude;
  @JsonKey(name: 'dropoffLongitude')
  final double? dropOffLongitude;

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
  final List<TripPassengerModel> passengers;

  TripModel({
    required this.id,
    required this.tripCode,
    required this.driverId,
    this.rideRequestId,
    this.rideType,
    this.status,
    this.vehicleId,
    this.pickupLocationName,
    this.pickupLatitude,
    this.pickupLongitude,
    this.dropOffLocationName,
    this.dropOffLatitude,
    this.dropOffLongitude,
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
    required this.passengers,
    this.encodedPolyline,
    this.encodedDriverPolyline,
    // required this.passengers,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) =>
      _$TripModelFromJson(json);

  Map<String, dynamic> toJson() => _$TripModelToJson(this);

  @override
  Model fromJson(Map<String, dynamic> json) =>fromJson(json);

}
