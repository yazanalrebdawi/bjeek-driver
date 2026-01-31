import 'dart:math';

import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:driver_app/src/core/widgets/custom_drop_down.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:driver_app/src/features/vehicle/domain/entity/vehicle_entity.dart';
import 'package:driver_app/src/features/vehicle/presentation/service/cashed_status.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/input_formater_helper.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';

class VehicleBasicInfo extends StatelessWidget {
  VehicleBasicInfo({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    VehicleBloc bloc = VehicleBloc.get(context);

    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "vehicle_info".tr(),
            style: AppTextStyles.getBoldStyle(fontSize: 26.sp),
          ),
          SizedBox(height: 3.h),
          Text(
            "ensure_details".tr(),
            style: AppTextStyles.getBoldStyle(
              color: AppColors.gray500,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 30.h),
          CustomDropdown(
            items: bloc.brandsList,
            readOnly: bloc.isStepsLocked,
            onChanged: (v) {
              bloc.vehicleManufacturer = v;
              bloc.add(GetAllModelsEvent(v));
            },
            label: "manufacturer".tr(),
            currentValue: bloc.vehicleManufacturer,
            validator: (v) =>
                ValidatorManager.requiredField(v, "manufacturer".tr()),
          ),
          16.sizedH,
          CustomDropdown(
            items: bloc.modelsList,
            readOnly: bloc.isStepsLocked,
            onChanged: (v) {
              bloc.vehicleModel = v;
            },
            label: "vehicle_model".tr(),
            currentValue: bloc.vehicleModel,
            validator: (v) =>
                ValidatorManager.requiredField(v, "vehicle_model".tr()),
          ),
          16.sizedH,
          CustomTextFormField(
            readOnly: bloc.isStepsLocked,
            labelText: "vehicle_color".tr(),
            controller: bloc.vehicleColorController,
            validator: (v) =>
                ValidatorManager.requiredField(v, "vehicle_color".tr()),
          ),
          16.sizedH,
          CustomTextFormField(
            readOnly: bloc.isStepsLocked,
            labelText: "vehicle_number".tr(),
            controller: bloc.vehicleNumberController,
            keyboardType: TextInputType.text,
            inputFormater: [UpperCaseTextFormatter()],
            validator: (v) => ValidatorManager.validateSaudiPlate(v),
          ),
          16.sizedH,
          CustomTextFormField(
            readOnly: bloc.isStepsLocked,
            labelText: "vehicle_structure_num".tr(),
            inputFormater: [UpperCaseTextFormatter()],
            controller: bloc.vehicleStructureNumController,
            keyboardType: TextInputType.text,
            validator: (v) => ValidatorManager.validateSaudiVIN(v),
          ),
          16.sizedH,
          CustomDropdown(
            readOnly: bloc.isStepsLocked,
            items: bloc.typesList,
            onChanged: (v) {
              bloc.vehicleType = v;
            },
            currentValue: bloc.vehicleType,
            validator: (v) => ValidatorManager.requiredField(v, "vehicle_type".tr()),
            label: "vehicle_type".tr(),
          ),
          16.sizedH,
          CustomTextFormField(
            readOnly: bloc.isStepsLocked,
            labelText: "manufacture_year".tr(),
            keyboardType: TextInputType.number,
            controller: bloc.manufactureYearController,
            validator: (v) => ValidatorManager.validateYear(v),
          ),
          SizedBox(height: 20.h),
          if (bloc.isStepsLocked == false)
            Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: GradientElevatedButton(
                label: 'continue'.tr(),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    bloc.lastCompleteStep = max(bloc.lastCompleteStep, bloc.activeStep);
                    bloc.add(ChangeStepEvent(index: bloc.activeStep + 1));
                    bloc.add(UpdateVehicleEvent(
                        bloc.vehicle.copyWith(
                            vehicleManufacturerId: bloc.vehicleManufacturer,
                            vehicleModelId: bloc.vehicleModel,
                            vehicleTypeId:  bloc.vehicleType,
                            vehicleNumber: bloc.vehicleNumberController.text,
                            vinNumber: bloc.vehicleStructureNumController.text,
                            color:  bloc.vehicleColorController.text,
                            year: bloc.manufactureYearController.text
                        )
                    ));
                  }
                },
                suffix: arrowContainer(),
              ),
            ),
          SizedBox(height: 50.h),
        ],
      ),
    );
  }
}
