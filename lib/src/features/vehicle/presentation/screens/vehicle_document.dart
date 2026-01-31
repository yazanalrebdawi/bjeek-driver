import 'dart:math';
import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_states.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/maps_helper.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../../domain/entity/vehicle_entity.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';
import '../widgets/upload_container.dart';

class VehicleLegalDocument extends StatelessWidget {
  VehicleLegalDocument({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    VehicleBloc vehicleBloc = VehicleBloc.get(context);
    return BlocConsumer<MediaBloc, MediaStates>(
      listener: (context, state) {
        if(state is SuccessResubmitDocsState){
          vehicleBloc.add(GetCurrentDriverEvent());
        }
        if(state is ErrorResubmitDocsState){
          ToastHelper.notificationToast(msg: state.message);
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
                  readOnly: vehicleBloc.isStepsLocked,
                  controller: vehicleBloc.vehicleFormNumber,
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
                  title: 'vehicle_form'.tr(),
                  type: VehicleDocumentType.istimara,
                ),
                SizedBox(height: 20.h),
                UploadRow(
                  title: 'Insurance_policy'.tr(),
                  type: VehicleDocumentType.insurance,
                  /* onUpload: () async {
                bloc.add(UploadVehicleImageEvent(type: VehicleDocumentType.insurance)
                );
              },*/
                ),
                SizedBox(height: 60.h),
                if (vehicleBloc.isStepsLocked == false)
                  Align(
                    alignment: AlignmentGeometry.bottomCenter,
                    child: GradientElevatedButton(
                      label: 'continue'.tr(),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          vehicleBloc.lastCompleteStep = max(
                            vehicleBloc.lastCompleteStep,
                            vehicleBloc.activeStep,
                          );
                          vehicleBloc.add(ChangeStepEvent(index: vehicleBloc.activeStep + 1));
                          vehicleBloc.add(
                            UpdateVehicleEvent(
                              vehicleBloc.vehicle.copyWith(
                                isTimaraNumber:
                                    vehicleBloc.vehicleFormNumber.text,
                              ),
                            ),
                          );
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
