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


  static BoxDecoration circleShadowDecoration({Color ? color})=>BoxDecoration(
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

  static BoxDecoration circleDecoration({Color ? color})=>BoxDecoration(
    shape: BoxShape.circle,
    color: color ?? AppColors.white,
  );


  static BoxShadow stepShadow = BoxShadow(
  color: AppColors.black.withOpacity(0.1),
  blurRadius: 10,
  offset: const Offset(0, 5),
  spreadRadius: 0
  );


  static BoxDecoration defContainerBorder({Color ? color,Color ? borderColor, double ? borderThick,double ? radius}){
    return  BoxDecoration(
      color: color ?? AppColors.white,
      borderRadius: BorderRadius.circular(radius ?? 16.r),
      border: Border.all(
        color: borderColor ?? AppColors.borderColor,
        width: borderThick ?? 1,
      ),
    );
  }

  static BoxDecoration topBorderDecoration({Color ? color , Color ? borderColor}){
    return BoxDecoration(
      color: color ?? AppColors.white,
      border: Border(
          top: BorderSide(
              width: 1,
              color: borderColor ?? AppColors.borderColor
          )
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.2),
          blurRadius: 24,
          offset: const Offset(0, -4),
        ),
      ],
    );
  }




  static BoxDecoration drawerDecoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.only(
      topRight: Radius.circular(32.r),
      bottomRight: Radius.circular(32.r),
    ),
    border: Border.fromBorderSide(
      BorderSide(color: AppColors.borderColor, width: 1),
    ),
  );


  static BoxDecoration profileImageDeco(){
    return BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(24.r),
      border: Border.all(
        width: 4,
        color: const Color(0xFFF1F5F9),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.10),
          offset: const Offset(0, 4),
          blurRadius: 6,
          spreadRadius: -4,
        ),
        BoxShadow(
          color: AppColors.black.withOpacity(0.10),
          offset: const Offset(0, 10),
          blurRadius: 15,
          spreadRadius: -3,
        ),
      ],
    );
  }

  static BoxDecoration shadowCircularBorder({
    Color? color,
    double? radius,
    Color? borderColor,
    double? borderWidth,
  }) {
    return BoxDecoration(
      color: color ?? AppColors.white,
      borderRadius: BorderRadius.circular(radius ?? 16.r),
      border: borderColor != null
          ? Border.all(color: borderColor, width: borderWidth ?? 1)
          : null,
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.05),
          blurRadius: 2,
          offset: const Offset(0, 1),
        ),
        BoxShadow(
          color: AppColors.black.withOpacity(0.1),
          blurRadius: 24,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

