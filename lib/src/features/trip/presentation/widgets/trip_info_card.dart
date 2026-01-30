import 'dart:ui' as ui;

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TripInfoCard extends StatelessWidget {
  final String time;
  final String distance;
  const TripInfoCard({super.key , required this.distance , required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358.w,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: const Color(0xFFF1F5F9),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Remaining Distance
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'distance_traveled'.tr(),
                  style: AppTextStyles.getBoldStyle(
                    fontSize: FontSize.s12,
                    color: AppColors.slate400, // #94A3B8
                  ).copyWith(height: 1.3333333333333333),
                  textAlign: TextAlign.center,
                  textDirection: ui.TextDirection.rtl,
                ),
                SizedBox(height: 4.h),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: distance,
                        style: AppTextStyles.getBoldStyle(
                          fontSize: 24.sp,
                          color: AppColors.primary500, // #259244
                        ).copyWith(height: 1.3333333333333333),
                      ),
                      TextSpan(
                        text: 'km'.tr(),
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s12,
                          color: AppColors.primary500, // #259244
                        ).copyWith(height: 1.3333333333333333),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  textDirection: ui.TextDirection.rtl,
                ),
              ],
            ),
          ),
          Container(
            width: 1.w,
            height: 32.h,
            color: const Color(0xFFE2E8F0),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'total_trip_time'.tr(),
                  style: AppTextStyles.getBoldStyle(
                    fontSize: FontSize.s12,
                    color: AppColors.slate400, // #94A3B8
                  ).copyWith(height: 1.3333333333333333),
                  textAlign: TextAlign.center,
                  textDirection: ui.TextDirection.rtl,
                ),
                SizedBox(height: 4.h),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: time,
                        style: AppTextStyles.getBoldStyle(
                          fontSize: 24.sp,
                          color: AppColors.primary500, // #259244
                        ).copyWith(height: 1.3333333333333333),
                      ),
                      TextSpan(
                        text: 'minutes'.tr(),
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s12,
                          color: AppColors.primary500, // #259244
                        ).copyWith(height: 1.3333333333333333),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  textDirection: ui.TextDirection.rtl,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
