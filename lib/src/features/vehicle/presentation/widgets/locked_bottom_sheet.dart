import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/typography.dart';

Widget lockedBottomSheet(BuildContext context) {
  return Container(
    height: 153.h,
    width:  390.w,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
    decoration: AppDecorations.topBorderDecoration(),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 54.h,
          width: 358.w,
          padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 16.h),
          decoration: AppDecorations.defContainerBorder(
            color: AppColors.lightYellow,
            borderColor: AppColors.yellow,
            radius: 12.r
          ),
          child: Text('under_review'.tr(),textAlign: TextAlign.center,style: AppTextStyles.getRegularStyle(fontSize: 14.sp,color: AppColors.brown),),
        ),
        SizedBox(height: 10.h,),
        Text('changes_request'.tr(),
          style: AppTextStyles.getBoldStyle(color: AppColors.medGray,fontSize: 12.sp),
        ),
        SizedBox(height: 20.h,),
      ],
    ),
  );
}
