import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/widgets/app_loading.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:driver_app/src/features/auth/presentation/widgets/login_widgets/login_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:swipe_to_complete/view/swiper_widget.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/theme/typography.dart';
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
    return BlocConsumer<AuthBloc, AuthStates>(
      listener: (context, state) {
        if (state is SuccessSendOtpState) {
          if (state.processType == 1) {
            context.push(RoutesPath.loginOtpPage, extra: phoneController.text);
          }
        }
        if (state is ErrorSendOtpState) {
          ToastHelper.notificationToast(msg: state.message);
        }
      },
      builder: (context, state) {
        return AppLoading(
                    isLoading: state is LoadingSendOtpState,

          child: Scaffold(
            appBar: AppBar(
              toolbarHeight: 80.h,
              title: Text("login".tr(), style: AppTextStyles.getSemiBoldStyle()),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: AppPaddings.defaultScreen,
                child: Column(
                  children: [
                    SizedBox(height: 10.h),
                    Form(
                      key: formKey,
                      child: PhoneNumberField(
                        phoneController: phoneController,
                        numCodeController: numCodeController,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    loginButton(
                      context: context,
                      phoneController: phoneController,
                      formKey: formKey,
                    ),
                    orContinueWithRow(),
                    continueWithGoogle(),
                    continueWithFacebook(),
                    continueWithApple(),
                    SizedBox(height: 20.h),
          
          
                    createAccountPhrase(context: context),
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
