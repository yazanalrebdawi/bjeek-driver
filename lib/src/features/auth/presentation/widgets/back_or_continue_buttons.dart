import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/buttons/custom_elevated_button.dart';
import '../bloc/auth_bloc.dart';

Widget backOrContinueButtons({required BuildContext context,required Function() press}){
  return  Row(
    children: [
      Expanded(
        child: CustomElevatedButton(
          width: 150.w,
          buttonColor: AppColors.grey500,
          textColor: AppColors.black,
          label: "back".tr(),
          onPressed: () {
            context.pop();
          },
          prefix: Icon(
            Icons.arrow_back,
            color: AppColors.black,
          ),
        ),
      ),
      SizedBox(width: 16.w),
      Expanded(
        child: CustomElevatedButton(
          width: 150.w,
          label: "continue".tr(),
          onPressed: press,
          suffix: Icon(
            Icons.arrow_forward,
            color: AppColors.white,
          ),
        ),
      ),


    ],
  );
}