import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiUrls {
  ApiUrls._();
  static final String googleMapKey = dotenv.env['API_KEY'].toString();


  static final String domain = dotenv.env['DOMAIN'].toString();

  static final String baseUrl = "$domain/api";

  static final String appUrl = "$baseUrl/app";
  static final String hubUrl = "$domain/trip/hubs/trip";

  static final String tripService = "$domain/trip/services/app/Trip";
  static final String otpService = "$appUrl/otp";
  static final String driverAvailabilityService = "$domain/trip/services/app/DriverAvailability";
  static final String rideRequestService = "$domain/trip/services/app/RideRequest";



  //>>>>>>>>>>>>>>>AUTH<<<<<<<<<<<<<<<<
  ///

  static final String connectToken = "$domain/connect/token";
  static final String sendOtp = "$otpService/send-otp";
  static final String getOtp =  "$otpService/otp";

  //>>>>>>>>>>>>>>>Trip<<<<<<<<<<<<<<<<

  static final String arriveAtPickupPoint ="$tripService/ArriveAtPickup";
  static final String startTrip ="$tripService/StartTrip";
  static final String completeTrip ="$tripService/CompleteTrip";

  static final String goOnline = "$driverAvailabilityService/GoOnline";
  static final String goOffline = "$driverAvailabilityService/GoOffline";
  static final String goOnBreak = "$driverAvailabilityService/GoOnBreak";
  static final String respondToRideRequest = "$rideRequestService/RespondToRequest";



}
