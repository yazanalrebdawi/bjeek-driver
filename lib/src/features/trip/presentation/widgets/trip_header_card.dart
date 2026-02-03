import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/utils/app_assets.dart' show AppAssets;

class TripHeaderCard extends StatelessWidget {
  final String tripDate;
  final String tripStatus;
  final double profit;
  final double cost;

  const TripHeaderCard({
    super.key,
    required this.tripDate,
    required this.tripStatus,
    required this.profit,
    required this.cost,
  });

  /// Translates trip status to localized string
  String _translateTripStatus(String status) {
    // Normalize status: remove spaces, underscores, and convert to lowercase
    final normalizedStatus = status
        .toLowerCase()
        .replaceAll(' ', '')
        .replaceAll('_', '')
        .trim();

    // Map common trip statuses to translation keys
    if (normalizedStatus.contains('completed')) {
      return 'trip_completed'.tr();
    } else if (normalizedStatus.contains('inprogress') ||
        normalizedStatus.contains('started') ||
        normalizedStatus == 'active' ||
        normalizedStatus.contains('ongoing')) {
      return 'trip_in_progress'.tr();
    } else if (normalizedStatus.contains('arrived') ||
        normalizedStatus == 'arrivedatpickup') {
      return 'arrived_at_pickup'.tr();
    } else if (normalizedStatus.contains('cancelled') ||
        normalizedStatus.contains('canceled') ||
        normalizedStatus.contains('cancel')) {
      return 'trip_cancelled'.tr();
    } else if (normalizedStatus.contains('pending') ||
        normalizedStatus.contains('waiting')) {
      return 'trip_pending'.tr();
    } else if (normalizedStatus.contains('accepted') ||
        normalizedStatus == 'requestaccepted') {
      return 'request_accepted'.tr();
    } else if (normalizedStatus.contains('declined') ||
        normalizedStatus.contains('rejected') ||
        normalizedStatus.contains('denied')) {
      return 'request_declined'.tr();
    }

    // If no match, return original status (fallback)
    return status;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: AppDecorations.shadowCircularBorder(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9F6EC),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    _translateTripStatus(tripStatus),
                    style: AppTextStyles.getBoldStyle(
                      fontSize: 12.sp,
                      color: AppColors.primary500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'trip_date'.tr(),
                      style: AppTextStyles.getBoldStyle(
                        fontSize: 14.sp,
                        color: AppColors.black500,
                      ),
                      textAlign: TextAlign.right,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      tripDate,
                      style: AppTextStyles.getRegularStyle(
                        fontSize: 14.sp,
                        color: AppColors.grayText,
                      ),
                      textAlign: TextAlign.right,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(height: 1, color: AppColors.lightGrey),
          SizedBox(height: 16.h),
          
          // Profit Row: Value on left, Label on right
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Value on left (currency + amount in green)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppAssets.priceIcon,
                    width: 16.w,
                    height: 16.h,
                    colorFilter: ColorFilter.mode(
                      AppColors.grayText,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    profit.toInt().toString(),
                    style: AppTextStyles.getBoldStyle(
                      fontSize: 18.sp,
                      color: AppColors.primary500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              // Label on right
              Text(
                'profit'.tr(),
                style: AppTextStyles.getRegularStyle(
                  fontSize: 14.sp,
                  color: AppColors.grayText,
                ),
                textAlign: TextAlign.right,
              ),
            ],
          ),
          
          SizedBox(height: 12.h),
          
          // Cost Row: Value on left, Label on right
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Value on left (currency + amount in green)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppAssets.priceIcon,
                    width: 16.w,
                    height: 16.h,
                    colorFilter: ColorFilter.mode(
                      AppColors.grayText,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    cost.toInt().toString(),
                    style: AppTextStyles.getBoldStyle(
                      fontSize: 18.sp,
                      color: AppColors.primary500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              // Label on right
              Text(
                'cost'.tr(),
                style: AppTextStyles.getRegularStyle(
                  fontSize: 14.sp,
                  color: AppColors.grayText,
                ),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ],
      ),
    );
  }
}


