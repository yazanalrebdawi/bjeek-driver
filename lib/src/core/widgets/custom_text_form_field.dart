// ignore_for_file: must_be_immutable

import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../theme/app_paddings.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    this.textInputAction = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.prefixIconData,
    this.hintText,
    this.labelText,
    this.helperText,
    this.obscureText = false,
    this.validator,
    this.onChanged,
    this.onSubmit,
    this.onTap,
    this.autofocus = false,
    this.readOnly = false,
    this.maxLine = 1,
    this.minLine = 1,
    this.fillColor = AppColors.white,
    this.textFieldHintColor = AppColors.gray600,
    this.textFieldLabelColor = AppColors.medGray,
    this.isPasswordField = false,
    this.filled = true,
    this.inputBorder,
    this.focusBorder,
    this.suffixIconData,
    this.labelStyle,
    this.hintStyle,
    this.style,
    this.iconColor,
    this.errorBorder,
    this.suffixIcon,
    this.cursorColor,
    this.contentPadding,
    this.inputFormater,
    this.enabled,
  });

  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? style;
  final IconData? prefixIconData;
  final IconData? suffixIconData;
  final Widget? suffixIcon;

  final String? hintText;
  final String? labelText;
  final String? helperText;

  final bool autofocus;
  final bool readOnly;
  final bool filled;
  final bool obscureText;
  final bool isPasswordField;

  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final Function(String)? onSubmit;
  final VoidCallback? onTap;

  final int? maxLine;
  final int? minLine;

  final Color? fillColor;
  final Color? textFieldHintColor;
  final Color? textFieldLabelColor;
  final Color? iconColor;
  final Color? cursorColor;
  final InputBorder? inputBorder;
  final InputBorder? focusBorder;
  final OutlineInputBorder? errorBorder;
  final EdgeInsetsGeometry? contentPadding;
  final List<TextInputFormatter>? inputFormater;
  final bool? enabled;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: widget.enabled,
      maxLines: widget.maxLine,
      minLines: widget.minLine,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onTap: widget.onTap,
      inputFormatters: widget.inputFormater,
      onFieldSubmitted: widget.onSubmit,
      textInputAction: widget.textInputAction,
      keyboardType: widget.keyboardType,
      obscureText: widget.isPasswordField ? _obscureText : false,
      controller: widget.controller,
      cursorColor: widget.cursorColor ?? AppColors.gray500,
      style:
          widget.style ??
          ((widget.readOnly == false)
              ? AppTextStyles.getRegularStyle()
              : AppTextStyles.getRegularStyle(color: AppColors.gray400)),
      textAlign: TextAlign.right,

      decoration: InputDecoration(
        isDense: true,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: widget.contentPadding ?? AppPaddings.defContent,
        errorMaxLines: 3,
        labelText: widget.labelText,
        helperMaxLines: 2,
        helperText: widget.helperText,
        border: widget.inputBorder,
        enabledBorder: widget.inputBorder,
        focusedBorder: widget.focusBorder ?? OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary500, width: 1.5),
          borderRadius: BorderRadius.circular(12.r),
        ),
        errorBorder: widget.errorBorder,
        filled: widget.filled,
        fillColor: widget.fillColor,
        hintStyle:
            widget.hintStyle ??
            AppTextStyles.getRegularStyle(color: widget.textFieldHintColor),
        labelStyle:
            widget.labelStyle ??
            AppTextStyles.getRegularStyle(color: widget.textFieldLabelColor),
        prefixIcon: widget.prefixIconData == null
            ? null
            : Icon(
                widget.prefixIconData,
                color:
                    widget.iconColor ??
                    (widget.readOnly
                        ? AppColors.gray500
                        : AppColors.primary500),
              ),
        suffixIcon: widget.isPasswordField
            ? IconButton(
                onPressed: _toggleObscureText,
                icon: Icon(
                  _obscureText
                      ? CupertinoIcons.eye_slash
                      : Icons.remove_red_eye,
                  color: !_obscureText ? AppColors.black : AppColors.primary500,
                ),
              )
            : (widget.suffixIconData != null
                  ? Icon(widget.suffixIconData)
                  : widget.suffixIcon),
        hintText: widget.hintText,
      ),
    );
  }
}
