import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_borders.dart';

class CustomCheckboxFormField extends FormField<bool> {
  CustomCheckboxFormField({
    super.key,
    required bool value,
    required ValueChanged<bool?> onChanged,
    String? Function(bool?)? validator,
    Widget? title,
    Widget? subtitle,
  }) : super(
    initialValue: value,
    validator: validator,
    builder: (FormFieldState<bool> state) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CheckboxListTile(
            value: state.value ?? false,
            onChanged: (val) {
              state.didChange(val);
              onChanged(val);
            },
            title: title,
            subtitle: subtitle,
            autofocus:  true,
            activeColor:  AppColors.primary500,
            checkColor:  AppColors.primary100,
            hoverColor: AppColors.primary100,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            splashRadius: 10.r,
            shape: AppBorders.defaultBorderFields(),
          ),
          if (state.hasError)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                state.errorText!,
                style: AppTextStyles.getRegularStyle(
                  color: AppColors.red,
                ),
              ),
            ),
        ],
      );
    },
  );
}
