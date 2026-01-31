import 'package:driver_app/src/core/helpers/toast_helper.dart';
import 'package:driver_app/src/core/routes/routes_path.dart';
import 'package:driver_app/src/core/theme/app_paddings.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_bloc.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/media_bloc/media_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/bloc/vehicle_bloc/vehicle_events.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_basic_info.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_document.dart';
import 'package:driver_app/src/features/vehicle/presentation/screens/vehicle_picture.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_states.dart';
import '../service/vehicle_service.dart';
import '../widgets/back_arrow.dart';
import '../widgets/locked_bottom_sheet.dart';
import '../widgets/step_widgets.dart';
import 'bank_info_section.dart';

class AddVehicleInfoScreen extends StatefulWidget {
  String from;

  AddVehicleInfoScreen({super.key, required this.from});

  @override
  State<AddVehicleInfoScreen> createState() => _AddVehicleInfoScreenState();
}

class _AddVehicleInfoScreenState extends State<AddVehicleInfoScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.from == 'signup')  {
      VehicleBloc.get(context).resetVehicleData();
      MediaBloc.get(context).resetImages();
    }
    VehicleBloc.get(context).add(GetCurrentDriverEvent());
    if (VehicleDraftService.current.vehicleId != null) {
      MediaBloc.get(context).add(GetFilteredDocuments(documentState: 0, vehicleId: VehicleDraftService.current.vehicleId!,),);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VehicleBloc, VehicleStates>(
      listener: (context, state) {
        if (state is SuccessCreateVehicle) {
          VehicleBloc.get(context).add(LockStepsEvent());
          VehicleBloc.get(context).add(GetCurrentDriverEvent());
        }
        if (state is ErrorCreateVehicle) {
          ToastHelper.notificationToast(msg: state.message);
        }
        if (state is SuccessGetCurrentDriver && VehicleBloc.get(context).driverStatus == 5) {
          context.go(RoutesPath.mapPage);
        }
        if (state is VehicleInspectionApprovedState) {
          context.go(RoutesPath.mapPage);
        }
        if (state is SuccessGetCurrentDriver && VehicleBloc.get(context).driverStatus == 2) {
          if (VehicleBloc.get(context).vehicle.vehicleId != null) {
            MediaBloc.get(context).add(GetRejectedDocuments(vehicleId: VehicleBloc.get(context).vehicle.vehicleId!,),);
          }
        }
        if(state is SuccessGetCurrentDriver && VehicleBloc.get(context).vehicle.vehicleId != null){
          if(VehicleBloc.get(context).driverStatus == 4 || VehicleBloc.get(context).driverStatus == 5){
            MediaBloc.get(context).add(GetFilteredDocuments(documentState: -1, vehicleId: VehicleBloc.get(context).vehicle.vehicleId!));
          }
        }
        if(state is SuccessGetCurrentDriver && VehicleBloc.get(context).vehicle.vehicleId != null){
          if(VehicleBloc.get(context).driverStatus == 3){
            MediaBloc.get(context).add(GetFilteredDocuments(documentState: 1, vehicleId: VehicleBloc.get(context).vehicle.vehicleId!));
          }
        }
        if (state is VehicleDocumentApprovedState) {
          MediaBloc.get(context).add(GetFilteredDocuments(documentState: 1, vehicleId: VehicleBloc.get(context).vehicle.vehicleId!));
          MediaBloc.get(context).add(GetRejectedDocuments(vehicleId: VehicleBloc.get(context).vehicle.vehicleId!));
          ToastHelper.notificationToast(msg: 'approved_doc'.tr());
        }
        if (state is VehicleDocumentRejectedState) {
         MediaBloc.get(context).add(AddRejectedDocsEvent(newDoc: state.document));
        }
      },
      builder: (context, state) {
        int activeStep = VehicleBloc.get(context).activeStep;
        int totalStep = VehicleBloc.get(context).totalStep;
        bool isLocked = VehicleBloc.get(context).isStepsLocked;
        int status = VehicleBloc.get(context).driverStatus;

        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 78.h,
            leadingWidth: 68.w,
            leading: backArrowSteps(context: context, activeStep: activeStep),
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
          bottomSheet: (isLocked || status != -1)
              ? getBottomSheet(context)
              : null,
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
