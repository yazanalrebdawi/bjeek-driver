import 'dart:math';

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget orContinueWithRow (){
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 24.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        lineWidget(begin: Alignment.centerLeft,end: Alignment.centerRight,),
        SizedBox(width: 8.w,),
        Text("or".tr(),style: AppTextStyles.getMediumStyle(),),
        SizedBox(width: 8.w,),
        lineWidget(begin: Alignment.centerRight,end: Alignment.centerLeft,),



      ],
    ),
  );
}
Widget lineWidget({double ? height , double ? width,
required Alignment begin,required Alignment end}){
  return Container(
    width: width ?? 150.w,
    height: height ?? 2.h,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColors.black,
          Colors.transparent,
        ],
        begin: begin ,
        end: end
      ),
    ),
  );

}