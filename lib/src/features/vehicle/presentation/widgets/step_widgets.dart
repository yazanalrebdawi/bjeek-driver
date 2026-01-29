import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import '../../../../core/theme/app_decorations.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';

EasyStepper stepper({required BuildContext context}){
  return   EasyStepper(
    enableStepTapping: true,
    showTitle: false,
    showStepBorder: false,
    padding: EdgeInsetsGeometry.zero,
    stepRadius: 28.r,
    activeStep: VehicleBloc.get(context).activeStep,
    onStepReached: (index){
      if(VehicleBloc.get(context).isStepsLocked || VehicleBloc.get(context).driverStatus==2){
        VehicleBloc.get(context).add(ChangeStepEvent(index: index));
      }
      else {
        if (index <= VehicleBloc.get(context).lastCompleteStep + 1) {
          VehicleBloc.get(context).add(ChangeStepEvent(index: index));
        } else {
          ToastHelper.notificationToast(
              msg: "complete_that_step_first".tr(namedArgs: {
                "step": "$index"
              }));
        }
      }
    },
    lineStyle: const LineStyle(
      lineLength: 30,
      lineThickness: 0.5,
      activeLineColor: AppColors.backgroundColor,
      defaultLineColor: AppColors.backgroundColor,
    ),
    finishedStepIconColor: AppColors.white,
    finishedStepBoxShadow: [AppDecorations.stepShadow],
    activeStepBoxShadow: [AppDecorations.stepShadow],
    unreachedStepBoxShadow: [AppDecorations.stepShadow],
    activeStepBackgroundColor: AppColors.primary600,
    finishedStepBackgroundColor: AppColors.primary600,
    activeStepTextColor: AppColors.white,
    unreachedStepBackgroundColor: Colors.grey.shade300,
    steps: [
      stepContainer(stepNumber: '1'),
      stepContainer(stepNumber: '2'),
      stepContainer(stepNumber: '3'),
      stepContainer(stepNumber: '4'),
    ],
  );
}

EasyStep stepContainer({required String stepNumber}) {
  return EasyStep(
    topTitle: false,
    customStep: Container(
      decoration: AppDecorations.circleShadowDecoration(),
      child: Center(
        child: Text(
          stepNumber,
          style: AppTextStyles.getBoldStyle(color: AppColors.black500,fontSize: 20.sp),
        ),
      ),
    ),
    finishIcon: Icon(Icons.check)
  );
}

StepProgressIndicator stepsIndicator({required int totalStep,required int activeStep}){
  return StepProgressIndicator(
    padding: 0,
    totalSteps: totalStep,
    currentStep: activeStep + 1,
    size: 6.w,
    roundedEdges: Radius.circular(30.r),
    selectedColor: AppColors.primary300,
    unselectedColor: AppColors.sliderBackground,
  );
}
