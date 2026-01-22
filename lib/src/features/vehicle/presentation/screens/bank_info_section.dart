import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import '../../../../core/helpers/input_formater_helper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';

class BankInfoSection extends StatelessWidget {
  BankInfoSection({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final bloc = VehicleBloc.get(context);

    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "bank_info".tr(),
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
            items: bloc.banksList,
            currentValue: bloc.bankName,
            readOnly: bloc.isStepsLocked,
            onChanged: (v) {
              bloc.bankName = v;
            },
            hintText: "bank_name".tr(),
            validator: (v) =>
                ValidatorManager.requiredField(v, "bank_name".tr()),
          ),

          SizedBox(height: 15.h),

          CustomTextFormField(
            readOnly: bloc.isStepsLocked,
            controller: bloc.accountHolderNameController,
            labelText: "account_holder_name".tr(),
            validator: (v) =>
                ValidatorManager.requiredField(v, "account_holder_name".tr()),
          ),

          SizedBox(height: 15.h),

          CustomTextFormField(
            readOnly: bloc.isStepsLocked,
            controller: bloc.ibanNumberController,
            hintText: "iban_number".tr(),
            inputFormater: [IbanTextInputFormatter()],
            validator: (v) => ValidatorManager.ibanNumber(v),
          ),
          SizedBox(height: 220.h),
          Row(
            children: [
              Expanded(
                child: GradientElevatedButton(
                  height: 64.h,width: 167.w,
                  label: 'skip'.tr(),
                  onPressed: () {
                    bloc.add(LockStepsEvent());
                    ///todo go to the home screen
                  },
                ),
              ),
              SizedBox(width: 25.w),
              Expanded(
                child: GradientElevatedButton(
                  height: 64.h,width: 167.w,
                  label: 'send'.tr(),
                  onPressed: () {
                    if(bloc.isStepsLocked==false) {
                      if (formKey.currentState!.validate()) {
                        bloc.add(CreatePaymentAccountEvent());

                        ///todo go to the home screen
                      }
                    }
                  },
                  suffix: arrowContainer(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
