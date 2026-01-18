import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_basic_info.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_document.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_picture.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/back_arrow_button.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_states.dart';
import '../widgets/step_widgets.dart';
import 'bank_info_section.dart';

class AddVehicleInfoScreen extends StatelessWidget {
  const AddVehicleInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VehicleBloc, VehicleStates>(
      listener: (context, state) {
        if(state is ErrorCreatePaymentAccount){
          ToastHelper.notificationToast(msg: state.message);
        }
        if(state is ErrorCreateVehicle){
          ToastHelper.notificationToast(msg: state.message);
        }
      },
      builder: (context, state) {
        int activeStep = VehicleBloc.get(context).activeStep;
        int totalStep = VehicleBloc.get(context).totalStep;
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 78.h,
            leadingWidth: 75.w,
            leading: backArrowButton(context: context),
            actions: [
              Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: Text(
                  "step_from".tr(
                    namedArgs: {"active": "${activeStep+1}", "total": "$totalStep"},
                  ),
                  style: AppTextStyles.getBoldStyle(
                    color: AppColors.black,
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: AppPaddings.defaultScreen,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  stepper(context: context),
                  SizedBox(height: 20.h),
                  stepsIndicator(totalStep: totalStep, activeStep: activeStep),
                  SizedBox(height: 30.h,),
                  _buildStepBody(activeStep),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepBody(int step) {
    switch (step) {
      case 0:
        return VehicleBasicInfo();
       case 1:
        return VehicleLegalDocument();
      case 2:
        return VehiclePicture();
      case 3:
        return BankInfoSection();
      default:
        return const SizedBox.shrink();
    }
  }
}
