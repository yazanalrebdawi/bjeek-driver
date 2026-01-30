import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBorders {
  static OutlineInputBorder defaultBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
    );
  }

  static InputDecoration getDefaultInputDecoration({
    String? hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      contentPadding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      fillColor: AppColors.white,
      filled: true,
      hintText: hintText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: defaultBorder(),
      enabledBorder: defaultBorder(),
      focusedBorder: focusedBorder(),
      errorBorder: errorBorder(),
    );
  }

  static OutlineInputBorder focusedBorder({double? radius}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: const BorderSide(color: AppColors.primary500, width: 1.5),
    );
  }

  static OutlineInputBorder errorBorder({double? radius}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius ?? 12.r),
      borderSide: const BorderSide(color: AppColors.red, width: 1),
    );
  }

  static RoundedRectangleBorder buttonDefBorder() {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.sp));
  }

  static OutlinedBorder coloredBorderOutline({
    double? radius,
    Color? sideColor,
    double? width,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius ?? 12.r),
      side: BorderSide(
        width: width ?? 2.w,
        color: sideColor ?? AppColors.primary500,
      ),
    );
  }


  static OutlineInputBorder withoutBorder() {
    return  OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide.none,
    );
  }
}
