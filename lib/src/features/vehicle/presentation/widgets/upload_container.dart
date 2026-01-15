import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UploadRow extends StatelessWidget {
  final String title;
  final bool isRequired;
  final VoidCallback onUpload;
  final Widget? previewWidget;
  final String? uploadText;

  const UploadRow({
    super.key,
    required this.title,
    this.isRequired = true,
    required this.onUpload,
    this.previewWidget,
    this.uploadText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: AppTextStyles.getBoldStyle(
                  fontSize: 16.sp,
                  color: AppColors.secondary500,
                ),
                textAlign: TextAlign.right,
              ),
              SizedBox(width: 4.w),
              if (isRequired)
                Text(
                    '*',
                    style: AppTextStyles.getBoldStyle(
                      color: Colors.red,
                      fontSize: 16.sp,)
                ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: onUpload,
            child: Container(
              width: 120.w,
              height: 120.h,
              decoration: AppDecorations.defContainerBorder(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: previewWidget ??
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add,
                          size: 24.sp,
                          color: AppColors.slate400,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          uploadText ?? 'upload_image'.tr(),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.slate400,
                          ),
                        ),
                      ],
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}