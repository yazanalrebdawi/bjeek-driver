import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class AppLoading extends StatelessWidget {
  const AppLoading({
    super.key,
    required this.isLoading,
    required this.child,
    this.withRadisu = false,
  });

  final bool isLoading;
  final bool withRadisu;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading) ...[
          if (!withRadisu) ...[
            Positioned.fill(
              child: AbsorbPointer(
                absorbing: true,
                child: Container(color: Colors.black.withAlpha(102)),
              ),
            ),
          ],
          const Positioned.fill(
            child: Center(
              child: SpinKitFadingCircle(color: AppColors.primary900, size: 80),
            ),
          ),
        ],
      ],
    );
  }
}
