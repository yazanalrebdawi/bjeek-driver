import 'package:bot_toast/bot_toast.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';


class ToastHelper{

  static notificationToast( {required String msg}) {
    return BotToast.showNotification(
      duration: const Duration(seconds: 8),
      backgroundColor: AppColors.black500, //primary
      margin: EdgeInsets.all(20.w),
      contentPadding: EdgeInsets.symmetric(vertical: 5.h,horizontal: 10.w),
      borderRadius: 15.r,
      title: (_) => Text(
        msg,
        style: AppTextStyles.getMediumStyle(color: CupertinoColors.white),
      ),
      leading: (_) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: CircleAvatar(
            backgroundColor: Colors.black38,
            child: Icon(CupertinoIcons.mail,color: AppColors.white,),
          )
      ),
    );
  }

/*
  static notificationBodyToast({required String title,required String body}) {
    return BotToast.showNotification(
      duration: const Duration(seconds: 5),
      borderRadius: 20.r,
      backgroundColor: AppColors.black500,
      margin: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
      leading: (_) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Container(
            height: 40.h,width: 40.w,
            decoration: DecorationsHelper.circleImageBox(imagePath: AppAssets.greenLogo),
          )
      ),
      title: (_) => Text(
        title,
        style: StyleManager.getSemiBoldStyle(color: ColorsManager.white,fontSize: 15.sp),
      ),
      subtitle: (_) => Text(
        title,
        style: StyleManager.getMediumStyle(color: ColorsManager.white),
      ),
    );
  }
*/


}