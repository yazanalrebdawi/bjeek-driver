import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';


Widget greyLine(){
  return Container(
    width: 1.sw,
    height: 1.h,
    color: AppColors.borderColor,
  );
}

Widget phoneSuffix(){
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text("966+",style: AppTextStyles.getRegularStyle(color: AppColors.medGray),),
      SizedBox(width: 10.w,),
      SvgPicture.asset(AppAssets.saudiFlag,height: 18.h,width: 18.w,),
      SizedBox(width: 10.w,)
    ],
  );
}