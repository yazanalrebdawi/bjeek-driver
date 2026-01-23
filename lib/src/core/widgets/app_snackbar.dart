import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AppSnackbarType { success, warning }

class SnackbarContent extends StatelessWidget {
  final String message;
  final AppSnackbarType type;
  final String? distance;

  const SnackbarContent({
    super.key,
    required this.message,
    required this.type,
    this.distance,
  });

  Color _getLeftSectionColor() {
    switch (type) {
      case AppSnackbarType.success:
        return AppColors.primary500; // Darker green
      case AppSnackbarType.warning:
        return AppColors.snackbarWarningLeft; // #F59E0B
    }
  }

  Color _getRightSectionColor() {
    switch (type) {
      case AppSnackbarType.success:
        return AppColors.snackbarSuccessRight; // #11B647
      case AppSnackbarType.warning:
        return AppColors.snackbarWarningRight; // #B45309
    }
  }

  IconData _getIcon() {
    switch (type) {
      case AppSnackbarType.success:
        return Icons.arrow_upward; // Upward arrow for navigation
      case AppSnackbarType.warning:
        return Icons.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final leftColor = _getLeftSectionColor();
    final rightColor = _getRightSectionColor();

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left section - Lighter color with icon and distance
            Container(
              width: 80.w,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: rightColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_getIcon(), color: AppColors.white, size: 32.sp),
                  if (distance != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      distance!,
                      style: AppTextStyles.getBoldStyle(
                        color: AppColors.white,
                        fontSize: 14.sp,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ],
              ),
            ),

            // Right section - Darker color with text
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: leftColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    bottomLeft: Radius.circular(16.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (message.contains('\n')) ...[
                      // Multi-line message
                      ...message
                          .split('\n')
                          .map(
                            (line) => Padding(
                              padding: EdgeInsets.only(
                                bottom: line == message.split('\n').last
                                    ? 0
                                    : 4.h,
                              ),
                              child: Text(
                                line.trim(),
                                style: AppTextStyles.getMediumStyle(
                                  color: AppColors.white,
                                  fontSize: 14.sp,
                                ),
                                textDirection: TextDirection.rtl,
                              ),
                            ),
                          ),
                    ] else
                      Text(
                        message,
                        style: AppTextStyles.getMediumStyle(
                          color: AppColors.white,
                          fontSize: 14.sp,
                        ),
                        textDirection: TextDirection.rtl,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

abstract class AppSnackBar {
  void showSuccessMessage(
    BuildContext context,
    String message, {
    String? distance,
  });
  void showWarningMessage(BuildContext context, String message);
}

class AppSnackBarImp implements AppSnackBar {
  @override
  void showSuccessMessage(
    BuildContext context,
    String message, {
    String? distance,
  }) {
    final snackBar = SnackBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      content: SnackbarContent(
        message: message,
        type: AppSnackbarType.success,
        distance: distance,
      ),
      duration: const Duration(seconds: 3),
      padding: EdgeInsets.zero,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  void showWarningMessage(BuildContext context, String message) {
    final snackBar = SnackBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      content: SnackbarContent(message: message, type: AppSnackbarType.warning),
      duration: const Duration(seconds: 3),
      padding: EdgeInsets.zero,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
