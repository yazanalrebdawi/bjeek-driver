import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/core/widgets/custom_cashed_image.dart';
import 'package:driver_app/src/features/auth/domain/usecase/auth_usecase.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:driver_app/src/features/auth/presentation/bloc/auth_events.dart';
import 'package:driver_app/src/features/splash/presentation/bloc/app_bloc.dart';
import 'package:driver_app/src/features/driver/presentation/widget/custom_switcher.dart';
import 'package:flutter/cupertino.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/dependency_injection/service_locator.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/utils/app_icons.dart';
import '../../../auth/presentation/bloc/auth_states.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isRTL = context.locale.languageCode == 'ar';
    return Drawer(
      width: 318,
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: isRTL ? Radius.circular(32.r) : Radius.zero,
            bottomLeft: isRTL ? Radius.circular(32.r) : Radius.zero,
            topRight: isRTL ? Radius.zero : Radius.circular(32.r),
            bottomRight: isRTL ? Radius.zero : Radius.circular(32.r),
          ),
          border: Border.fromBorderSide(
            BorderSide(color: AppColors.borderColor, width: 1),
          ),
        ),
        padding: EdgeInsets.fromLTRB(16.w, 56.h, 16.w, 56.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserCard(context),
            _buildMenuItem(
              icon: AppIcons.carIcon,
              text: 'my_trips'.tr(),
              tap: () {
                context.push(RoutesPath.allTripPage);
              },
            ),
            _buildMenuItem(
              icon: AppIcons.carIcon,
              text: 'vehicles'.tr(),
              tap: () {
                context.push(RoutesPath.driverVehiclesScreen);
              },
            ),
           /* Container(
              margin: EdgeInsetsGeometry.only(top: 10.h),
              height: 1.h,
              width: 286.w,
              color: AppColors.gray200,
            ),
            _buildMenuItem(
              icon: AppIcons.headphonesIcon,
              text: 'technical_support'.tr(),
            ),
            _buildMenuItem(icon: AppIcons.settingsIcon, text: 'settings'.tr()),*/
            _buildLanguageSwitcher(context),
            Spacer(),
            _logoutMenu()
          ],
        ),
      ),
    );
  }
}

Widget _buildUserCard(BuildContext context) {
  String name = AppBloc.get(context).driverModel?.fullName ?? '';
  String imagePath = AppBloc.get(context).driverModel?.picturePath ?? '';
  print(imagePath);
  return GestureDetector(
    onTap: () {
      context.push(RoutesPath.driverProfile);
    },
    child: Row(
      children: [
        Container(
          width: 56.w,
          height: 56.h,
          decoration: AppDecorations.profileImageDeco(),
          child: CustomCashedImage(
            url: imagePath,
            errorIcon: Icon(CupertinoIcons.person, color: AppColors.medGray),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: 150.w,
                child: Text(name, style: AppTextStyles.getBoldStyle(),overflow: TextOverflow.ellipsis,)),
            /*Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 16),
                SizedBox(width: 4.w),
                Text('4.9', style: AppTextStyles.getBoldStyle(
                  fontSize: 14.sp,color: AppColors.secondary400
                )
                ),
              ],
            ),*/
          ],
        ),
        Expanded(child: SizedBox()),
        Image.asset(AppIcons.arrowIcon, height: 16.h, width: 16.w),
      ],
    ),
  );
}

Widget _buildMenuItem({
  required String icon,
  required String text,
  void Function()? tap,
}) {
  return Container(
    width: 286.w,
    height: 72.h,
    margin: EdgeInsets.only(top: 5.h),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: tap,
      child: Row(
        children: [
          Container(
            clipBehavior: Clip.hardEdge,
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.w),
            height: 40.h,
            width: 40.w,
            decoration: AppDecorations.circleDecoration(),
            child: Image.asset(icon, height: 10.h, width: 10.w),
          ),
          SizedBox(width: 16.w),
          Text(
            text,
            style: AppTextStyles.getRegularStyle(color: AppColors.darkGray),
          ),
          Spacer(),
          Image.asset(AppIcons.arrowIcon, height: 16.h, width: 16.w),
        ],
      ),
    ),
  );
}

Widget _logoutMenu() {
  return BlocProvider(
    create: (context) => AuthBloc(authUseCase: di<AuthUseCase>()),
    child: BlocConsumer<AuthBloc, AuthStates>(
      listener:(context, state){
        if(state is SuccessLogoutState){
          context.go(RoutesPath.loginPage);
        }
      },
      builder: (context, state) {
        return Container(
          width: 286.w,
          height: 72.h,
          margin: EdgeInsets.only(top: 5.h),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              AuthBloc.get(context).add(LogoutEvent());
            },
            child: Row(
              children: [
                Container(
                  clipBehavior: Clip.hardEdge,
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.w),
                  height: 40.h,
                  width: 40.w,
                  decoration: AppDecorations.circleDecoration(),
                  child: Icon(Icons.logout, color: AppColors.red),
                ),
                SizedBox(width: 16.w),
                Text(
                  'logout'.tr(),
                  style: AppTextStyles.getRegularStyle(color: AppColors.red),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
Widget _buildLanguageSwitcher(BuildContext context) {
  final isEnglish = context.locale.languageCode == 'en';

  return Container(
    width: 286.w,
    height: 72.h,
    margin: EdgeInsets.only(top: 5.h),
    child: Row(
      children: [
        Container(
          clipBehavior: Clip.hardEdge,
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.w),
          height: 40.h,
          width: 40.w,
          decoration: AppDecorations.circleDecoration(),
          child: Icon(
            Icons.language,
            size: 20.sp,
            color: AppColors.darkGray,
          ),
        ),
        SizedBox(width: 16.w),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'language'.tr(),
              style: AppTextStyles.getRegularStyle(color: AppColors.darkGray),
            ),
            SizedBox(height: 2.h),
            Text(
              isEnglish ? 'english'.tr() : 'arabic'.tr(),
              style: AppTextStyles.getRegularStyle(
                color: AppColors.medGray,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
        Spacer(),
        CustomSwitch(
          value: isEnglish,
          onChanged: (value) {
            context.setLocale(
              value ? const Locale('en', 'US') : const Locale('ar'),
            );
          },
        ),
      ],
    ),
  );
}

