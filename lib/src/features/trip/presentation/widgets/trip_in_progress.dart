import 'dart:ui';

import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:driver_app/src/features/trip/presentation/widgets/trip_info_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:swipe_to_complete/view/swiper_widget.dart';

class TripRequestData {
  final String driverName;
  final String carNumber;
  final String carColor;

  const TripRequestData({
    this.driverName = '',
    this.carNumber = '',
    this.carColor = '',
  });
}

class TripInProgressWidget extends StatelessWidget {
  final TripRequestData? requestData;
  final VoidCallback? onSwipeCallback;

  const TripInProgressWidget({
    super.key,
    this.requestData,
    this.onSwipeCallback,
  });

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
                    color: const Color(0xFFECFDF5),
                    border: Border(
                      bottom: BorderSide(
                        color: const Color(0xFFD1FAE5),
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
                          color: const Color(0xFF10B981),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'الرحلة قيد التنفيذ',
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s14,
                          color: const Color(0xFF047857),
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
                    color: const Color(0xFFB4D6BE),
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),

                Container(
                  width: 358.w,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (requestData != null) ...[
                              Text(
                                requestData!.driverName.isNotEmpty
                                    ? requestData!.driverName
                                    : 'السائق',
                                style: AppTextStyles.getBoldStyle(
                                  fontSize: FontSize.s20,
                                  color: const Color(0xFF0F172A),
                                ).copyWith(height: 1.4, letterSpacing: -0.5),
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                              ),
                              SizedBox(height: 3.h),
                              Text(
                                requestData!.carNumber.isNotEmpty
                                    ? '${requestData!.carNumber} - ${requestData!.carColor}'
                                    : 'جاري توصيلك للوجهة',
                                style: AppTextStyles.getRegularStyle(
                                  fontSize: FontSize.s14,
                                  color: AppColors.gray600,
                                ).copyWith(height: 1.4285714285714286),
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                              ),
                            ] else ...[
                              Text(
                                '٤ دقائق متبقية',
                                style: AppTextStyles.getBoldStyle(
                                  fontSize: FontSize.s20,
                                  color: const Color(0xFF0F172A),
                                ).copyWith(height: 1.4, letterSpacing: -0.5),
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                              ),
                              SizedBox(height: 3.h),
                              Text(
                                'جاري توصيلك للوجهة',
                                style: AppTextStyles.getRegularStyle(
                                  fontSize: FontSize.s14,
                                  color: AppColors.gray600,
                                ).copyWith(height: 1.4285714285714286),
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                              ),
                            ],
                          ],
                        ),
                      ),
                      Container(
                        width: 48.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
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
                        child: SvgPicture.asset(
                          width: 22.sp,
                          height: 22.h,
                          fit: BoxFit.scaleDown,

                          AppAssets.phoneIcon,
                        ),
                      ),
                    ],
                  ),
                ),
                16.sizedH,

                // const TripInfoCard(),
                16.sizedH,
                Padding(
                  padding: AppPaddings.defaultScreen,
                  child: NewSwiper(
                    callback: onSwipeCallback ?? () {},
                    isStart: false,
                  ),
                ),
                16.sizedH,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
