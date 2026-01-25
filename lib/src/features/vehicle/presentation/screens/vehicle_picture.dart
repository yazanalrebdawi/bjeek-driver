import 'dart:math';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../../domain/entity/vehicle_entity.dart';
import '../bloc/media_bloc/media_events.dart';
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
          vehicleBloc.add(CreateVehicleEvent(MediaBloc.get(context).documentsList));
        }
        if (state is ErrorUploadImagesState) {
          ToastHelper.notificationToast(msg: state.message);
        }
      },
      builder: (context, state) {
        MediaBloc mediaBloc = MediaBloc.get(context);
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
                  previewImage:
                      mediaBloc.imageFiles[VehicleDocumentType.frontPicture],
                  type: VehicleDocumentType.frontPicture,
                  /*onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.frontPicture,
                  ),
                );
                },*/
                  readOnly: vehicleBloc.isStepsLocked,
                ),

                UploadRow(
                  title: 'back_image'.tr(),
                  previewImage:
                      mediaBloc.imageFiles[VehicleDocumentType.backPicture],
                  type: VehicleDocumentType.backPicture,
                  /*onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.backPicture,
                  ),
                );
              },*/
                  readOnly: vehicleBloc.isStepsLocked,
                ),

                UploadRow(
                  title: 'right_side_image'.tr(),
                  previewImage: mediaBloc
                      .imageFiles[VehicleDocumentType.sideRightPicture],
                  type: VehicleDocumentType.sideRightPicture,
                  /*  onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.sideRightPicture,
                  ),
                );
              },*/
                  readOnly: vehicleBloc.isStepsLocked,
                ),

                UploadRow(
                  title: 'left_side_image'.tr(),
                  previewImage:
                      mediaBloc.imageFiles[VehicleDocumentType.sideLeftPicture],
                  type: VehicleDocumentType.sideLeftPicture,
                  /*onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.sideLeftPicture,
                  ),
                );
              },*/
                  readOnly: vehicleBloc.isStepsLocked,
                ),

                UploadRow(
                  title: 'inside_vehicle_image'.tr(),
                  previewImage:
                      mediaBloc.imageFiles[VehicleDocumentType.interiorPicture],
                  type: VehicleDocumentType.interiorPicture,
                  /*   onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(
                    type: VehicleDocumentType.interiorPicture,
                  ),
                );
              },*/
                  readOnly: vehicleBloc.isStepsLocked,
                ),
                SizedBox(height: 20.h),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: GradientElevatedButton(
                    label: 'continue'.tr(),
                    onPressed: () {
                      if (vehicleBloc.isStepsLocked == false) {
                        if (formKey.currentState!.validate()) {
                          mediaBloc.add(UploadVehicleImagesListEvent());
                          vehicleBloc.lastCompleteStep = max(vehicleBloc.lastCompleteStep, vehicleBloc.activeStep,);
                          vehicleBloc.add(UpdateVehicleEvent(vehicleBloc.vehicle.copyWith(documents: mediaBloc.documentsList,),),);
                          vehicleBloc.add(ChangeStepEvent(index: vehicleBloc.activeStep + 1),);
                          vehicleBloc.add(CreateVehicleEvent(MediaBloc.get(context).documentsList));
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
      },
    );
  }
}
