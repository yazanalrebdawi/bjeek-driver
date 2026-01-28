import 'package:driver_app/src/core/routes/routes_config.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/core/widgets/app_loading.dart';
import 'package:driver_app/src/core/widgets/back_arrow_button.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_events.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:network/extensions/string_extension.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/theme/typography.dart';
import '../../../splash/presentation/bloc/app_bloc.dart';
import '../widgets/back_or_continue_buttons.dart';
import '../widgets/otp_count_down_widget.dart';
import '../widgets/otp_digit_widget.dart';

class LoginOtpScreen extends StatelessWidget {
  String phoneNumber;

  LoginOtpScreen({super.key, required this.phoneNumber});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthStates>(
          listener: (context, state) {
            if (state is SuccessGetOtpState) {
              ToastHelper.notificationToast(msg: "your otp is ${state.otp}");
            }
            if (state is ErrorLoginState) {
              ToastHelper.notificationToast(msg: state.message);
            }
            if (state is SuccessLoginState) {
              AppBloc.get(context).add(GetCurrentDriverEvent(cashNewVales: true));
            }
          },
        ),
        BlocListener<AppBloc, AppStates>(
          listener: (context, state) {
            if (state is SuccessGetCurrentDriver) {
              if (state.status == 5) { //active
                context.go(RoutesPath.mapPage);
              }///todo block and suspend user
              else {
                context.go(RoutesPath.addVehicleInfoScreen, extra: 'login');
              }
            }
          },
        ),
      ],
      child: BlocBuilder<AuthBloc, AuthStates>(
        builder: (context, state) {
          return AppLoading(
            isLoading: state is LoadingLoginState,
            child: Scaffold(
              body: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    vertical: 50.h,
                    horizontal: 12.w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      backArrowButton(context: context),
                      SizedBox(height: 30.h),
                      Text(
                        "confirm_otp".tr(),
                        style: AppTextStyles.getBoldStyle(),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "add_otp".tr(
                          namedArgs: {
                            "number": "*****966${phoneNumber.getFirst4Chars}+",
                          },
                        ),
                        maxLines: 2,
                        style: AppTextStyles.getRegularStyle(),
                      ),
                      SizedBox(height: 32.h),
                      OtpDigit(
                        onCompleted: (otp) {
                          /*   AuthBloc.get(context).add(
                          LoginEvent(
                            phoneNumber: "+966$phoneNumber",
                            code: AuthBloc.get(context).otpController.text,
                          ),
                        );*/
                        },
                        controller: AuthBloc.get(context).otpController,
                      ),
                      SizedBox(height: 16.h),
                      OtpCountdownTimer(
                        onResend: () {
                          AuthBloc.get(
                            context,
                          ).add(GetOtpEvent(phoneNumber: "+966$phoneNumber"));
                        },
                      ),
                      SizedBox(height: 16.h),
                      backOrContinueButtons(
                        context: context,
                        press: () {
                          AuthBloc.get(context).add(
                            LoginEvent(
                              phoneNumber: "+966$phoneNumber",
                              code: AuthBloc.get(context).otpController.text,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );

  }
}

// BlocConsumer<AuthBloc, AuthStates>(
//       listener: (context, state) {
//         if (state is SuccessGetOtpState) {
//           ToastHelper.notificationToast(msg: "your otp is ${state.otp}");
//         }
//         if (state is ErrorLoginState) {
//           ToastHelper.notificationToast(msg: state.message);
//         }
//         if (state is SuccessLoginState) {
//           AppBloc.get(context).add(GetCurrentDriverEvent());
//           context.go(RoutesPath.mapPage);
//         }
//       },
//       builder: (context, state) {
//         return AppLoading(
//           isLoading: state is LoadingLoginState,
//           child: Scaffold(
//             body: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsetsGeometry.symmetric(
//                   vertical: 50.h,
//                   horizontal: 12.w,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     backArrowButton(context: context),
//                     SizedBox(height: 30.h),
//                     Text(
//                       "confirm_otp".tr(),
//                       style: AppTextStyles.getBoldStyle(),
//                     ),
//                     SizedBox(height: 10.h),
//                     Text(
//                       "add_otp".tr(
//                         namedArgs: {
//                           "number": "*****966${phoneNumber.getFirst4Chars}+",
//                         },
//                       ),
//                       maxLines: 2,
//                       style: AppTextStyles.getRegularStyle(),
//                     ),
//                     SizedBox(height: 32.h),
//                     OtpDigit(
//                       onCompleted: (otp) {
//                         /*   AuthBloc.get(context).add(
//                           LoginEvent(
//                             phoneNumber: "+966$phoneNumber",
//                             code: AuthBloc.get(context).otpController.text,
//                           ),
//                         );*/
//                       },
//                       controller: AuthBloc.get(context).otpController,
//                     ),
//                     SizedBox(height: 16.h),
//                     OtpCountdownTimer(
//                       onResend: () {
//                         AuthBloc.get(
//                           context,
//                         ).add(GetOtpEvent(phoneNumber: "+966$phoneNumber"));
//                       },
//                     ),
//                     SizedBox(height: 16.h),
//                     backOrContinueButtons(
//                       context: context,
//                       press: () {
//                         AuthBloc.get(context).add(
//                           LoginEvent(
//                             phoneNumber: "+966$phoneNumber",
//                             code: AuthBloc.get(context).otpController.text,
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );