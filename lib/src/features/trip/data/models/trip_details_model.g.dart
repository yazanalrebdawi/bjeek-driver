// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TripDetailsModel _$TripDetailsModelFromJson(Map<String, dynamic> json) =>
    TripDetailsModel(
      id: json['id'] as String,
      tripCode: json['tripCode'] as String,
      driverId: json['driverId'] as String,
      driver: json['driver'] == null
          ? null
          : DriverDetailsModel.fromJson(json['driver'] as Map<String, dynamic>),
      rideRequestId: json['rideRequestId'] as String?,
      rideType: json['rideType'] as String?,
      status: json['status'] as String?,
      vehicleId: json['vehicleId'] as String?,
      pickupLocationName: json['pickupLocationName'] as String?,
      pickupLatitude: (json['pickupLatitude'] as num?)?.toDouble(),
      pickupLongitude: (json['pickupLongitude'] as num?)?.toDouble(),
      dropoffLocationName: json['dropoffLocationName'] as String?,
      dropoffLatitude: (json['dropoffLatitude'] as num?)?.toDouble(),
      dropoffLongitude: (json['dropoffLongitude'] as num?)?.toDouble(),
      arrivedAtPickupAt: json['arrivedAtPickupAt'] == null
          ? null
          : DateTime.parse(json['arrivedAtPickupAt'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      baseFare: (json['baseFare'] as num?)?.toDouble(),
      perMinuteRate: (json['perMinuteRate'] as num?)?.toDouble(),
      perKilometerRate: (json['perKilometerRate'] as num?)?.toDouble(),
      totalDistance: (json['totalDistance'] as num?)?.toDouble(),
      totalDurationMinutes: (json['totalDurationMinutes'] as num?)?.toInt(),
      surgeMultiplier: (json['surgeMultiplier'] as num?)?.toDouble(),
      waitingCharges: (json['waitingCharges'] as num?)?.toDouble(),
      bonusAmount: (json['bonusAmount'] as num?)?.toDouble(),
      totalFare: (json['totalFare'] as num?)?.toDouble(),
      tipAmount: (json['tipAmount'] as num?)?.toDouble(),
      driverEarnings: (json['driverEarnings'] as num?)?.toDouble(),
      paymentMethod: json['paymentMethod'] as String?,
      isPaymentConfirmed: json['isPaymentConfirmed'] as bool?,
      routePath: json['routePath'] as String?,
      isPassengerNoShow: json['isPassengerNoShow'] as bool?,
      cancellationReason: json['cancellationReason'] as String?,
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      driverFeedback: json['driverFeedback'] as String?,
      driverRating: (json['driverRating'] as num?)?.toDouble(),
      incidentReport: json['incidentReport'] as String?,
      currentPassengerSequence:
          (json['currentPassengerSequence'] as num?)?.toInt(),
      encodedPolyline: json['encodedPolyline'] as String?,
      encodedDriverPolyline: json['encodedDriverPolyline'] as String?,
      passengers: (json['passengers'] as List<dynamic>?)
          ?.map((e) => TripPassengerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TripDetailsModelToJson(TripDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripCode': instance.tripCode,
      'driverId': instance.driverId,
      'driver': instance.driver?.toJson(),
      'rideRequestId': instance.rideRequestId,
      'rideType': instance.rideType,
      'status': instance.status,
      'vehicleId': instance.vehicleId,
      'pickupLocationName': instance.pickupLocationName,
      'pickupLatitude': instance.pickupLatitude,
      'pickupLongitude': instance.pickupLongitude,
      'dropoffLocationName': instance.dropoffLocationName,
      'dropoffLatitude': instance.dropoffLatitude,
      'dropoffLongitude': instance.dropoffLongitude,
      'arrivedAtPickupAt': instance.arrivedAtPickupAt?.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'baseFare': instance.baseFare,
      'perMinuteRate': instance.perMinuteRate,
      'perKilometerRate': instance.perKilometerRate,
      'totalDistance': instance.totalDistance,
      'totalDurationMinutes': instance.totalDurationMinutes,
      'surgeMultiplier': instance.surgeMultiplier,
      'waitingCharges': instance.waitingCharges,
      'bonusAmount': instance.bonusAmount,
      'totalFare': instance.totalFare,
      'tipAmount': instance.tipAmount,
      'driverEarnings': instance.driverEarnings,
      'paymentMethod': instance.paymentMethod,
      'isPaymentConfirmed': instance.isPaymentConfirmed,
      'routePath': instance.routePath,
      'isPassengerNoShow': instance.isPassengerNoShow,
      'cancellationReason': instance.cancellationReason,
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'driverFeedback': instance.driverFeedback,
      'driverRating': instance.driverRating,
      'incidentReport': instance.incidentReport,
      'currentPassengerSequence': instance.currentPassengerSequence,
      'encodedPolyline': instance.encodedPolyline,
      'encodedDriverPolyline': instance.encodedDriverPolyline,
      'passengers': instance.passengers?.map((e) => e.toJson()).toList(),
    };
