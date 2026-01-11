import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/buttons/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/auth_events.dart';
import '../widgets/accept_terms_checkbox.dart';
import '../widgets/login_widgets/phone_number_field.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final formKey = GlobalKey<FormState>();

  var fullNameController = TextEditingController();
  var phoneNumberController = TextEditingController();
  var numCodeController = TextEditingController(text: "966+");
  var cityController = TextEditingController();
  bool termsAccept = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc,AuthStates>(
      listener: (context,state){
        if(state is SuccessSendOtpState){
          if(state.processType==2){
            context.push(RoutesPath.signupOtpPage,extra: phoneNumberController.text);
          }
        }


      },
      builder : (context,state){
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 100.h,
            title: Text(
              "create_account".tr(),
              style: AppTextStyles.getSemiBoldStyle(),
            ),
          ),
          body: Padding(
            padding: AppPaddings.defaultScreen,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    /*  CustomTextFormField(
                    controller: fullNameController,
                    hintText: "full_name".tr(),
                    validator: (value) => ValidatorManager.requiredField(value,"full_name".tr()),
                  ),
                  SizedBox(height: 10.h),*/
                    numberRowWidget(
                      phoneController: phoneNumberController,
                      numCodeController: numCodeController,
                    ),
                    /* SizedBox(height: 10.h),
                  CustomTextFormField(
                    controller: cityController,
                    hintText: "city".tr(),
                    validator: (value) => ValidatorManager.requiredField(value,'city'.tr()),
                  ),*/
                    SizedBox(height: 30.h),
                    acceptTermsCheckBox(termsAccept: termsAccept),
                    SizedBox(height: 300.h),
                    CustomElevatedButton(
                      label: "continue".tr(),
                      fullWidth: true,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          AuthBloc.get(context).add(SendOtpEvent(phoneNumber: "+966${phoneNumberController.text}",processType: 2));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}
