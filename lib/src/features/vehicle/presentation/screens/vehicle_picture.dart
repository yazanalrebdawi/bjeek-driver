import 'dart:math';

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/widgets/custom_drop_down.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/maps_helper.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';
import '../bloc/vehicle_states.dart';
import '../widgets/upload_container.dart';

class VehiclePicture extends StatelessWidget {
  VehiclePicture({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    VehicleBloc bloc = VehicleBloc.get(context);

    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "vehicle_pictures".tr(),
              style: AppTextStyles.getBoldStyle(fontSize: 26.sp),
            ),
            SizedBox(height: 3.h),
            Text(
              "ensure_details".tr(),
              style: AppTextStyles.getBoldStyle(
                color: AppColors.gray500,
                fontSize: 12.sp,
              ),
            ),
            SizedBox(height: 20.h),
            UploadRow(
              title: 'front_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.frontPicture],
              type: VehicleDocumentType.frontPicture,
              /*onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.frontPicture,
                  ),
                );
                },*/
              readOnly: bloc.isStepsLocked,
            ),

            UploadRow(
              title: 'back_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.backPicture],
              type: VehicleDocumentType.backPicture ,
              /*onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.backPicture,
                  ),
                );
              },*/
              readOnly: bloc.isStepsLocked,
            ),

            UploadRow(
              title: 'right_side_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.sideRightPicture],
              type: VehicleDocumentType.sideRightPicture,
            /*  onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.sideRightPicture,
                  ),
                );
              },*/
              readOnly: bloc.isStepsLocked,
            ),

            UploadRow(
              title: 'left_side_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.sideLeftPicture],
              type: VehicleDocumentType.sideLeftPicture,
              /*onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.sideLeftPicture,
                  ),
                );
              },*/
              readOnly: bloc.isStepsLocked,
            ),

            UploadRow(
              title: 'inside_vehicle_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.interiorPicture],
              type:VehicleDocumentType.interiorPicture ,
           /*   onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.interiorPicture,
                  ),
                );
              },*/
              readOnly: bloc.isStepsLocked,
            ),
            SizedBox(height: 20.h),
            Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: GradientElevatedButton(
                label: 'continue'.tr(),
                onPressed: () {
                  if (bloc.isStepsLocked == false) {
                    if (formKey.currentState!.validate()) {
                      bloc.add(UploadVehicleImagesListEvent());

                      bloc.lastCompleteStep = max(
                        bloc.lastCompleteStep,
                        bloc.activeStep,
                      );
                      bloc.add(ChangeStepEvent(index: bloc.activeStep + 1));
                    }
                  }
                },
                suffix: arrowContainer(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
