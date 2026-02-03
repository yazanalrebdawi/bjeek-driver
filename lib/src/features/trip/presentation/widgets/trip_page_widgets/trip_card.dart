import 'package:driver_app/src/core/helpers/date_helper.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_icons.dart';
import 'package:driver_app/src/features/trip/data/models/trip_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'dashed_line.dart';
import 'location_block.dart';

class TripCard extends StatelessWidget {
  final TripModel tripModel;

  TripCard({super.key, required this.tripModel});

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
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          context.push('${RoutesPath.tripDetailsPage}/${tripModel.id}');
        },
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          width: 1.sw,
          padding: EdgeInsets.all(16.w),
          decoration: AppDecorations.defContainerBorder(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Date
                  Expanded(
                    child: Text(
                      DateHelper.formatArabicDate(
                        tripModel.startedAt,
                        context: context,
                      ),
                      style: AppTextStyles.getRegularStyle(
                        fontSize: 14.sp,
                        color: AppColors.medGray,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  if (tripModel.status != null)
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
                          _translateTripStatus(tripModel.status!),
                          style: AppTextStyles.getBoldStyle(
                            fontSize: 10.sp,
                            color: AppColors.primary500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                ],
              ),

              SizedBox(height: 20.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(children: [StartDot(), DashedLine(), EndDot()]),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LocationBlock(
                          title: 'pickup_point'.tr(),
                          value: tripModel.pickupLocationName ?? '',
                        ),
                        SizedBox(height: 20.h),
                        LocationBlock(
                          title: 'destination'.tr(),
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

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (tripModel.totalFare != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${tripModel.totalFare!.toInt()}",
                          style: AppTextStyles.getBoldStyle(
                            fontSize: 20.sp,
                            color: AppColors.primary500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(width: 6.w),
                        Image.asset(AppIcons.currencyIcon, width: 14.w),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
