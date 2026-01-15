import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../bloc/auth_bloc.dart';
import '../../bloc/auth_events.dart';

Widget loginButton({required BuildContext context,required TextEditingController phoneController,required formKey}){
  return GradientElevatedButton(
    label: "continue".tr(),
    fullWidth: true,
    onPressed: () {
      if (formKey.currentState!.validate()) {
        AuthBloc.get(context).add(SendOtpEvent(phoneNumber: "+966${phoneController.text}",processType: 1));
      }
    },
    suffix: arrowContainer(),
  );
}

Widget arrowContainer(){
  return  Container(
    width:  32.w,
    height: 32.h,
    decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(8.r)
    ),
    child: const Icon(
      Icons.arrow_forward,
      color: Colors.white,
    ),
  );
}
