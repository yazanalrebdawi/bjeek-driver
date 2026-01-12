import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';

import 'app_borders.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme() {
    return ThemeData(
      primaryColor: AppColors.primary500,

      scaffoldBackgroundColor: AppColors.white,

      appBarTheme: AppBarTheme(
        color: AppColors.white,
        centerTitle: false,
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: AppBorders.defaultBorderFields(),
        enabledBorder: AppBorders.defaultBorderFields(),
        focusedBorder: AppBorders.defaultBorderFields(),
        errorBorder: AppBorders.errorBorder(),
        hintStyle: AppTextStyles.getRegularStyle(color: AppColors.grey),
        labelStyle: AppTextStyles.getRegularStyle(color: AppColors.grey),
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
