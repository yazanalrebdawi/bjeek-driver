import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/app_fonts.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryCountdown extends StatefulWidget {
  final int start;
  final VoidCallback onFinished;

  const DeliveryCountdown({
    super.key,
    this.start = 10,
    required this.onFinished,
  });

  @override
  State<DeliveryCountdown> createState() => _DeliveryCountdownState();
}

class _DeliveryCountdownState extends State<DeliveryCountdown>
    with TickerProviderStateMixin {
  late AnimationController _countdownController;
  late AnimationController _pulseController;

  late Animation<double> _pulseScale;

  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.start;

    /// Countdown controller
    _countdownController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.start),
    );

    /// Heartbeat controller
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _pulseScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.08,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.08,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_pulseController);

    _countdownController.addListener(() {
      final newValue =
          widget.start - (_countdownController.value * widget.start).floor();

      if (newValue != _current && newValue >= 0) {
        setState(() => _current = newValue);
      }
    });

    _countdownController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _pulseController.stop();
        widget.onFinished();
      }
    });

    _countdownController.forward();
  }

  @override
  void dispose() {
    _countdownController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _pulseScale, // ❤️ whole widget pumps
      child: Container(
        width: 48.w,
        height: 48.w,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary100,
        ),
        child: Center(
          child: Container(
            width: 36.w,
            height: 36.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary500,
            ),
            child: Center(
              child: Text(
                '$_current',
                style: AppTextStyles.getBoldStyle(
                  fontSize: FontSize.s16,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
