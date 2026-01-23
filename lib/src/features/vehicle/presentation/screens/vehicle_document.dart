import 'dart:math';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';
import '../widgets/upload_container.dart';

class VehicleLegalDocument extends StatelessWidget {
  VehicleLegalDocument({super.key});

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
              "vehicle_legal_doc".tr(),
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
            SizedBox(height: 30.h),
            CustomTextFormField(
              readOnly: bloc.isStepsLocked,
              controller: bloc.vehicleFormNumber,
              labelText: "vehicle_form_num".tr(),
              keyboardType: TextInputType.number,
              validator: (v) => ValidatorManager.validateSaudiIstimara(v),
              inputFormater: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
            ),
            SizedBox(height: 20.h),

            UploadRow(
              readOnly: bloc.isStepsLocked,
              title: 'vehicle_form'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.istimara],
              type: VehicleDocumentType.istimara ,
             /* onUpload: () async {
                bloc.add(
                  UploadVehicleImageEvent(type: VehicleDocumentType.istimara),
                );
              },*/
            ),
            SizedBox(height: 20.h),

            UploadRow(
              readOnly: bloc.isStepsLocked,
              title: 'Insurance_policy'.tr(),
              previewImage: bloc.imageFiles[VehicleDocumentType.insurance],
              type:VehicleDocumentType.insurance
             /* onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.insurance)
                );
              },*/
            ),

            SizedBox(height: 60.h),
            Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: GradientElevatedButton(
                label: 'continue'.tr(),
                onPressed: () {
                  if(bloc.isStepsLocked==false) {
                    if (formKey.currentState!.validate()) {
                      bloc.lastCompleteStep =
                          max(bloc.lastCompleteStep, bloc.activeStep,);
                      bloc.add(
                        ChangeStepEvent(
                          index: bloc.activeStep + 1,
                        ),
                      );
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
