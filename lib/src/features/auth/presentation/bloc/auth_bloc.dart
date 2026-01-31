import 'package:driver_app/src/features/auth/data/models/city_model.dart';
import 'package:driver_app/src/features/auth/domain/usecase/auth_usecase.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network_exception/network_exceptions.dart';

class AuthBloc extends Bloc<AuthEvents, AuthStates> {
  AuthUseCase authUseCase;

  AuthBloc({required this.authUseCase}) : super(AuthInitState()) {
    on<SendOtpEvent>(sendOtp);
    on<LoginEvent>(login);
    on<SignUpEvent>(signUp);
    on<GetOtpEvent>(getOtp);
    on<GetAllCityEvent>(getAllCity);
    on<LogoutEvent>(logout);
  }

  static AuthBloc get(context) => BlocProvider.of(context);

  final otpController = TextEditingController();
  List<CityModel> citiesList = [];

  Future<void> login(LoginEvent event, Emitter<AuthStates> emit) async {
    emit(LoadingLoginState());
    final result = await authUseCase.connectToken(
      phoneNumber: event.phoneNumber,
      code: event.code,
    );
    result.fold(
      (failure) {
        emit(
          ErrorLoginState(message: NetworkExceptions.getErrorMessage(failure)),
        );
      },
      (msg) {
        emit(SuccessLoginState());
      },
    );
  }

  Future<void> signUp(SignUpEvent event, Emitter<AuthStates> emit) async {
    emit(LoadingSignUpState());
    print(event.docType);
    print(event.documentNumber);
    final result = await authUseCase.connectToken(
      fullName: event.fullName,
      phoneNumber: event.phoneNumber,
      code: event.code,
      cityId: event.cityId,
      nationalId: event.docType == 'national_id' ? event.documentNumber : null,
      iqamaNumber: event.docType == 'iqama_number' ? event.documentNumber : null,
      passport: event.docType == 'passport' ? event.documentNumber : null,
    );
    result.fold(
      (failure) {
        emit(
          ErrorSignUpState(message: NetworkExceptions.getErrorMessage(failure)),
        );
      },
      (msg) {
        emit(SuccessSignUpState());
      },
    );
  }

  Future<void> sendOtp(SendOtpEvent event, Emitter<AuthStates> emit) async {
    emit(LoadingSendOtpState());
    final result = await authUseCase.sendOtp(
      phoneNumber: event.phoneNumber,
      processType: event.processType,
    );
    result.fold(
      (failure) {
        emit(
          ErrorSendOtpState(
            message: NetworkExceptions.getErrorMessage(failure),
          ),
        );
      },
      (_) {
        emit(SuccessSendOtpState(event.processType));
        add(GetOtpEvent(phoneNumber: event.phoneNumber));
      },
    );
  }

  Future<void> getOtp(GetOtpEvent event, Emitter<AuthStates> emit) async {
    emit(LoadingGetOtpState());
    final result = await authUseCase.getOtp(phoneNumber: event.phoneNumber);
    result.fold(
      (failure) {
        emit(
          ErrorGetOtpState(message: NetworkExceptions.getErrorMessage(failure)),
        );
      },
      (otp) {
        otpController.text = otp;
        emit(SuccessGetOtpState(otp: otp));
      },
    );
  }

  Future<void> getAllCity(
    GetAllCityEvent event,
    Emitter<AuthStates> emit,
  ) async {
    emit(LoadingGetAllCityState());
    final result = await authUseCase.getAllCity();
    result.fold(
      (error) {
        emit(
          ErrorGetAllCityState(
            message: NetworkExceptions.getErrorMessage(error),
          ),
        );
      },
      (list) {
        citiesList = list;
        emit(SuccessGetAllCityState());
      },
    );
  }

  String? extractVerificationCode(String text) {
    final regex = RegExp(r'\b\d{6}\b');
    final match = regex.firstMatch(text);

    if (match != null) {
      return match.group(0);
    }
    return null;
  }

  Future<void> logout(
    LogoutEvent event,
    Emitter<AuthStates> emit,
  ) async {
    emit(LoadingLogoutState());
    try {
      final result = await authUseCase.logout();
      result.fold(
        (failure) {
          emit(
            ErrorLogoutState(
              message: NetworkExceptions.getErrorMessage(failure),
            ),
          );
        },
        (_) {
          emit(SuccessLogoutState());
        },
      );
    } catch (e, stackTrace) {
      emit(
        ErrorLogoutState(
          message: 'حدث خطأ غير متوقع: $e',
        ),
      );
    }
  }
}
