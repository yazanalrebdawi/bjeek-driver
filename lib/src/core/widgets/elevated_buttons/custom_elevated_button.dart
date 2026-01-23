import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../theme/typography.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.label,
    this.child,
    required this.onPressed,
    this.suffix,
    this.prefix,
    this.width,
    this.height,
    this.buttonColor,
    this.overlayColor,
    this.textColor,
    this.textStyle,
    this.borderRadius = 12.0,
    this.elevation = 2.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
    this.fullWidth = false,
    this.shape,
  }) : assert(
         label != null || child != null,
         'Either label or child must be provided',
       );

  final String? label;
  final Widget? child;
  final Function()? onPressed;
  final Widget? suffix;
  final Widget? prefix;

  final double? width;
  final double? height;

  final Color? buttonColor;
  final Color? overlayColor;
  final Color? textColor;
  final TextStyle? textStyle;

  final double borderRadius;
  final double elevation;
  final EdgeInsetsGeometry padding;
  final bool fullWidth;
  final OutlinedBorder? shape;

  @override
  Widget build(BuildContext context) {
    final btnWidth = fullWidth ? 1.sw : (width ?? 200.w);
    final btnHeight = height ?? 50.h;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(btnWidth, btnHeight),
        backgroundColor: buttonColor ?? AppColors.primary500,
        overlayColor: overlayColor ?? AppColors.primary100,
        elevation: elevation,
        shape:
            shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
        padding: padding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          if (prefix != null) ...[prefix!, SizedBox(width: 8.w)],
          Expanded(
            child:
                child ??
                Text(
                  label ?? '',
                  textAlign: TextAlign.center,
                  style:
                      textStyle ??
                      AppTextStyles.getMediumStyle(
                        color: textColor ?? AppColors.white,
                      ),
                ),
          ),
          if (suffix != null) ...[SizedBox(width: 10.w), suffix!],
        ],
      ),
    );
  }
}
