import 'package:driver_app/src/core/extensions/num_extenstion.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ExpectedBenefits extends StatelessWidget {
  const ExpectedBenefits({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(32.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColors.gray100,
              border: Border.all(color: AppColors.sugarBorder, width: 1),
            ),
            child: Icon(Icons.close, size: 20.sp, color: AppColors.iconBlack),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'الأرباح المتوقعة',
                  style: AppTextStyles.getExtraBoldStyle(
                    fontSize: FontSize.s12,
                    color: AppColors.slate400,
                  ),
                ),
                4.sizedH,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '46 ',
                      style: AppTextStyles.getBoldStyle(
                        fontSize: FontSize.s36,
                        color: AppColors.primary500,
                      ),
                    ),
                    SvgPicture.asset(
                      AppAssets.priceIcon,
                      width: 20.w,
                      height: 20.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary100,
            ),
            child: Center(
              child: Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary500,
                ),
                child: Center(
                  child: Text(
                    '30',
                    style: AppTextStyles.getBoldStyle(
                      fontSize: FontSize.s16,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
