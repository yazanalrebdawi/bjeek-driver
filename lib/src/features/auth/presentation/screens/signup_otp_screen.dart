import 'package:driver_app/src/core/widgets/app_loading.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:network/extensions/string_extension.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/back_arrow_button.dart';
import '../../domain/entity/signup_entity.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_events.dart';
import '../bloc/auth_states.dart';
import '../widgets/back_or_continue_buttons.dart';
import '../widgets/otp_count_down_widget.dart';
import '../widgets/otp_digit_widget.dart';

class SignupOtpScreen extends StatelessWidget {
  SignupEntity signupEntity;

  SignupOtpScreen({super.key, required this.signupEntity});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthStates>(
      listener: (context, state) {
        if (state is SuccessGetOtpState) {
          ToastHelper.notificationToast(msg: "your otp is ${state.otp}");
        }
        if (state is ErrorSignUpState) {
          ToastHelper.notificationToast(msg: state.message);
        }
        if (state is SuccessSignUpState) {
          context.push(RoutesPath.addVehicleInfoScreen,extra: 'signup');
        }
      },
      builder: (context, state) {
        return AppLoading(
          isLoading: state is LoadingSignUpState,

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
                          "number":
                              "*****966${signupEntity.phoneNumber.getFirst4Chars}+",
                        },
                      ),
                      maxLines: 2,
                      style: AppTextStyles.getRegularStyle(),
                    ),
                    SizedBox(height: 32.h),
                    OtpDigit(
                      onCompleted: (otp) {
                        /*AuthBloc.get(context).add(
                          SignUpEvent(
                              code: AuthBloc.get(context).otpController.text,
                              phoneNumber: "+966${signupEntity.phoneNumber}",
                              fullName: signupEntity.fullName,
                              cityId: signupEntity.city,
                              documentNumber: signupEntity.documentNumber,
                              docType: signupEntity.docType
                          ),
                        );*/
                      },
                      controller: AuthBloc.get(context).otpController,
                    ),
                    SizedBox(height: 16.h),
                    OtpCountdownTimer(
                      onResend: () {
                        AuthBloc.get(context).add(
                          GetOtpEvent(
                            phoneNumber: "+966${signupEntity.phoneNumber}",
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16.h),
                    backOrContinueButtons(
                      context: context,
                      press: () {
                        AuthBloc.get(context).add(
                          SignUpEvent(
                            code: AuthBloc.get(context).otpController.text,
                            phoneNumber: "+966${signupEntity.phoneNumber}",
                            fullName: signupEntity.fullName,
                            cityId: signupEntity.city,
                            documentNumber: signupEntity.documentNumber,
                            docType: signupEntity.docType,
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
    );
  }
}
