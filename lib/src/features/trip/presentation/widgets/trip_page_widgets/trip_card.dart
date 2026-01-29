import 'package:driver_app/src/core/helpers/date_helper.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_icons.dart';
import 'package:driver_app/src/features/trip/data/models/trip_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'dashed_line.dart';
import 'location_block.dart';

class TripCard extends StatelessWidget {
  TripModel tripModel;

  TripCard({super.key, required this.tripModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.all(16.w),
      decoration: AppDecorations.defContainerBorder(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ===== Header =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Date
              Text(
                DateHelper.formatArabicDate(tripModel.startedAt),
                style: AppTextStyles.getRegularStyle(
                  fontSize: 14.sp,
                  color: AppColors.medGray,
                ),
              ),

              /// Status
              if (tripModel.status != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9F6EC),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    tripModel.status!,
                    style: AppTextStyles.getBoldStyle(
                      fontSize: 10.sp,
                      color: AppColors.primary500,
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: 20.h),

          /// ===== Route =====
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Timeline
              Column(children: [StartDot(), DashedLine(), EndDot()]),

              SizedBox(width: 12.w),

              /// Locations
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LocationBlock(
                      title: "نقطة الانطلاق",
                      value: tripModel.pickupLocationName ?? '',
                    ),
                    SizedBox(height: 20.h),
                    LocationBlock(
                      title: "الوجهة",
                      value: tripModel.dropOffLocationName ?? '',
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),
          const Divider(height: 1, color: AppColors.gray400),
          SizedBox(height: 20.h),

          /// ===== Footer =====
          Row(
            children: [
             /* Container(
                height: 50.h,
                width: 50.w,
                decoration: AppDecorations.radiusBorder(),
              ),
              SizedBox(width: 20.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'moh',
                    style: AppTextStyles.getBoldStyle(fontSize: 16.sp),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: AppDecorations.radiusBorder(),
                    child: Center(
                      child: Text(
                        "أ ب ج 1234",
                        style: AppTextStyles.getRegularStyle(
                          fontSize: 10.sp,
                          color: AppColors.grayText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

             ,*/
              const Spacer(),
              Row(
                children: [
                  if(tripModel.totalFare!=null)
                  Text(
                    "${tripModel.totalFare!}",
                    style: AppTextStyles.getBoldStyle(fontSize: 20.sp,color: AppColors.primary500)
                  ),
                  SizedBox(width: 6.w),
                  Image.asset(AppIcons.currencyIcon,width: 14.w,)

                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}


