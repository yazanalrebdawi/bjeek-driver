import 'dart:ui' as ui;

import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverInfoCard extends StatelessWidget {
  const DriverInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358.w,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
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
          SizedBox(width: 16.w),
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.asset(
                AppAssets.greenLogo,
                width: 48.w,
                height: 48.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
          16.sizedW,
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'driver'.tr(),
                style: AppTextStyles.getBoldStyle(
                  fontSize: FontSize.s12,
                  color: AppColors.slate400,
                ).copyWith(height: 1.1160000165303547),
                textAlign: TextAlign.right,
                textDirection: ui.TextDirection.rtl,
              ),
              Text(
                'محمد',
                style: AppTextStyles.getBoldStyle(
                  fontSize: FontSize.s14,
                  color: const Color(0xFF1E293B),
                ).copyWith(height: 1.4285714285714286),
                textAlign: TextAlign.right,
                textDirection: ui.TextDirection.rtl,
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFCC00).withOpacity(0.1),
              borderRadius: BorderRadius.circular(4.r),
              border: Border.all(
                color: const Color(0xFFFFCC00).withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '4.7',
                  style:
                      AppTextStyles.getBoldStyle(
                        fontSize: FontSize.s12,
                        color: Colors.black,
                      ).copyWith(
                        height: 1.1160000165303547,
                        letterSpacing: 1.6666666915019352 / 100 * 12,
                      ),
                ),
                SizedBox(width: 4.w),
                Icon(Icons.star, size: 13.sp, color: const Color(0xFFFFCC00)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
