import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/typography.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/widgets/custom_text_form_field.dart';

Widget numberRowWidget({required TextEditingController phoneController,required TextEditingController numCodeController}){
  return Row(
    children: [
    Expanded(
      flex: 2,
      child: CustomTextFormField(
        controller: phoneController,
        hintText: "add_phone_number".tr(),
        validator: (value)=> ValidatorManager.phone(value),
        keyboardType: TextInputType.phone,
      ),
    ),
    SizedBox(width: 8.w,),
    Expanded(
      flex: 1,
      child: CustomTextFormField(
        contentPadding: EdgeInsetsGeometry.symmetric(vertical: 12.h,horizontal: 5.w),
        suffixIcon: Image.asset(AppAssets.saudiFlag),
        controller: numCodeController,
        style: AppTextStyles.getMediumStyle(fontSize: 16.sp),
        readOnly: true,
      ),
    )
  ],);
}