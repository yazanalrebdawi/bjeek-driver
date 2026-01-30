import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_decorations.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/routes_path.dart';
import '../../../../core/utils/app_icons.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 318,
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: AppDecorations.drawerDecoration,
        padding: EdgeInsets.fromLTRB(16.w, 56.h, 16.w, 56.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserCard(),
            _buildMenuItem(icon: AppIcons.carIcon, text: 'my_trips'.tr(), tap: () {
              context.push(RoutesPath.allTripPage);
            }),
            _buildMenuItem(icon: AppIcons.locationIcon, text: 'saved_locations'.tr()),
            _buildMenuItem(icon: AppIcons.giftIcon, text: 'offers_and_rewards'.tr()),
          Container(
            margin: EdgeInsetsGeometry.only(top: 10.h),
            height: 1.h,
            width: 286.w,
            color: AppColors.gray200,
          ),
            _buildMenuItem(icon: AppIcons.headphonesIcon, text: 'technical_support'.tr()),
            _buildMenuItem(icon: AppIcons.settingsIcon, text: 'settings'.tr()),


          ],
        ),
      ),
    );
  }
}

Widget _buildUserCard(){
  return Row(
    children: [
      Container(
        width: 56.w,
        height: 56.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            width: 4,
            color: const Color(0xFFF1F5F9),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              offset: const Offset(0, 4),
              blurRadius: 6,
              spreadRadius: -4,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              offset: const Offset(0, 10),
              blurRadius: 15,
              spreadRadius: -3,
            ),
          ],
        ),
      ),
      const SizedBox(width: 12),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'محمد',
            style: AppTextStyles.getBoldStyle()
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.amber, size: 16),
              SizedBox(width: 4.w),
              Text('4.9', style: AppTextStyles.getBoldStyle(
                fontSize: 14.sp,color: AppColors.secondary400
              )
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

Widget _buildMenuItem({required String icon, required String text,void Function()? tap}) {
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
            padding: EdgeInsets.symmetric(horizontal: 5.w,vertical: 8.w),
            height: 40.h,
            width: 40.w,
            decoration: AppDecorations.circleDecoration(),
            child: Image.asset(icon,height: 10.h,width: 10.w,),
          ),
          SizedBox(width: 16.w),
          Text(text, style: AppTextStyles.getRegularStyle(color: AppColors.darkGray)),
          Spacer(),
          Image.asset(AppIcons.arrowIcon,height: 16.h,width: 16.w,),
        ],
      ),
    ),
  );
}

