import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/theme/typography.dart';
import '../widgets/back_or_continue_buttons.dart';
import '../widgets/otp_count_down_widget.dart';
import '../widgets/otp_digit_widget.dart';

class LoginOtpScreen extends StatelessWidget {
  String phoneNumber;

  LoginOtpScreen({super.key, required this.phoneNumber});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc,AuthStates>(
        listener: (context,state){
          if(state is SuccessGetOtpState){
            ToastHelper.notificationToast(msg: "your otp is ${state.otp}");
          }
          if(state is ErrorLoginState){
            ToastHelper.notificationToast(msg: state.message);
          }
        },
        builder: (context,state){
          return Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 16.w,
                  vertical: 80.h,
                ),
                child: Column(
                  children: [
                    Text(
                      "add_otp".tr(namedArgs: {"number": phoneNumber}),
                      maxLines: 2,
                      style: AppTextStyles.getSemiBoldStyle(),
                    ),
                    SizedBox(height: 32.h),
                    OtpDigit(onCompleted: (otp){},controller: AuthBloc.get(context).otpController,),
                    SizedBox(height: 16.h),
                    OtpCountdownTimer(onResend: () {  }),
                    SizedBox(height: 16.h),
                    backOrContinueButtons(
                        context: context,
                        press: (){
                      AuthBloc.get(context).add(LoginEvent(phoneNumber: "+966$phoneNumber", code: AuthBloc.get(context).otpController.text));
                    })
                  ],
                ),
              ),
            ),
          );
        },
        );
  }
}
