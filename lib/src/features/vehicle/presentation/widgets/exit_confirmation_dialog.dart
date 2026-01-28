import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/widgets/elevated_buttons/custom_elevated_button.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/dependency_injection/service_locator.dart';
import '../../../../core/theme/typography.dart';

void showExitConfirmationDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (s) => ExitConfirmationDialog(
      onConfirm: () async{
        VehicleBloc.get(context).resetVehicleData();
        MediaBloc.get(context).resetImages();
        await di<AuthLocalDataSource>().clearToken();
        context.go(RoutesPath.loginPage);
      },
    ),
  );
}


class ExitConfirmationDialog extends StatelessWidget {
  final VoidCallback? onConfirm;

  const ExitConfirmationDialog({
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
        width: 400.w,height: 359.h,
        padding: EdgeInsets.symmetric(vertical: 24.h,horizontal: 16.w),
        child:  Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Warning Icon
            Container(
              width: 90.w,
              height: 90.h,
              alignment: Alignment.center,
              decoration: AppDecorations.circleDecoration(color: const Color(0xFFFFF3E0)),
              child: Container(
                height: 38.h,width: 38.w,
                decoration: AppDecorations.circleDecoration(color: const Color(0xFFFF8D28)) ,
                child: const Icon(
                  Icons.error_outline,
                  color: AppColors.white,
                  size: 24,
                ),
              )
            ),
            const SizedBox(height: 20),

            // Title
            Text(
                'هل انت متأكد بأنك\nتريد الخروج',
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppTextStyles.getBoldStyle(fontSize: 24.sp,color: AppColors.darkFont)
            ),
            const SizedBox(height: 20),
            // Subtitle
            Text(
                'يمكنك تسجيل الدخول مرة أخرى ومعاودة متابعة طلبك',
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppTextStyles.getRegularStyle(
                    fontSize: 12.sp,
                    color: AppColors.medGray
                )
            ),
            SizedBox(height: 30.h),

            // Confirm Button
            CustomElevatedButton(
              onPressed: onConfirm,
              label: 'تأكيد',
              borderRadius: 16.sp,
              buttonColor: AppColors.primary500,
              textStyle: AppTextStyles.getBoldStyle(
                color: AppColors.white,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      )
    );
  }
}