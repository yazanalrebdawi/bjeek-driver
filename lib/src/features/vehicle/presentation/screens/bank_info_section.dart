import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';

class BankInfoSection extends StatelessWidget {
  const BankInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
          items: [],
          onChanged: (v) {},
          hintText: "bank_name".tr(),
        ),

        SizedBox(height: 15.h),

        CustomTextFormField(
          labelText: "account_holder_name".tr(),
        ),

        SizedBox(height: 15.h),

        CustomDropdown(
          items: [],
          onChanged: (v) {},
          label: "transfer_method".tr(),
        ),

        SizedBox(height: 15.h),

        CustomTextFormField(
          hintText: "iban_number".tr(),
        ),
        SizedBox(height: 170.h,),
        Align(
          alignment: AlignmentGeometry.bottomCenter,
          child: GradientElevatedButton(
            label: 'continue'.tr(),
            onPressed: () {
              VehicleBloc.get(
                context,
              ).add(ChangeStepEvent(index: VehicleBloc.get(context).activeStep + 1));
            },
            suffix: arrowContainer(),
          ),
        ),

      ],
    );
  }
}
