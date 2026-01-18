class ApiUrls {
  ApiUrls._();
  static final String googleMapKey = "";


  static final String domain = "https://micro.bjeek.com";
  static final String baseUrl = "$domain/api";

  static final String appUrl = "$baseUrl/app";

  static final String tripService = "$domain/trip/services/app";
  static final String cityService = "$domain/trip/services/app/City";
  static final String paymentService = "$domain/payment/services/app";



  static final String otpService = "$appUrl/otp";


  //>>>>>>>>>>>>>>>AUTH<<<<<<<<<<<<<<<<
  ///

  static final String connectToken = "$domain/connect/token";
  static final String sendOtp = "$otpService/send-otp";
  static final String getOtp =  "$otpService/otp";

  //>>>>>>>>>>>>>>>Trip<<<<<<<<<<<<<<<<

  static final String arriveAtPickupPoint ="$tripService/Trip/ArriveAtPickup";
  static final String startTrip ="$tripService/Trip/StartTrip";
  static final String completeTrip ="$tripService/Trip/CompleteTrip";

  //>>>>>>>>>>>city<<<<<<<<<<<<<<<<<<<
  static final String getAllCity ="$cityService/GetAll";

  //>>>>>>>>>>>vehicle<<<<<<<<<<<<<<<<<<<
  static final String getAllVehicleType ="$tripService/VehicleType/GetAll";
  static final String getAllVehicleModel ="$tripService/VehicleModel/GetByMakeId";
  static final String getAllVehicleManufacturer ="$tripService/Manufacturer/GetAll";
  static final String createVehicle ="$tripService/Vehicle/Create";


  //>>>>>>>>>>>>Document<<<<<<<<<<<<<<<<
  static final String uploadDocument ="$domain/document/api/DocumentUpload/Upload";


  //>>>>>>>>>>>>bank<<<<<<<<<<<<<<<<
  static final String getAllBanks ="$paymentService/Bank/GetAll";

  //>>>>>>>>>>payment account<<<<<
  static final String createPaymentAccount ="$paymentService/DriverPayment/Create";



}
