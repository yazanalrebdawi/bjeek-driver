import 'package:driver_app/src/core/theme/app_colors.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/utils/app_assets.dart' show AppAssets;
import 'trip_route_metric_item.dart';

/// Widget displaying trip metrics (duration, distance, and waiting time)
class TripRouteMetricsSection extends StatelessWidget {
  final String duration;
  final String distance;
  final String waitingTime;

  const TripRouteMetricsSection({
    super.key,
    required this.duration,
    required this.distance,
    required this.waitingTime,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: TripRouteMetricItem(
            icon: Icon(Icons.send, size: 24.sp, color: AppColors.grayText),
            label: 'distance'.tr(),
            value: distance,
          ),
        ),
        Expanded(
          child: TripRouteMetricItem(
            icon: SvgPicture.asset(
              AppAssets.clockIcon,
              width: 24.w,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                AppColors.grayText,
                BlendMode.srcIn,
              ),
            ),
            label: 'duration'.tr(),
            value: duration,
          ),
        ),
        Expanded(
          child: TripRouteMetricItem(
            icon: SvgPicture.asset(
              AppAssets.clockIcon,
              width: 24.w,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                AppColors.grayText,
                BlendMode.srcIn,
              ),
            ),
            label: 'waiting'.tr(),
            value: waitingTime,
          ),
        ),
      ],
    );
  }
}

