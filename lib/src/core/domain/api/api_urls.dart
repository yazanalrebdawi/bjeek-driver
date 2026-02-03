import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiUrls {
  ApiUrls._();
  static final String googleMapKey = dotenv.env['API_KEY'].toString();


  static final String domain = dotenv.env['DOMAIN'].toString();

  static final String baseUrl = "$domain/api";

  static final String appUrl = "$baseUrl/app";
  static final String hubUrl = "$domain/trip/hubs/trip";

  static final String tripService = "$domain/trip/services/app";
  static final String cityService = "$domain/trip/services/app/City";
  static final String paymentService = "$domain/payment/services/app";

  static final String documentService = "$domain/document";



  static final String otpService = "$appUrl/otp";
  static final String driverAvailabilityService = "$domain/trip/services/app/DriverAvailability";
  static final String rideRequestService = "$domain/trip/services/app/RideRequest";


  //>>>>>>>>>>>>>>>AUTH<<<<<<<<<<<<<<<<
  ///

  static final String connectToken = "$domain/connect/token";
  static final String sendOtp = "$otpService/send-otp";
  static final String getOtp =  "$otpService/otp";

  //>>>>>>>>>>>>>>>Trip<<<<<<<<<<<<<<<<

  static final String arriveAtPickupPoint ="$tripService/Trip/ArriveAtPickup";
  static final String startTrip ="$tripService/Trip/StartTrip";
  static final String completeTrip ="$tripService/Trip/CompleteTrip";
  static final String getCurrentTrip ="$tripService/Trip/GetCurrentTrip";

  //>>>>>>>>>>>city<<<<<<<<<<<<<<<<<<<
  static final String getAllCity ="$cityService/GetAll";

  //>>>>>>>>>>>vehicle<<<<<<<<<<<<<<<<<<<
  static final String getAllVehicleType ="$tripService/VehicleType/GetAll";
  static final String getAllVehicleModel ="$tripService/VehicleModel/GetByMakeId";
  static final String getAllVehicleManufacturer ="$tripService/Manufacturer/GetAll";
  static final String createVehicle ="$tripService/Vehicle/Create";


  //>>>>>>>>>>>>Document<<<<<<<<<<<<<<<<
  static final String uploadDocument ="$domain/document/api/DocumentUpload/Upload";
  static final String uploadListDocument ="$domain/document/api/DocumentUpload/UploadMultiple";
  static final String goOnline = "$driverAvailabilityService/GoOnline";
  static final String goOffline = "$driverAvailabilityService/GoOffline";
  static final String goOnBreak = "$driverAvailabilityService/GoOnBreak";
  static final String respondToRideRequest = "$rideRequestService/RespondToRequest";

  static final String filterDocument ='$tripService/VehicleDocument/Filter';
  static final String resubmitDocument ='$tripService/VehicleDocument/ResubmitDocument';

  //>>>>>>>>>>>>bank<<<<<<<<<<<<<<<<
  static final String getAllBanks ="$paymentService/Bank/GetAll";

  //>>>>>>>>>>payment account<<<<<
  static final String createPaymentAccount ="$paymentService/DriverPayment/CreateOrUpdateMyPaymentAccount";
  static final String getPaymentAccountDetails ="$paymentService/DriverPayment/GetMyPaymentAccountDetails";

  //>>>>>>>>>>driver<<<<<

  static final String getCurrentDriver ="$tripService/Driver/GetCurrentDriver";


  static final String getMyTrips = "$tripService/Trip/GetMyTrips";
  static final String getTripDetails = "$tripService/Trip/Get";


  static final String updateDriver = "$tripService/Driver/Update";

  static final String logout = "$appUrl/user-profile/logout-user";

}
