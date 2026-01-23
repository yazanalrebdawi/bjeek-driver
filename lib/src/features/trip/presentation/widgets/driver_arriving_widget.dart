import 'dart:ui';

import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:driver_app/src/core/widgets/elevated_buttons/custom_elevated_button.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/driver_info_card.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/location_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DriverArrivingWidget extends StatelessWidget {
  const DriverArrivingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        width: 390.w,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40.r),
            topRight: Radius.circular(40.r),
          ),
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.6), width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 40,
              offset: const Offset(0, -8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40.r),
            topRight: Radius.circular(40.r),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    border: Border(
                      bottom: BorderSide(
                        color: const Color(0xFFFFF2C0),
                        width: 1,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 8.w,
                        height: 8.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD97706),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'أصبح السائق بالقرب منك',
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s14,
                          color: const Color(0xFFD97706),
                        ).copyWith(height: 1.4285714285714286),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),
                ),

                Container(
                  width: 48.w,
                  height: 6.h,
                  margin: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9),
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),

                Container(
                  width: 358.w,
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Text(
                            //   '٤ دقائق متبقية',
                            //   style: AppTextStyles.getBoldStyle(
                            //     fontSize: FontSize.s20,
                            //     color: const Color(0xFF0F172A),
                            //   ).copyWith(height: 1.4, letterSpacing: -0.5),
                            //   textAlign: TextAlign.center,
                            //   textDirection: TextDirection.rtl,
                            // ),
                            // SizedBox(height: 3.h),
                            Text(
                              'السائق في طريقه إليك',
                              style: AppTextStyles.getBoldStyle(
                                fontSize: FontSize.s14,
                                color: AppColors.slate400,
                              ).copyWith(height: 1.4285714285714286),
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 48.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(0xFFF1F5F9),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.phoneIcon,
                            width: 22.w,
                            height: 22.h,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFF334155),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                16.sizedH,

                const DriverInfoCard(),
                Padding(
                  padding: AppPaddings.defaultScreen.copyWith(bottom: 16.h),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      16.sizedH,
                      LocationsCard(),
                      16.sizedH,
                      CustomElevatedButton(
                        overlayColor: AppColors.white,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'تم الوصل لنقطة الأنطلاق',
                              style: AppTextStyles.getRegularStyle(
                                fontSize: 16.sp,
                                color: AppColors.white,
                              ),
                            ),
                            12.sizedW,
                            SvgPicture.asset(
                              AppAssets.trueArrow,
                              width: 20.w,
                              height: 20.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                        onPressed: () {},
                      ),
                      16.sizedH,

                      CustomElevatedButton(
                        buttonColor: AppColors.white,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'إلغاء الرحلة',
                              style: AppTextStyles.getRegularStyle(
                                color: AppColors.red,
                                fontSize: 16.sp,
                              ),
                            ),
                            12.sizedW,
                            SvgPicture.asset(
                              AppAssets.closeIcon,
                              width: 20.w,
                              height: 20.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
