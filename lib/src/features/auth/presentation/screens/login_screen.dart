import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/buttons/custom_elevated_button.dart';
import '../../../../core/widgets/buttons/gardinate_elevated_button.dart';
import '../widgets/login_widgets/continue_with_buttons.dart';
import '../widgets/login_widgets/create_account_phrase.dart';
import '../widgets/login_widgets/line_widget.dart';
import '../widgets/login_widgets/phone_number_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final formKey = GlobalKey<FormState>();

  var phoneController = TextEditingController();
  var numCodeController = TextEditingController(text: "966+");

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc,AuthStates>(
        listener: (context,state){
          if(state is SuccessSendOtpState){
            if(state.processType==1) {
              context.push(
                  RoutesPath.loginOtpPage, extra: phoneController.text);
            }
          }
          if(state is ErrorSendOtpState){
            ToastHelper.notificationToast(msg: state.message);
          }

        },
        builder: (context,state){
          return Scaffold(
            appBar: AppBar(
              toolbarHeight: 100.h,
              title: Text(
                "login".tr(),
                style: AppTextStyles.getSemiBoldStyle(),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: AppPaddings.defaultScreen,
                child: Column(
                  children: [
                    Form(
                      key: formKey,
                      child: numberRowWidget(
                        phoneController: phoneController,
                        numCodeController: numCodeController,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    GradientElevatedButton(
                      label: "continue".tr(),
                      fullWidth: true,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          AuthBloc.get(context).add(SendOtpEvent(phoneNumber: "+966${phoneController.text}",processType: 1));
                        }
                      },
                      suffix: Container(
                        width: 32.w,
                        height: 32.h,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(8.r)
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    orContinueWithRow(),
                    continueWithGoogle(),
                    continueWithFacebook(),
                    continueWithApple(),

                    createAccountPhrase(context: context),
                  ],
                ),
              ),
            ),
          );
        },
    );
  }
}
