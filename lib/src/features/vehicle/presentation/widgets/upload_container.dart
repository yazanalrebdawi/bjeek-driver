import 'dart:io';

import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/maps_helper.dart';
import '../bloc/media_bloc/media_states.dart';

class UploadRow extends StatelessWidget {
  final String title;
  final bool isRequired;

  // final Future<void> Function() onUpload;
  final File? previewImage;
  final String? uploadText;
  final bool readOnly;
  final VehicleDocumentType type;

  const UploadRow({
    super.key,
    required this.title,
    this.isRequired = true,
    //required this.onUpload,
    required this.type,
    this.previewImage,
    this.uploadText,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    MediaBloc bloc = MediaBloc.get(context);
    return FormField<File>(
      validator: (value) {
        if (isRequired && previewImage == null) {
          return 'validate_null'.tr(namedArgs: {"field": title});
        }
        return null;
      },
      builder: (fieldState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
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
                            fontSize: 16.sp,
                          ),
                        ),
                    ],
                  ),
                  const Spacer(),
                  IgnorePointer(
                    ignoring: readOnly,
                    child: GestureDetector(
                      onTap: () async {
                        if (readOnly) return;
                        bloc.onUploadImage(type: type);
                        //await onUpload();
                        fieldState.didChange(previewImage); // notify FormField
                      },
                      child: Container(
                        width: 120.w,
                        height: 120.h,
                        decoration: AppDecorations.defContainerBorder(),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: previewImage != null
                              ? Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.h,
                                    vertical: 20.w,
                                  ),
                                  decoration: AppDecorations.defContainerBorder(
                                    borderThick: 0,
                                    radius: 4.r,
                                  ),
                                  child: Image.file(
                                    previewImage!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.broken_image,
                                      size: 40,
                                    ),
                                  ),
                                )
                              : Column(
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
                  ),
                ],
              ),
            ),
            if (fieldState.hasError)
              Padding(
                padding: EdgeInsets.only(left: 8.w, top: 4.h),
                child: Text(
                  fieldState.errorText!,
                  style: TextStyle(color: Colors.red, fontSize: 12.sp),
                ),
              ),
          ],
        );
      },
    );
  }
}
