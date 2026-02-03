import 'dart:async';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class OtpCountdownTimer extends StatefulWidget {
  const OtpCountdownTimer({
    super.key,
    this.seconds = 60,
    required this.onResend,
  });

  final int seconds;
  final VoidCallback onResend;

  @override
  State<OtpCountdownTimer> createState() => _OtpCountdownTimerState();
}

class _OtpCountdownTimerState extends State<OtpCountdownTimer> {
  late int _remainingSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _remainingSeconds = widget.seconds;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        timer.cancel();
        setState(() {});
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canResend = _remainingSeconds == 0;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Flexible(
          child: Text(
            'otp_not_receive'.tr(),
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.getRegularStyle(),
          ),
        ),
        TextButton(
          onPressed: canResend
              ? () {
                  widget.onResend();
                  _startTimer();
                }
              : null,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            canResend
                ? 'otp_resend'.tr()
                : 'otp_wait'.tr(
                    namedArgs: {'time': _formatTime(_remainingSeconds)},
                  ),
            style: AppTextStyles.getRegularStyle(color: AppColors.primary500),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
