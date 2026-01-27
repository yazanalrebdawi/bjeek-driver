import 'package:json_annotation/json_annotation.dart';

part 'trip_passenger_model.g.dart';

@JsonSerializable()
class TripPassengerModel {
  final String id;
  final String tripId;
  final String passengerId;
  final String? passengerName;
  final String? rideRequestId;

  final String pickupLocationName;
  final double pickupLatitude;
  final double pickupLongitude;

  final String dropoffLocationName;
  final double dropoffLatitude;
  final double dropoffLongitude;

  final int sequenceOrder;

  final DateTime? pickedUpAt;
  final DateTime? droppedOffAt;

  final double estimatedFare;
  final double? actualFare;
  final double fareSharePercentage;

  final String? pickupStatus;
  final String? dropoffStatus;

  final String? paymentMethod;
  final bool isPaymentConfirmed;

  final double? tipAmount;

  final String? passengerFeedback;
  final double? passengerRating;

  final String? cancellationReason;
  final DateTime? cancelledAt;
  final double? cancellationCompensation;

  TripPassengerModel({
    required this.id,
    required this.tripId,
    required this.passengerId,
    required this.passengerName,
    required this.rideRequestId,
    required this.pickupLocationName,
    required this.pickupLatitude,
    required this.pickupLongitude,
    required this.dropoffLocationName,
    required this.dropoffLatitude,
    required this.dropoffLongitude,
    required this.sequenceOrder,
    this.pickedUpAt,
    this.droppedOffAt,
    required this.estimatedFare,
    required this.actualFare,
    required this.fareSharePercentage,
    required this.pickupStatus,
    required this.dropoffStatus,
    required this.paymentMethod,
    required this.isPaymentConfirmed,
    required this.tipAmount,
    this.passengerFeedback,
    required this.passengerRating,
    this.cancellationReason,
    this.cancelledAt,
    required this.cancellationCompensation,
  });

  factory TripPassengerModel.fromJson(Map<String, dynamic> json) =>
      _$TripPassengerModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$TripPassengerModelToJson(this);
}
