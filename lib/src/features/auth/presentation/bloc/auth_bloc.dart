import 'dart:math';
import 'package:driver_app/src/features/auth/domain/usecase/auth_usecase.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netwoek/network_exception/network_exceptions.dart';

class AuthBloc extends Bloc<AuthEvents, AuthStates> {
  AuthUseCase authUseCase;

  AuthBloc({required this.authUseCase}) : super(AuthInitState()) {
    on<SendOtpEvent>(sendOtp);
    on<LoginEvent>(login);
    on<getOtpEvent>(getOtp);
  }

  static AuthBloc get(context) => BlocProvider.of(context);

  final otpController = TextEditingController();

  Future<void> login(
    LoginEvent event,
    Emitter<AuthStates> emit,
  ) async {
    emit(LoadingLoginState());
    final result = await authUseCase.connectToken(
      phoneNumber: event.phoneNumber,
      code: event.code,
    );
    result.fold(
      (failure) {
        emit(
          ErrorLoginState(
            message: NetworkExceptions.getErrorMessage(failure),
          ),
        );
      },
      (msg) {
        emit(SuccessLoginState());
      },
    );
  }


  Future<void> signUp(
      SignUpEvent event,
      Emitter<AuthStates> emit,
      ) async {
    emit(LoadingSignUpState());
    final result = await authUseCase.connectToken(
      phoneNumber: event.phoneNumber,
      code: event.code,
      cityId: event.cityId,
      nationalId: event.nationalId,
      iqamaNumber: event.iqamaNumber,
      passport: event.passport
    );
    result.fold(
          (failure) {
        emit(
          ErrorSignUpState(
            message: NetworkExceptions.getErrorMessage(failure),
          ),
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
        add(getOtpEvent(phoneNumber: event.phoneNumber));
      },
    );
  }

  Future<void> getOtp(getOtpEvent event, Emitter<AuthStates> emit) async {
    emit(LoadingGetOtpState());
    final result = await authUseCase.getOtp(phoneNumber: event.phoneNumber);
    result.fold(
      (failure) {
        emit(
          ErrorGetOtpState(message: NetworkExceptions.getErrorMessage(failure)),

        );
        print(NetworkExceptions.getErrorMessage(failure));

      },
      (otp) {
        otpController.text = otp;
        emit(SuccessGetOtpState(otp: otp));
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
}
