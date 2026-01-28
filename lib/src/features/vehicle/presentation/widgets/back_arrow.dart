import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_decorations.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';
import 'exit_confirmation_dialog.dart';

Widget backArrowSteps({
  required BuildContext context,
  required int activeStep,
}){
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 10.w),
    width: 52.w,
    height: 52.h,
    decoration: AppDecorations.circleShadowDecoration(),
    child: Center(
      child: IconButton(
        onPressed: () {
          if (activeStep > 0) {
            VehicleBloc.get(
              context,
            ).add(ChangeStepEvent(index: activeStep - 1));
          }
          else if (activeStep==0){
            showExitConfirmationDialog(context);
          }
          else {
            context.pop();
          }
        },
        icon: Icon(Icons.arrow_back, color: AppColors.black),
      ),
    ),
  );
}
