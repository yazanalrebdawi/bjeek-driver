import 'dart:math';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../../domain/entity/vehicle_entity.dart';
import '../bloc/media_bloc/media_bloc.dart';
import '../bloc/media_bloc/media_events.dart';
import '../bloc/media_bloc/media_states.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';
import '../widgets/upload_container.dart';

class VehiclePicture extends StatelessWidget {
  VehiclePicture({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    VehicleBloc vehicleBloc = VehicleBloc.get(context);

    return BlocConsumer<MediaBloc, MediaStates>(
      listener: (context, state) {
        if (state is SuccessUploadImagesState) {
          ToastHelper.notificationToast(msg: "تم رفع وثائق المركبة بنجاح");
          vehicleBloc.lastCompleteStep = max(
            vehicleBloc.lastCompleteStep,
            vehicleBloc.activeStep,
          );
          vehicleBloc.add(
            UpdateVehicleEvent(
              vehicleBloc.vehicle.copyWith(
                draftDocuments: MediaBloc.get(context).documentsDraft,
              ),
            ),
          );
          vehicleBloc.add(ChangeStepEvent(index: vehicleBloc.activeStep + 1));
        }
        if (state is ErrorUploadImagesState) {
          ToastHelper.notificationToast(msg: state.message);
        }
        if (state is SuccessResubmitDocsState) {
          vehicleBloc.add(GetCurrentDriverEvent());
        }
      },
      builder: (context, state) {
        MediaBloc mediaBloc = MediaBloc.get(context);
        return SingleChildScrollView(
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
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
                  type: VehicleDocumentType.frontPicture,
                ),
                UploadRow(
                  title: 'back_image'.tr(),
                  type: VehicleDocumentType.backPicture,
                ),
                UploadRow(
                  title: 'right_side_image'.tr(),
                  type: VehicleDocumentType.sideRightPicture,
                ),
                UploadRow(
                  title: 'left_side_image'.tr(),
                  type: VehicleDocumentType.sideLeftPicture,
                ),
                UploadRow(
                  title: 'inside_vehicle_image'.tr(),
                  type: VehicleDocumentType.interiorPicture,
                ),
                SizedBox(height: 20.h),
                if (vehicleBloc.isStepsLocked == false)
                  Align(
                    alignment: AlignmentGeometry.bottomCenter,
                    child: (state is LoadingUploadImagesState)
                        ? CircularProgressIndicator(color: AppColors.primary500)
                        : GradientElevatedButton(
                            label: 'continue'.tr(),
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                mediaBloc.add(UploadVehicleImagesListEvent());
                              }
                            },
                            suffix: arrowContainer(),
                          ),
                  ),
                SizedBox(height: 60.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
