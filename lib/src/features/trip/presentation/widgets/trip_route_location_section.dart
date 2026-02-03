import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'trip_page_widgets/dashed_line.dart';
import 'trip_page_widgets/location_block.dart';

/// Widget displaying pickup and dropoff locations with timeline visualization
class TripRouteLocationSection extends StatelessWidget {
  final String pickupLocation;
  final String dropoffLocation;

  const TripRouteLocationSection({
    super.key,
    required this.pickupLocation,
    required this.dropoffLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Column(children: [StartDot(), DashedLine(), EndDot()]),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LocationBlock(
                title: 'pickup_point'.tr(),
                value: pickupLocation,
              ),
              SizedBox(height: 20.h),
              LocationBlock(
                title: 'dropoff_point'.tr(),
                value: dropoffLocation,
              ),
            ],
          ),
        ),
      ],
    );
  }
}


