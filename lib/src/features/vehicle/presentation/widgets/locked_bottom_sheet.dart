import 'package:driver_app/src/core/helpers/date_helper.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/typography.dart';

Widget getBottomSheet(BuildContext context) {
  VehicleBloc bloc = VehicleBloc.get(context);
  bool isLocked = bloc.isStepsLocked;
  int status = bloc.driverStatus;

  switch (status) {
    case 1:
      return lockedBottomSheet(context);
    case 2:
      return editBottomSheet(context);
    case 4:
      return inceptionBottomSheet(context);
    default:
      if (isLocked) {
        return lockedBottomSheet(context);
      }
      return const SizedBox.shrink();
  }
}

Widget lockedBottomSheet(BuildContext context) {
  return Container(
    height: 153.h,
    width: 390.w,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
    decoration: AppDecorations.topBorderDecoration(),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        bottomSheetContainer(text: 'under_review'.tr()),
        SizedBox(height: 10.h),
        Text(
          'changes_request'.tr(),
          style: AppTextStyles.getBoldStyle(
            color: AppColors.medGray,
            fontSize: 12.sp,
          ),
        ),
        SizedBox(height: 20.h),
      ],
    ),
  );
}

Widget inceptionBottomSheet(BuildContext context) {
  print(VehicleBloc.get(context).inceptionDate);
  String date = DateHelper.formatArabicDate(
    VehicleBloc.get(context).inceptionDate,
    context: context,
  );
  print(date);


  return Container(
    height: 153.h,
    width: 390.w,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
    decoration: AppDecorations.topBorderDecoration(),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        bottomSheetContainer(
          text: 'test_appointment'.tr(namedArgs: {"date": date}),
        ),
      ],
    ),
  );
}

Widget editBottomSheet(BuildContext context) {
  return Container(
    width: 390.w,
    padding: EdgeInsets.only(left: 16.w,right: 16.w, top: 12.h,bottom: 70.h),
    decoration: AppDecorations.topBorderDecoration(),
    child:  bottomSheetContainer(text: 'edit_field'.tr(), suffixIcon: Icon(
      CupertinoIcons.exclamationmark_circle,
      weight: 12.w,
      color: AppColors.orange,
    ),),
  );
}

Widget bottomSheetContainer({required String text, Icon ? suffixIcon}) {
  return Container(
    height: 54.h,
    width: 358.w,
    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
    decoration: AppDecorations.defContainerBorder(
      color: AppColors.lightYellow,
      borderColor: AppColors.yellow,
      radius: 12.r,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        if(suffixIcon != null)
          CircleAvatar(
              backgroundColor: AppColors.yellow,
              child: suffixIcon
          ),
        SizedBox(width: 10.w,),
        Expanded(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.getRegularStyle(
              fontSize: 14.sp,
              color: AppColors.brown,
            ),
          ),
        ),
      ],
    ),
  );
}
