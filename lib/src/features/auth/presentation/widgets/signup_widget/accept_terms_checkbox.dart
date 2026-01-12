import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/typography.dart';
import '../../../../../core/widgets/custom_check_box.dart';

Widget acceptTermsCheckBox({required bool termsAccept}){
  return
    CustomCheckboxFormField(
    value: termsAccept,
    onChanged: (bool? value) {
      if(value!=null)  termsAccept=value ;
    },
    title: Text("accept_terms".tr(),style: AppTextStyles.getLightStyle(color: AppColors.black500),),
      validator: (value)=>ValidatorManager.requiredAcceptTerms(value),
  );
}