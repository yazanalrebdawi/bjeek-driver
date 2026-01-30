import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'location_conector.dart';

class LocationsCard extends StatelessWidget {
  final bool enableNavigation;
  final String? pickupLocation;
  final String? dropoffLocation;
  final VoidCallback? onPickupTap;
  final VoidCallback? onDropoffTap;

  const LocationsCard({
    super.key,
    this.enableNavigation = true,
    this.pickupLocation,
    this.dropoffLocation,
    this.onPickupTap,
    this.onDropoffTap,
  });

  @override
  Widget build(BuildContext context) {
    print('================== $pickupLocation');
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 19.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.r),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          const LocationConnectorWidget(),
          16.sizedW,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: enableNavigation ? onPickupTap : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'current_location'.tr(),
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s10,
                          color: AppColors.slate400,
                        ),
                      ),
                      2.sizedH,
                      Text(
                        pickupLocation ?? 'choose_pickup_location'.tr(),
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Divider(
                    height: 32,
                    thickness: 1,
                    color: AppColors.gray400,
                  ),
                ),
                InkWell(
                  onTap: enableNavigation ? onDropoffTap : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'destination'.tr(),
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s10,
                          color: AppColors.slate400,
                        ),
                      ),
                      2.sizedH,
                      Text(
                        dropoffLocation ?? 'choose_destination'.tr(),
                        style: AppTextStyles.getBoldStyle(
                          fontSize: FontSize.s14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
