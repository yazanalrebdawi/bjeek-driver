import 'dart:io';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/widgets/custom_cashed_image.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/maps_helper.dart';

class UploadRow extends StatelessWidget {
  final String title;
  final bool isRequired;
  final VehicleDocumentType type;
  final String? uploadText;

  const UploadRow({
    super.key,
    required this.title,
    required this.type,
    this.isRequired = true,
    this.uploadText,
  });

  @override
  Widget build(BuildContext context) {
    final mediaBloc = MediaBloc.get(context);
    final vehicleBloc = VehicleBloc.get(context);

    final previewImage = mediaBloc.imageFiles[type];
    final url = mediaBloc.imageUrls[type];
    final isRejected = mediaBloc.isDocumentRejected(type);
    final rejectedDoc = mediaBloc.rejectedDocumentByType(type);

    return FormField<File>(
      validator: (value) {
        if (isRequired && previewImage == null && url == null) {
          return 'validate_null'.tr(namedArgs: {"field": title});
        }
        return null;
      },
      builder: (fieldState) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          decoration: AppDecorations.defContainerBorder(
            color: isRejected ? AppColors.white : AppColors.backgroundColor,
            borderColor:
            isRejected ? AppColors.borderColor : AppColors.backgroundColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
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
                      ),
                      if (isRequired)
                        Text(
                          '*',
                          style: AppTextStyles.getBoldStyle(
                            color: Colors.red,
                            fontSize: 16.sp,
                          ),
                        ),
                    ],
                  ),
                  const Spacer(),
                  IgnorePointer(
                    ignoring: vehicleBloc.isStepsLocked,
                    child: GestureDetector(
                      onTap: () {
                        if (vehicleBloc.isStepsLocked) return;
                        if(isRejected) {
                          mediaBloc.onUploadRejectedImage(type: type,vehicleId: vehicleBloc.vehicle.vehicleId );
                        }
                        else {
                          mediaBloc.onUploadImage(type: type);
                        }
                        fieldState.didChange(previewImage);
                      },
                      child: Container(
                        width: 120.w,
                        height: 120.h,
                        decoration: AppDecorations.defContainerBorder(),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: isRejected && rejectedDoc?.documentUrl != null
                              ? CustomCashedImage(
                            url: rejectedDoc!.documentUrl,
                          )
                              : url != null
                              ? CustomCashedImage(url: url)
                              : previewImage != null
                              ? Image.file(
                            previewImage,
                            fit: BoxFit.cover,
                          )
                              : Column(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add,
                                  color: AppColors.slate400),
                              SizedBox(height: 4.h),
                              Text(
                                uploadText ??
                                    'upload_image'.tr(),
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
                  ),
                ],
              ),
              SizedBox(height: 10.h,),
              if (isRejected && rejectedDoc != null)
                rejectContainer(text: rejectedDoc.reason ?? 'retry_upload'.tr()),
              if (fieldState.hasError)
                Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Text(
                    fieldState.errorText!,
                    style:
                    TextStyle(color: Colors.red, fontSize: 12.sp),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}


Widget rejectContainer({required String text}) {
  return Container(
    height: 54.h,
    width: 358.w,
    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
    decoration: AppDecorations.defContainerBorder(
      color: AppColors.lightYellow,
      borderColor: AppColors.yellow,
      radius: 12.r,
    ),
    child: Row(
      children: [
        Container(
          height: 30.h,
          width:  30.w,
          decoration: AppDecorations.circleDecoration(color: const Color(0xFFFF8D28)),
          child: const Icon(
            Icons.error_outline,
            color: AppColors.white,
            size: 15,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.getRegularStyle(
            fontSize: 14.sp,
            color: AppColors.brown,
          ),
        ),
      ],
    ),
  );
}
