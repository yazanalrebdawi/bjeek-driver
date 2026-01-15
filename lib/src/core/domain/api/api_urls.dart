class ApiUrls {
  ApiUrls._();
  static final String googleMapKey = "";


  static final String domain = "https://micro.bjeek.com";
  static final String baseUrl = "$domain/api";

  static final String appUrl = "$baseUrl/app";

  static final String tripService = "$domain/trip/services/app/Trip";
  static final String cityService = "$domain/trip/services/app/City";


  static final String otpService = "$appUrl/otp";


  //>>>>>>>>>>>>>>>AUTH<<<<<<<<<<<<<<<<
  ///

  static final String connectToken = "$domain/connect/token";
  static final String sendOtp = "$otpService/send-otp";
  static final String getOtp =  "$otpService/otp";

  //>>>>>>>>>>>>>>>Trip<<<<<<<<<<<<<<<<

  static final String arriveAtPickupPoint ="$tripService/ArriveAtPickup";
  static final String startTrip ="$tripService/StartTrip";
  static final String completeTrip ="$tripService/CompleteTrip";

  //>>>>>>>>>>>city<<<<<<<<<<<<<<<<<<<
  static final String getAllCity ="$cityService/GetAll";

  //>>>>>>>>>>>vehicle<<<<<<<<<<<<<<<<<<<
  static final String getAllVehicleType ="$domain/trip/services/app/VehicleType/GetAll";
  static final String getAllVehicleModel ="$domain/trip/services/app/VehicleModel/GetByMakeId";
  static final String getAllVehicleManufacturer ="$domain/trip/services/app/Manufacturer/GetAll";
  static final String createVehicle ="$domain/trip/services/app/Vehicle/Create";





}
