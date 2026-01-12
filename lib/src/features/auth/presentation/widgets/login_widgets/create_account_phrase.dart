import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/routes/routes_path.dart';

Widget createAccountPhrase ({required BuildContext context}){
  return Padding(
    padding: EdgeInsets.only(top: 200.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("do_not_have_account".tr(),style: AppTextStyles.getRegularStyle(color: AppColors.black),),
        TextButton(onPressed: (){
          context.push(RoutesPath.signUpPage);
        }, child:Text("create_it_now".tr(),style: AppTextStyles.getRegularStyle(color: AppColors.primary500),),
        )

      ],
    ),
  );


}