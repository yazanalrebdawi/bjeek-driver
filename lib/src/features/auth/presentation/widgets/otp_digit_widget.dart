import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class OtpDigit extends StatelessWidget {
  final void Function(String)? onCompleted;
  final TextEditingController? controller;


  const OtpDigit({super.key, this.onCompleted,required this.controller});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width:  100.w,
      height: 60.h,
      textStyle: AppTextStyles.getMediumStyle(),
      decoration: BoxDecoration(
        color: AppColors.grey500,
        borderRadius: BorderRadius.circular(10.r),
      ),
    );


    final focusedTheme = PinTheme(
      width:  100.w,
      height: 60.h,
      textStyle: AppTextStyles.getMediumStyle(color: AppColors.primary500),
      decoration: BoxDecoration(
        color: AppColors.grey500,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.primary500,width: 2.w),
      ),
    );

    return Pinput(
      controller: controller,
      length: 6,
      onCompleted: onCompleted,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedTheme,
      submittedPinTheme: defaultPinTheme,
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            width: 2,
            height: 20,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
