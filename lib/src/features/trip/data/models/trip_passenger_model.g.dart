// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_passenger_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TripPassengerModel _$TripPassengerModelFromJson(Map<String, dynamic> json) =>
    TripPassengerModel(
      id: json['id'] as String,
      tripId: json['tripId'] as String,
      passengerId: json['passengerId'] as String,
      passengerName: json['passengerName'] as String?,
      rideRequestId: json['rideRequestId'] as String?,
      pickupLocationName: json['pickupLocationName'] as String,
      pickupLatitude: (json['pickupLatitude'] as num).toDouble(),
      pickupLongitude: (json['pickupLongitude'] as num).toDouble(),
      dropoffLocationName: json['dropoffLocationName'] as String,
      dropoffLatitude: (json['dropoffLatitude'] as num).toDouble(),
      dropoffLongitude: (json['dropoffLongitude'] as num).toDouble(),
      sequenceOrder: (json['sequenceOrder'] as num).toInt(),
      pickedUpAt: json['pickedUpAt'] == null
          ? null
          : DateTime.parse(json['pickedUpAt'] as String),
      droppedOffAt: json['droppedOffAt'] == null
          ? null
          : DateTime.parse(json['droppedOffAt'] as String),
      estimatedFare: (json['estimatedFare'] as num).toDouble(),
      actualFare: (json['actualFare'] as num?)?.toDouble(),
      fareSharePercentage: (json['fareSharePercentage'] as num).toDouble(),
      pickupStatus: json['pickupStatus'] as String?,
      dropoffStatus: json['dropoffStatus'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
      isPaymentConfirmed: json['isPaymentConfirmed'] as bool,
      tipAmount: (json['tipAmount'] as num?)?.toDouble(),
      passengerFeedback: json['passengerFeedback'] as String?,
      passengerRating: (json['passengerRating'] as num?)?.toDouble(),
      cancellationReason: json['cancellationReason'] as String?,
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      cancellationCompensation:
          (json['cancellationCompensation'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TripPassengerModelToJson(TripPassengerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'passengerId': instance.passengerId,
      'passengerName': instance.passengerName,
      'rideRequestId': instance.rideRequestId,
      'pickupLocationName': instance.pickupLocationName,
      'pickupLatitude': instance.pickupLatitude,
      'pickupLongitude': instance.pickupLongitude,
      'dropoffLocationName': instance.dropoffLocationName,
      'dropoffLatitude': instance.dropoffLatitude,
      'dropoffLongitude': instance.dropoffLongitude,
      'sequenceOrder': instance.sequenceOrder,
      'pickedUpAt': instance.pickedUpAt?.toIso8601String(),
      'droppedOffAt': instance.droppedOffAt?.toIso8601String(),
      'estimatedFare': instance.estimatedFare,
      'actualFare': instance.actualFare,
      'fareSharePercentage': instance.fareSharePercentage,
      'pickupStatus': instance.pickupStatus,
      'dropoffStatus': instance.dropoffStatus,
      'paymentMethod': instance.paymentMethod,
      'isPaymentConfirmed': instance.isPaymentConfirmed,
      'tipAmount': instance.tipAmount,
      'passengerFeedback': instance.passengerFeedback,
      'passengerRating': instance.passengerRating,
      'cancellationReason': instance.cancellationReason,
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'cancellationCompensation': instance.cancellationCompensation,
    };
