import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:driver_app/src/core/widgets/custom_drop_down.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';

class VehicleBasicInfo extends StatelessWidget {
  VehicleBasicInfo({super.key});

  final formKey = GlobalKey<FormState>();



  final TextEditingController vehicleColorController = TextEditingController();
  final TextEditingController vehicleNumberController = TextEditingController();
  final TextEditingController vehicleStructureNumController = TextEditingController();
  final TextEditingController manufactureYearController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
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
            items: VehicleBloc.get(context).brands,
            onChanged: (v) {
              VehicleBloc.get(context).manufacturer = v;
              VehicleBloc.get(context).add(FetchModelsEvent(v));
            },
            label: "manufacturer".tr(),
            currentValue: VehicleBloc.get(context).manufacturer,
            validator: (v) => ValidatorManager.requiredField(v, "manufacturer".tr()),
          ),
          SizedBox(height: 15.h),
          CustomDropdown(
            items:  VehicleBloc.get(context).models,
            onChanged: (v) {
              VehicleBloc.get(context).model=v;
            },
            label: "vehicle_model".tr(),
            currentValue: VehicleBloc.get(context).model,
            validator: (v) => ValidatorManager.requiredField(v, "vehicle_model".tr()),
          ),
          SizedBox(height: 15.h),
          CustomTextFormField(
            labelText: "vehicle_color".tr(),
            controller: vehicleColorController,
            validator: (v) => ValidatorManager.requiredField(v, "vehicle_color".tr()),
          ),
          SizedBox(height: 15.h),
          CustomTextFormField(
            labelText: "vehicle_number".tr(),
            controller: vehicleNumberController,
            keyboardType: TextInputType.number,
            validator: (v) => ValidatorManager.validateSaudiPlate(v),
          ),
          SizedBox(height: 15.h),
          CustomTextFormField(
            labelText: "vehicle_structure_num".tr(),
            controller: vehicleNumberController,
            keyboardType: TextInputType.number,
            validator: (v) => ValidatorManager.validateSaudiVIN(v),
          ),
          SizedBox(height: 15.h),
          CustomDropdown(
            items:  VehicleBloc.get(context).types,
            onChanged: (v) {
              VehicleBloc.get(context).type=v;
            },
            currentValue: VehicleBloc.get(context).type,
            validator: (v) => ValidatorManager.requiredField(v, "vehicle_type".tr()),
            label: "vehicle_type".tr(),
          ),
          SizedBox(height: 15.h),
          CustomTextFormField(
            labelText: "manufacture_year".tr(),
            keyboardType: TextInputType.number,
            controller: manufactureYearController,
            validator: (v) => ValidatorManager.validateYear(v),
          ),
          SizedBox(height: 20.h),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: GradientElevatedButton(
              label: 'continue'.tr(),
              onPressed: () {
                if(formKey.currentState!.validate()){
                  VehicleBloc.get(context).add(
                    ChangeStepEvent(index: VehicleBloc.get(context).activeStep + 1),
                  );
                }
              },
              suffix: arrowContainer(),
            ),
          ),
          SizedBox(height: 30.h),

        ],
      ),
    );
  }
}
