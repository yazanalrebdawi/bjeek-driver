class ApiUrls {
  ApiUrls._();
  static final String googleMapKey = "";


  static final String domain = "https://micro.bjeek.com";
  static final String baseUrl = "$baseUrl/api";

  static final String appUrl = "$baseUrl/app";

  static final String tripService = "$domain/trip/services/app/Trip";
  static final String driverAvailabilityService = "$domain/trip/services/app/DriverAvailability";

  static final String arriveAtPickupPoint ="$tripService/ArriveAtPickup";
  static final String startTrip ="$tripService/StartTrip";
  static final String completeTrip ="$tripService/CompleteTrip";

  static final String goOnline = "$driverAvailabilityService/GoOnline";
  static final String goOffline = "$driverAvailabilityService/GoOffline";
  static final String goOnBreak = "$driverAvailabilityService/GoOnBreak";



}
