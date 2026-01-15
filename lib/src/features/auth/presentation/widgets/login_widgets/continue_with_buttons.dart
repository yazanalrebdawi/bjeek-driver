import 'package:driver_app/src/core/utils/app_assets.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_borders.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/elevated_buttons/custom_elevated_button.dart';

Widget _continueWithButton({
  required String label,
  required  Function()? onPressed,
  Widget ? suffix
}){
  return Padding(
    padding: EdgeInsetsGeometry.only(top: 12.h),
    child: CustomElevatedButton(
        label: label,
        onPressed: onPressed,
        shape: AppBorders.coloredBorderOutline(),
        buttonColor: AppColors.white,
        textColor: AppColors.black,
        suffix: suffix,
        fullWidth: true,
      ),
  );
}

Widget continueWithGoogle(){
  return _continueWithButton(
      label: "google_continue".tr(),
      suffix: Image.asset(AppAssets.gmailPic),
      onPressed: (){},
  );
}

Widget continueWithFacebook(){
  return _continueWithButton(
    label: "facebook_continue".tr(),
    suffix: Image.asset(AppAssets.facebookPic),
    onPressed: (){},
  );
}

Widget continueWithApple(){
  return _continueWithButton(
    label: "apple_continue".tr(),
    suffix: Image.asset(AppAssets.applePic),
    onPressed: (){},
  );
}