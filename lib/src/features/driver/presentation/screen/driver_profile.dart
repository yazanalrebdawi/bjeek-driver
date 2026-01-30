import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_borders.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/auth/domain/usecase/auth_usecase.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/driver/data/models/driver_model.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_events.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/dependency_injection/service_locator.dart';
import '../../../../core/extensions/num_extenstion.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../splash/presentation/bloc/app_bloc.dart';
import '../../../splash/presentation/bloc/app_states.dart';
import '../widget/profile_widgets.dart';

class DriverProfile extends StatefulWidget {
  DriverProfile({super.key});

  @override
  State<DriverProfile> createState() => _DriverProfileState();
}

class _DriverProfileState extends State<DriverProfile> {
  final formKey = GlobalKey<FormState>();

  var fullNameController = TextEditingController();

  var phoneNumberController = TextEditingController();

  var numCodeController = TextEditingController(text: "966+");

  var documentNumController = TextEditingController();

  String? cityController;



  @override
  void initState() {
    super.initState();
    AppBloc.get(context).add(GetCurrentDriverEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_)=>AuthBloc(authUseCase: di<AuthUseCase>())..add(GetAllCityEvent()),
      child: BlocConsumer<AppBloc, AppStates>(
        listener: (context, state) async {
          if(state is UpdateDriverSuccessState){
            ToastHelper.notificationToast(msg: 'updated_successfully'.tr());
            AppBloc.get(context).add(GetCurrentDriverEvent());
          }

          if(state is UpdateDriverErrorState){
            ToastHelper.notificationToast(msg: state.error);
          }
        },
        builder: (context, state) {
          AppBloc bloc=AppBloc.get(context);
          fullNameController.text =  bloc.driverModel?.fullName ?? '';
          phoneNumberController.text = removeSaudiCode(bloc.driverModel?.mobileNumber ?? '') ;
          documentNumController.text =  bloc.driverModel?.nationalId ?? '';
          cityController =  bloc.driverModel?.cityId ?? '';

          return Scaffold(
            appBar: AppBar(
              toolbarHeight: 80.h,
              backgroundColor: AppColors.white,
              centerTitle: true,
              leading: IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(Icons.arrow_back, color: AppColors.black),
              ),
              shape: const Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 1),
              ),
              title: Text(
                'driver_info'.tr(),
                style: AppTextStyles.getBoldStyle(fontSize: 22.sp),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 25.h),
                      decoration: AppDecorations.defContainerBorder(),
                      child: Form(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        key: formKey,
                        child: Column(
                          children: [
                            SizedBox(height: 10.h),
                            CustomTextFormField(
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                              controller: fullNameController,
                              labelText: "full_name".tr(),
                              validator: (value) => ValidatorManager.requiredField(
                                value,
                                "full_name".tr(),
                              ),
                              inputBorder: AppBorders.withoutBorder(),
                              focusBorder: AppBorders.withoutBorder(),
                            ),
                            greyLine(),
                            20.sizedH,
                            CustomTextFormField(
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                              controller: phoneNumberController,
                              labelText: "phone_number".tr(),
                              validator: (value) => ValidatorManager.phone(value),
                              inputBorder: AppBorders.withoutBorder(),
                              suffixIcon: phoneSuffix(),
                              focusBorder: AppBorders.withoutBorder(),
                            ),
                            greyLine(),
                            20.sizedH,
                            CustomTextFormField(
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                              controller: documentNumController,
                              labelText: "national_number".tr(),
                              validator: (v) => ValidatorManager.documentNumberKSA(documentNumController.text, "national_id"),
                              keyboardType: TextInputType.number,
                              inputBorder: AppBorders.withoutBorder(),
                              focusBorder: AppBorders.withoutBorder(),
                            ),
                            greyLine(),
                            20.sizedH,
                            CustomDropdown(
                              borderColor: AppColors.white,
                              outlineInputBorder: AppBorders.withoutBorder(),
                             // currentValue: cityController,
                              label: "city".tr(),
                              validator: (value) => ValidatorManager.requiredField(value, 'city'.tr()),
                              items: AuthBloc.get(context).citiesList,
                              onChanged: (String value) {
                                print(value);
                                cityController = value;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 200.h,),
                    GradientElevatedButton(
                      label: "save_changes".tr(),
                      fullWidth: true,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                         DriverModel ? model = AppBloc.get(context).driverModel?.copyWith(
                            fullName: fullNameController.text,
                            mobileNumber: "+966${phoneNumberController.text}",
                            nationalId: documentNumController.text,
                            cityId: cityController,
                          );
                          AppBloc.get(context).add(
                            UpdateDriverEvent(model: model)
                          );

                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

String removeSaudiCode(String number) {
  if (number.isEmpty) return number;

  // حذف المسافات والرموز ما عدا +
  number = number.replaceAll(RegExp(r'[^\d+]'), '');

  // إذا يبدأ بـ +966
  if (number.startsWith('+966')) {
    number = number.substring(4);
  }
  // إذا يبدأ بـ 966 بدون +
  else if (number.startsWith('966')) {
    number = number.substring(3);
  }


  return number;
}


