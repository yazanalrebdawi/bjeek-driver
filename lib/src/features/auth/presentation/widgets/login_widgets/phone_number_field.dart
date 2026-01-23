import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/theme/app_borders.dart';
import '../../../../../core/theme/typography.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/widgets/custom_text_form_field.dart';

class PhoneNumberField extends StatefulWidget {
  final TextEditingController phoneController;
  final TextEditingController numCodeController;

  const PhoneNumberField({
    super.key,
    required this.phoneController,
    required this.numCodeController,
  });

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  bool _isValid = true;

  String? _validatePhone(String? value) {
    final error = ValidatorManager.phone(value);
    setState(() {
      _isValid = error == null;
    });
    return error;
  }

  @override
  Widget build(BuildContext context) {
    // If true → default border, if false → error border
    // Ensure both borders have the same width to prevent height difference
    final defaultBorder = AppBorders.defaultBorder();
    final errorBorder = AppBorders.errorBorder();

    final border = _isValid ? defaultBorder : errorBorder;
    final errorBorderForField = _isValid ? null : errorBorder;

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: CustomTextFormField(
            controller: widget.phoneController,
            labelText: "phone_number".tr(),
            validator: _validatePhone,
            keyboardType: TextInputType.phone,
            inputBorder: border,
            errorBorder: errorBorderForField,
            onChanged: (value) {
              // Update validation state on change
              final error = ValidatorManager.phone(value);
              if (mounted) {
                setState(() {
                  _isValid = error == null;
                });
              }
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          flex: 1,
          child: Transform.translate(
            offset: Offset(0, _isValid ? 0 : -10.h),
            child: CustomTextFormField(
              inputBorder: border,
              errorBorder: _isValid ? null : errorBorderForField,
              contentPadding: EdgeInsetsGeometry.symmetric(
                vertical: 14.h,
                horizontal: 5.w,
              ),
              suffixIcon: Padding(
                padding: const EdgeInsetsDirectional.only(end: 12),
                child: SvgPicture.asset(AppAssets.saudiFlag),
              ),
              controller: widget.numCodeController,
              style: AppTextStyles.getMediumStyle(fontSize: 16.sp),
              readOnly: true,
            ),
          ),
        ),
      ],
    );
  }
}
