import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';

class LocationBlock extends StatelessWidget {
  final String title;
  final String value;

  const LocationBlock({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.getRegularStyle(
            fontSize: 12.sp,
            color: AppColors.medGray,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: AppTextStyles.getBoldStyle(
            fontSize: 14.sp,
            color: AppColors.black500,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class StartDot extends StatelessWidget {
  const StartDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24.w,
      height: 24.w,
      decoration: BoxDecoration(
        color: const Color(0xFFE9F6EC),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 10.w,
          height: 10.w,
          decoration: const BoxDecoration(
            color: AppColors.primary500,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class EndDot extends StatelessWidget {
  const EndDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24.w,
      height: 24.w,
      decoration: BoxDecoration(
        color: const Color(0xfff1f5f9),
        shape: BoxShape.circle,
      ),
      child: Transform.rotate(
        angle: 45 * 3.14159 / 180,
        child: Icon(Icons.square, color: AppColors.darkFont, size: 15.r),
      ),
    );
  }
}
