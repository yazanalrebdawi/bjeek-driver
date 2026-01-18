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
            Text("vehicle_pictures".tr(), style: AppTextStyles.getBoldStyle(fontSize: 26.sp)),
            SizedBox(height: 3.h,),
            Text(
              "ensure_details".tr(),
              style: AppTextStyles.getBoldStyle(color: AppColors.gray500,fontSize: 12.sp),
            ),
            SizedBox(height: 20.h,),
            UploadRow(
              title: 'front_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.frontPicture],
              onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.frontPicture)
                );
              },
            ),

            UploadRow(
              title: 'back_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.backPicture],
              onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.backPicture)
                );
              },
            ),

            UploadRow(
              title: 'right_side_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.sideRightPicture],
              onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.sideRightPicture)
                );
              },
            ),

            UploadRow(
              title: 'left_side_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.sideLeftPicture],
              onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.sideLeftPicture)
                );
              },
            ),

            UploadRow(
              title: 'inside_vehicle_image'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.interiorPicture],
              onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.interiorPicture)
                );
              },
            ),
            SizedBox(height: 20.h,),
            Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: GradientElevatedButton(
                label: 'continue'.tr(),
                onPressed: () {
                  if(formKey.currentState!.validate()){

                    bloc.add(CreateVehicleEvent());
                    bloc.lastCompleteStep = max(
                      bloc.lastCompleteStep,
                      bloc.activeStep,
                    );
                    bloc.add(ChangeStepEvent(index: bloc.activeStep + 1));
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