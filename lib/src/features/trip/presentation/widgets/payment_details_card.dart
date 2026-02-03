import 'package:driver_app/src/core/extensions/num_extenstion.dart';

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'payment_item.dart';

class PaymentDetailsCard extends StatelessWidget {
  final double tripFare;
  final double tollFees;
  final double discount;
  final String paymentMethod;

  const PaymentDetailsCard({
    super.key,
    required this.tripFare,
    required this.tollFees,
    required this.discount,
    required this.paymentMethod,
  });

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
          Text(
            'payment_details'.tr(),
            style: AppTextStyles.getBoldStyle(fontSize: 18.sp),
          ),
          16.sizedH,
          PaymentItem(
            label: 'trip_fare'.tr(),
            value: '${tripFare.toInt()} ${'currency'.tr()}',
            valueColor: AppColors.black500,
          ),
          12.sizedH,
          PaymentItem(
            label: 'toll_fees'.tr(),
            value: '${tollFees.toInt()} ${'currency'.tr()}',
            valueColor: AppColors.black500,
          ),
          12.sizedH,
          PaymentItem(
            label: 'discount'.tr(),
            value: '-${discount.toInt()} ${'currency'.tr()}',
            valueColor: AppColors.primary500,
          ),
          16.sizedH,
          Divider(height: 1, color: AppColors.lightGrey),
          16.sizedH,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'payment_method'.tr(),
                style: AppTextStyles.getRegularStyle(
                  fontSize: 14.sp,
                  color: AppColors.grayText,
                ),
              ),
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.money,
                      size: 18.sp,
                      color: AppColors.black500,
                    ),
                    SizedBox(width: 6.w),
                    Flexible(
                      child: Text(
                        paymentMethod,
                        style: AppTextStyles.getBoldStyle(
                          fontSize: 14.sp,
                          color: AppColors.black500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

