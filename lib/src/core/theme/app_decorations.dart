import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class AppDecorations {

  static Decoration defButtonDecoration = BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        AppColors.primary600,
        AppColors.primary400,
        AppColors.primary500,
        AppColors.primary600,
        AppColors.primary700,


      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16.r),
    boxShadow: [
      BoxShadow(
        color: AppColors.black.withOpacity(0.2),
        blurRadius: 6,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
