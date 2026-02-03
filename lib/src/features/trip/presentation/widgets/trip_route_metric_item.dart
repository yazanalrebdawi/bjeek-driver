import 'package:driver_app/src/core/theme/app_colors.dart';

import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Widget displaying a single metric (duration or distance) with icon and value
class TripRouteMetricItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;

  const TripRouteMetricItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        SizedBox(height: 8.h),
        Text(
          label,
          style: AppTextStyles.getRegularStyle(
            fontSize: 12.sp,
            color: AppColors.grayText,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: AppTextStyles.getBoldStyle(
            fontSize: 16.sp,
            color: AppColors.black500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}


