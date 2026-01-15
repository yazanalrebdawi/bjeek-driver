import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/widgets/custom_text_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../bloc/vehicle_bloc.dart';
import '../bloc/vehicle_events.dart';
import '../widgets/upload_container.dart';

class VehicleLegalDocument extends StatelessWidget {
  const VehicleLegalDocument({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text("vehicle_legal_doc".tr(), style: AppTextStyles.getBoldStyle(fontSize: 26.sp)),
          SizedBox(height: 3.h,),
          Text(
            "ensure_details".tr(),
            style: AppTextStyles.getBoldStyle(color: AppColors.gray500,fontSize: 12.sp),
          ),
          SizedBox(height: 30.h,),
          CustomTextFormField(labelText: "vehicle_form_num".tr(),),
          SizedBox(height: 20.h,),

          UploadRow(title: 'vehicle_form'.tr(), onUpload: () {  },isRequired: true,),
          SizedBox(height: 20.h,),

          UploadRow(title: 'Insurance_policy'.tr(), onUpload: () {  },),

          SizedBox(height: 60.h,),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: GradientElevatedButton(
              label: 'continue'.tr(),
              onPressed: () {
                VehicleBloc.get(
                  context,
                ).add(ChangeStepEvent(index: VehicleBloc.get(context).activeStep + 1));
              },
              suffix: arrowContainer(),
            ),
          ),







        ],
      ),
    );
  }
}