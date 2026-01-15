import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/widgets/custom_drop_down.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';
import '../widgets/upload_container.dart';

class VehiclePicture extends StatelessWidget {
  const VehiclePicture({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text("vehicle_pictures".tr(), style: AppTextStyles.getBoldStyle(fontSize: 26.sp)),
          SizedBox(height: 3.h,),
          Text(
            "ensure_details".tr(),
            style: AppTextStyles.getBoldStyle(color: AppColors.gray500,fontSize: 12.sp),
          ),
          SizedBox(height: 20.h,),
          UploadRow(
            title: 'front_image'.tr(),
            onUpload: () {
              // upload front image
            },
          ),

          UploadRow(
            title: 'back_image'.tr(),
            onUpload: () {
              // upload back image
            },
          ),

          UploadRow(
            title: 'right_side_image'.tr(),
            onUpload: () {
              // upload right side image
            },
          ),

          UploadRow(
            title: 'left_side_image'.tr(),
            onUpload: () {
              // upload left side image
            },
          ),

          UploadRow(
            title: 'inside_vehicle_image'.tr(),
            onUpload: () {
              // upload inside vehicle image
            },
          ),
          SizedBox(height: 20.h,),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: GradientElevatedButton(
              label: 'continue'.tr(),
              onPressed: () {
                VehicleBloc.get(
                  context,
                ).add(ChangeStepEvent(index: VehicleBloc.get(context).activeStep + 1));
              },
              suffix: arrowContainer(),
            ),
          ),







        ],
      ),
    );
  }
}