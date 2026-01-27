import 'dart:ui';

import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:swipe_to_complete/view/swiper_widget.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bloc/trip_bloc.dart';

class TripInProgressWidget extends StatelessWidget {
  final VoidCallback? onSwipeCallback;

  const TripInProgressWidget({super.key, this.onSwipeCallback});

  Future<void> _callPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripBloc, TripState>(
      buildWhen: (previous, current) {
        // Only rebuild when TripStarted state changes
        return current is TripStarted;
      },
      builder: (context, state) {
        // Extract data from state
        String statusMessage = 'الرحلة قيد التنفيذ';
        String phoneNumber = '';

        if (state is TripStarted && state.statusData != null) {
          final data = state.statusData!;
          statusMessage = data.message.isNotEmpty
              ? data.message
              : statusMessage;
          phoneNumber = data.passengerPhoneNumber;

          print('🟢 TripInProgressWidget: Building with BLoC data');
          print('  status: ${data.status}');
          print('  message: ${data.message}');
          print('  phone: ${data.passengerPhoneNumber}');
        }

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
                          bottom: BorderSide(color: const Color(0xFFD1FAE5)),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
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
                          Expanded(
                            child: Text(
                              statusMessage,
                              style: AppTextStyles.getBoldStyle(
                                fontSize: FontSize.s14,
                                color: const Color(0xFF047857),
                              ),
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                              maxLines: 2,
                            ),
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
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'جاري توصيلك للوجهة',
                                  style: AppTextStyles.getBoldStyle(
                                    fontSize: FontSize.s20,
                                    color: const Color(0xFF0F172A),
                                  ),
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap:
                                context.read<TripBloc>().tripStatusData != null
                                ? () => _callPhone(
                                    context
                                        .read<TripBloc>()
                                        .tripStatusData!
                                        .passengerPhoneNumber,
                                  )
                                : null,
                            child: Container(
                              width: 48.w,
                              height: 48.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: const Color(0xFFF1F5F9),
                                ),
                              ),
                              child: SvgPicture.asset(
                                AppAssets.phoneIcon,
                                width: 22.sp,
                                height: 22.h,
                                fit: BoxFit.scaleDown,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
      },
    );
  }
}
