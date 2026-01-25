import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/widgets/app_loading.dart';
import 'package:driver_app/src/core/widgets/custom_drop_down.dart';
import 'package:driver_app/src/features/auth/domain/entity/signup_entity.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../bloc/auth_events.dart';
import '../widgets/signup_widget/accept_terms_checkbox.dart';
import '../widgets/login_widgets/login_button.dart';
import '../widgets/login_widgets/phone_number_field.dart';
import '../widgets/signup_widget/identity_type_row.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final formKey = GlobalKey<FormState>();

  var fullNameController = TextEditingController();
  var phoneNumberController = TextEditingController();
  var numCodeController = TextEditingController(text: "966+");
  var documentNumController = TextEditingController();
  String? cityController;
  String? docType;
  bool termsAccept = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthStates>(
      listener: (context, state) {
        if (state is SuccessSendOtpState) {
          if (state.processType == 2) {
            context.push(
              RoutesPath.signupOtpPage,
              extra: SignupEntity(
                fullName: fullNameController.text,
                phoneNumber: phoneNumberController.text,
                city: cityController.toString(),
                documentNumber: documentNumController.text,
                docType: docType.toString(),
              ),
            );
          }
        }
      },
      builder: (context, state) {
        return AppLoading(
                    isLoading: state is LoadingSendOtpState,

          child: Scaffold(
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
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  key: formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 10.h),
                      CustomTextFormField(
                        controller: fullNameController,
                        labelText: "full_name".tr(),
                        validator: (value) => ValidatorManager.requiredField(
                          value,
                          "full_name".tr(),
                        ),
                      ),
                      16.sizedH,
                      PhoneNumberField(
                        phoneController: phoneNumberController,
                        numCodeController: numCodeController,
                      ),
                      16.sizedH,
                      CustomDropdown(
                        currentValue: cityController,
                        label: "city".tr(),
                        validator: (value) =>
                            ValidatorManager.requiredField(value, 'city'.tr()),
                        items: AuthBloc.get(context).citiesList,
                        onChanged: (String value) {
                          cityController = value;
                        },
                      ),
                      16.sizedH,
                      identityTypeRow(
                        context: context,
                        documentNumController: documentNumController,
                        type: docType,
                        onTypeChanged: (v) => docType = v,
                      ),
                      SizedBox(height: 30.h),
                      GradientElevatedButton(
                        label: "continue".tr(),
                        fullWidth: true,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            AuthBloc.get(context).add(
                              SendOtpEvent(
                                phoneNumber: "+966${phoneNumberController.text}",
                                processType: 2,
                              ),
                            );
                          }
                        },
                        suffix: arrowContainer(),
                      ),
                      SizedBox(height: 30.h),
                      acceptTermsCheckBox(termsAccept: termsAccept),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
