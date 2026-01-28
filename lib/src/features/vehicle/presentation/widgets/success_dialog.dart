import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/widgets/elevated_buttons/custom_elevated_button.dart';
import 'package:driver_app/src/features/payment/presentation/bloc/payment_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/typography.dart';
import '../../../payment/presentation/bloc/payment_events.dart';
import '../bloc/media_bloc/media_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';


void showSuccessDialog({required BuildContext context,required VoidCallback confirm}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => SuccessDialog(
     onConfirm: (){
       confirm();
       Navigator.of(context).pop();
     },

    ),
  );
}

class SuccessDialog extends StatelessWidget {
  final VoidCallback? onConfirm;

  const SuccessDialog({
    super.key,
    this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
      ),
      backgroundColor: AppColors.white,
      child: Container(
        width: 400.w,
        height: 360.h,
        padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success Icon
            Container(
              width: 90.w,
              height: 90.h,
              alignment: Alignment.center,
              decoration: AppDecorations.circleDecoration(
                color: const Color(0xFFE8F5E9), // Light green background
              ),
              child: Container(
                height: 50.h,
                width: 50.w,
                decoration: AppDecorations.circleShadowDecoration(
                  color: AppColors.primary500, // Green color #259244
                ),
                child: const Icon(
                  Icons.check_circle_outline,
                  color: AppColors.white,
                  size: 28,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'شكراً لتسجيلك معنا',
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: AppTextStyles.getBoldStyle(
                fontSize: 24.sp,
                color: AppColors.darkFont,
              ),
            ),
            SizedBox(height: 16.h),

            // Subtitle
            Text(
              'تم استلام معلوماتك بنجاح، وسيتم مراجعة طلبك من قبل الإدارة وتفعيل حسابك في أقرب وقت ممكن',
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: AppTextStyles.getRegularStyle(
                fontSize: 14.sp,
                color: AppColors.gray400,
              ),
            ),
            SizedBox(height: 30.h),

            // Done Button
            CustomElevatedButton(
              onPressed: onConfirm,
              label: 'تم',
              borderRadius: 16.sp,
              buttonColor: AppColors.primary500,
              textStyle: AppTextStyles.getBoldStyle(
                color: AppColors.white,
                fontSize: 16.sp,
              ),
            ),

          ],
        ),
      ),
    );
  }
}