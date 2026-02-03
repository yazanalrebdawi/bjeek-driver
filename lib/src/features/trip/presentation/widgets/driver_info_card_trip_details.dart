import 'package:driver_app/src/core/extensions/num_extenstion.dart';

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverInfoCardTripDetails extends StatelessWidget {
  final String? driverImagePath;
  final String driverName;
  final double rating;
  final String vehicleModel;
  final String vehicleColor;
  final String vehiclePlateNumber;

  const DriverInfoCardTripDetails({
    super.key,
    this.driverImagePath,
    required this.driverName,
    required this.rating,
    required this.vehicleModel,
    required this.vehicleColor,
    required this.vehiclePlateNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: AppDecorations.shadowCircularBorder(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50.w,
                    height: 50.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: AppColors.gray300,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: driverImagePath != null &&
                              driverImagePath!.isNotEmpty
                          ? Image.network(
                              driverImagePath!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return _buildPlaceholderIcon();
                              },
                            )
                          : _buildPlaceholderIcon(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'passenger'.tr(),
                        style: AppTextStyles.getRegularStyle(
                          fontSize: 12.sp,
                          color: AppColors.grayText,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        driverName,
                        style: AppTextStyles.getBoldStyle(
                          fontSize: 16.sp,
                          color: AppColors.black500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7CD),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 14.sp, color: Colors.amber),
                    SizedBox(width: 4.w),
                    Text(
                      rating.toStringAsFixed(1),
                      style: AppTextStyles.getBoldStyle(
                        fontSize: 12.sp,
                        color: AppColors.black500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Divider(height: 1, color: AppColors.lightGrey),
          SizedBox(height: 16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        vehicleModel,
                        style: AppTextStyles.getRegularStyle(
                          fontSize: 14.sp,
                          color: AppColors.medGray,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Container(
                      width: 4.w,
                      height: 4.w,
                      decoration: BoxDecoration(
                        color: AppColors.grayText,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Flexible(
                      child: Text(
                        vehicleColor,
                        style: AppTextStyles.getRegularStyle(
                          fontSize: 14.sp,
                          color: AppColors.medGray,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              8.sizedW,
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.midGrey,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.borderColor, width: 1),
                  ),
                  child: Text(
                    vehiclePlateNumber,
                    style: AppTextStyles.getRegularStyle(
                      fontSize: 12.sp,
                      color: AppColors.darkGray,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Container(
      color: AppColors.gray300,
      child: Icon(Icons.person, size: 30.sp, color: AppColors.grayText),
    );
  }
}

