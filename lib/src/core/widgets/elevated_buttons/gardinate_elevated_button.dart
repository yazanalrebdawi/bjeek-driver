import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_decorations.dart';
import '../../theme/typography.dart';

class GradientElevatedButton extends StatelessWidget {
  const GradientElevatedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.suffix,
    this.prefix,
    this.width,
    this.height,
    this.buttonColor,
    this.overlayColor,
    this.textColor,
    this.textStyle,
    this.borderRadius = 16.0,
    this.elevation = 0,
    this.padding,
    this.fullWidth = false,
    this.shape,
    this.gradient
  });

  final String label;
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
  final EdgeInsetsGeometry ? padding;
  final bool fullWidth;
  final OutlinedBorder ?shape;
  final Gradient? gradient;


  @override
  Widget build(BuildContext context) {
    final btnWidth = fullWidth ? 1.sw : (width ?? 358.w);
    final btnHeight = height ?? 64.h;

    return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: Size(btnWidth, btnHeight),
          backgroundColor: buttonColor ?? Colors.transparent,
          overlayColor:    overlayColor?? Colors.transparent,
          elevation: elevation,
          shape: shape ?? RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: padding ?? EdgeInsets.zero,

        ),
        child: Container(
          height: btnHeight,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          decoration:  AppDecorations.defButtonDecoration,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              if (prefix != null) ...[
                prefix!,
                SizedBox(width: 8.w),
              ],
              Expanded(
                child: Text(
                  label,
                  style: textStyle ?? AppTextStyles.getMediumStyle(color: textColor ?? AppColors.white,),
                ),
              ),
              if(suffix!=null) ...[
                SizedBox(width: 10.w),
                suffix!
              ],
            ],
          ),
        )
    );
  }
}