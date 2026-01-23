import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/auth/data/data_source/local_data_source.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_basic_info.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_document.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_picture.dart';
import 'package:driver_app/src/features/vehicle/presentation/service/cached_steps.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/back_arrow_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_states.dart';
import '../widgets/locked_bottom_sheet.dart';
import '../widgets/step_widgets.dart';
import 'bank_info_section.dart';

class AddVehicleInfoScreen extends StatefulWidget {
  const AddVehicleInfoScreen({super.key});

  @override
  State<AddVehicleInfoScreen> createState() => _AddVehicleInfoScreenState();
}

class _AddVehicleInfoScreenState extends State<AddVehicleInfoScreen> {

  @override
  void initState(){
    super.initState();
    _checkStepsLock();
  }


  Future<void> _checkStepsLock() async {
    final isLocked = await StepsCache.getIsStepsLocked();

    if (isLocked) {
      VehicleBloc.get(context).add(GetCurrentDriverEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VehicleBloc, VehicleStates>(
      listener: (context, state) {
        if (state is ErrorCreatePaymentAccount) {
          ToastHelper.notificationToast(msg: state.message);
        }
        if (state is ErrorCreateVehicle) {
          ToastHelper.notificationToast(msg: state.message);
        }
        if(state is SuccessGetCurrentDriver && VehicleBloc.get(context).driverStatus==5){
          context.go(RoutesPath.mapPage);
        }
        if(state is VehicleInspectionApprovedState){
          context.go(RoutesPath.mapPage);
        }
        if(state is VehicleDocumentApprovedState){
          ToastHelper.notificationToast(msg: 'تمت الموافقة على جميع الوثائق');
        }

      },
      builder: (context, state) {
        int activeStep = VehicleBloc.get(context).activeStep;
        int totalStep = VehicleBloc.get(context).totalStep;
        bool isLocked = VehicleBloc.get(context).isStepsLocked;
        int status = VehicleBloc.get(context).driverStatus;

        return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              FocusScope.of(context).unfocus();

              if (Navigator.of(context).canPop()) {
                Navigator.of(context).maybePop();
              }
            },
          child: Scaffold(
            appBar: AppBar(
              toolbarHeight: 78.h,
              leadingWidth: 68.w,
              leading: backArrowButton(context: context),
              actions: [
                Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: Text(
                    "step_from".tr(
                      namedArgs: {
                        "active": "${activeStep + 1}",
                        "total": "$totalStep",
                      },
                    ),
                    style: AppTextStyles.getBoldStyle(
                      color: AppColors.black,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ],
            ),
            bottomSheet: (isLocked || status!=-1) ? getBottomSheet(context) : null,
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
                    SizedBox(height: 30.h),
                    _buildStepBody(activeStep),
                    if (isLocked) SizedBox(height: 150.h),
                  ],)))
          ))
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
