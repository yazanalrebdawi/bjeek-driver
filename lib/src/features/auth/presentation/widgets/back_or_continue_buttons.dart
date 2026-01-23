import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/elevated_buttons/custom_elevated_button.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';

Widget backOrContinueButtons({required BuildContext context,required Function() press}){
  return  GradientElevatedButton(
    width: 80.w,
    label: "continue".tr(),
    onPressed: press,
    suffix: Icon(
      Icons.arrow_forward,
      color: AppColors.white,
    ),
  );
}