import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

Widget backArrowButton ({required BuildContext context,double ? height, double ? width}){
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 10.w),
    width: 52.w,height: 52.h,
    decoration: AppDecorations.circleShadowDecoration(),
    child: Center(
      child: IconButton(onPressed: (){
        context.pop();
      }, icon: Icon(Icons.arrow_back,color: AppColors.black,)),
    ),
  );
}