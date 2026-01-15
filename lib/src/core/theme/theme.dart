import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';

import 'app_borders.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme() {
    return ThemeData(
      primaryColor: AppColors.primary500,

      scaffoldBackgroundColor: AppColors.backgroundColor,

      appBarTheme: AppBarTheme(
        color: AppColors.backgroundColor,
        surfaceTintColor: AppColors.backgroundColor,
        foregroundColor: AppColors.backgroundColor,
        centerTitle: false,
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: AppBorders.defaultBorder(),
        enabledBorder: AppBorders.defaultBorder(),
        focusedBorder: AppBorders.defaultBorder(),
        errorBorder: AppBorders.errorBorder(),
        hintStyle: AppTextStyles.getRegularStyle(color: AppColors.gray500),
        labelStyle: AppTextStyles.getRegularStyle(color: AppColors.gray500),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary500,
          overlayColor:    AppColors.primary100,
          shape: AppBorders.buttonDefBorder(),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary500,
          textStyle: AppTextStyles.getMediumStyle(),
        ),
      ),
      dropdownMenuTheme: DropdownMenuThemeData()
    );
  }
}
