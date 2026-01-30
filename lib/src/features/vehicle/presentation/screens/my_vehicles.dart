import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_events.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/extensions/num_extenstion.dart';
import '../../../../core/helpers/input_formater_helper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/utils/validator_manager.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../splash/presentation/bloc/app_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';

class DriverVehicles extends StatefulWidget {
  DriverVehicles({super.key});

  @override
  State<DriverVehicles> createState() => _DriverVehiclesState();
}

class _DriverVehiclesState extends State<DriverVehicles> {
  final bool readOnly = true;

  final TextEditingController vehicleManufacturer= TextEditingController();

  final TextEditingController vehicleType= TextEditingController();

  final TextEditingController  vehicleModel= TextEditingController();

  final TextEditingController vehicleColorController = TextEditingController();

  final TextEditingController vehicleNumberController = TextEditingController();

  final TextEditingController vehicleStructureNumController = TextEditingController();

  final TextEditingController manufactureYearController = TextEditingController();

  final TextEditingController vehicleFormNumber = TextEditingController();

  @override
  void initState() {
    super.initState();
    AppBloc.get(context).add(GetCurrentDriverEvent());
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        VehicleBloc vehicleBloc = VehicleBloc.get(context);
        AppBloc appBloc = AppBloc.get(context);
        vehicleManufacturer.text = appBloc.driverModel?.vehicleManufacturer ?? '';
        vehicleType.text = appBloc.driverModel?.vehicleType ?? '';

        vehicleModel.text = appBloc.driverModel?.vehicleModel ?? '';
        vehicleColorController.text = appBloc.driverModel?.vehicleColor ?? '';
        vehicleNumberController.text = appBloc.driverModel?.vehicleNumber ?? '';
        vehicleStructureNumController.text = appBloc.driverModel?.vinNumber ?? '';
        manufactureYearController.text = appBloc.driverModel?.vehicleYear?.toString() ?? '';
        vehicleFormNumber.text = appBloc.driverModel?.vehicleIstimaraNumber ?? '';

        return Scaffold(
          appBar:  AppBar(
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
              'vehicle_info'.tr(),
              style: AppTextStyles.getBoldStyle(fontSize: 22.sp),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
             padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
              child: Column(
                children: [
                  CustomTextFormField(
                    readOnly: readOnly,
                    onChanged: (v) {
                      vehicleBloc.vehicleManufacturer = v;
                    },
                    labelText: "manufacturer".tr(),
                    controller: vehicleManufacturer,
                    validator: (v) => ValidatorManager.requiredField(v, "manufacturer".tr()),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    onChanged: (v) {
                      vehicleBloc.vehicleModel = v;
                    },
                    labelText: "vehicle_model".tr(),
                    controller: vehicleModel,
                    validator: (v) => ValidatorManager.requiredField(v, "vehicle_model".tr()),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    labelText: "vehicle_color".tr(),
                    controller: vehicleColorController,
                    validator: (v) =>
                        ValidatorManager.requiredField(v, "vehicle_color".tr()),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    labelText: "vehicle_number".tr(),
                    controller: vehicleNumberController,
                    keyboardType: TextInputType.text,
                    inputFormater: [UpperCaseTextFormatter()],
                    validator: (v) => ValidatorManager.validateSaudiPlate(v),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    labelText: "vehicle_structure_num".tr(),
                    inputFormater: [UpperCaseTextFormatter()],
                    controller: vehicleStructureNumController,
                    keyboardType: TextInputType.text,
                    validator: (v) => ValidatorManager.validateSaudiVIN(v),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    onChanged: (v) {
                      vehicleBloc.vehicleType = v;
                    },
                    controller: vehicleType,
                    validator: (v) => ValidatorManager.requiredField(v, "vehicle_type".tr()),
                    labelText: "vehicle_type".tr(),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    labelText: "manufacture_year".tr(),
                    keyboardType: TextInputType.number,
                    controller: manufactureYearController,
                    validator: (v) => ValidatorManager.validateYear(v),
                  ),
                  16.sizedH,
                  CustomTextFormField(
                    readOnly: readOnly,
                    labelText: "vehicle_form_num".tr(),
                    keyboardType: TextInputType.number,
                    controller: vehicleFormNumber,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
