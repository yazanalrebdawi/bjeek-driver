abstract class AuthStates {}

class AuthInitState extends AuthStates{}




// -------------------- signUp ----------------

class LoadingSignUpState extends AuthStates {}

class ErrorSignUpState extends AuthStates {
  final String message;

  ErrorSignUpState({required this.message});
}

class SuccessSignUpState extends AuthStates {

}

// -------------------- Token Connect----------------

class LoadingLoginState extends AuthStates {}

class ErrorLoginState extends AuthStates {
  final String message;

  ErrorLoginState({required this.message});
}

class SuccessLoginState extends AuthStates {

}


// -------------------- get otp ----------------

class LoadingGetOtpState extends AuthStates {}

class ErrorGetOtpState extends AuthStates {
  final String message;

  ErrorGetOtpState({required this.message});
}

class SuccessGetOtpState extends AuthStates {
  final String otp;

  SuccessGetOtpState({required this.otp});
}




// -------------------- send otp ----------------

class LoadingSendOtpState extends AuthStates {}

class ErrorSendOtpState extends AuthStates {
  final String message;

  ErrorSendOtpState({required this.message});
}

class SuccessSendOtpState extends AuthStates {

  final int processType;

  SuccessSendOtpState(this.processType);
}

//---------------- all city ---------------


class LoadingGetAllCityState extends AuthStates {}

class ErrorGetAllCityState extends AuthStates {
  final String message;

  ErrorGetAllCityState({required this.message});
}

class SuccessGetAllCityState extends AuthStates {

  SuccessGetAllCityState();
}

// -------------------- logout ----------------
class LoadingLogoutState extends AuthStates {}

class ErrorLogoutState extends AuthStates {
  final String message;

  ErrorLogoutState({required this.message});
}

class SuccessLogoutState extends AuthStates {}