import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBorders{

  static OutlineInputBorder defaultBorderFields() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide.none
    );
  }

  static RoundedRectangleBorder buttonDefBorder(){
    return  RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.sp),
    );
  }


  static OutlineInputBorder errorBorder({double? radius}){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius ?? 15.r),
      borderSide: BorderSide(color: AppColors.red),
    );
  }


  static OutlinedBorder coloredBorderOutline({double? radius,Color? sideColor}){
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius ?? 12.r),
      side: BorderSide(
        width: 2.w,
        color: sideColor ?? AppColors.primary500
      )

    );
  }








}