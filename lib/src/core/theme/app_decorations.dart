import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class AppDecorations {

  static Decoration defButtonDecoration = BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        AppColors.primary600,
        AppColors.primary400,
        AppColors.primary500,
        AppColors.primary600,
        AppColors.primary700,


      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16.r),
    boxShadow: [
      BoxShadow(
        color: AppColors.black.withOpacity(0.2),
        blurRadius: 6,
        offset: const Offset(0, 4),
      ),
    ],
  );


  static BoxDecoration circleDecoration({Color ? color})=>BoxDecoration(
    shape: BoxShape.circle,
    color: color ?? AppColors.white,
    boxShadow: [
      BoxShadow(
        color: AppColors.black.withOpacity(0.1),
        blurRadius: 10,
        offset: const Offset(0, 5),
        spreadRadius: 0
      ),
    ],
  );


  static BoxDecoration defContainerBorder({Color ? borderColor, double ? borderThick,double ? radius}){
    return  BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(radius ?? 16.r),
      border: Border.all(
        color: borderColor ?? AppColors.borderColor,
        width: borderThick ?? 1,
      ),

    );
  }





}

