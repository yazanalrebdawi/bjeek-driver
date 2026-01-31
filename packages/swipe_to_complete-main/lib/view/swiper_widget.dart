import 'dart:async';
import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swipe_to_complete/bloc/swiper_bloc.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';

class NewSwiper extends StatefulWidget {
  const NewSwiper({
    super.key,
    required this.callback,
    this.isStart = true,
  });

  final FutureOr<void> Function() callback;
  final bool isStart;
  @override
  State<NewSwiper> createState() => _NewSwiperState();
}

class _NewSwiperState extends State<NewSwiper> {
  @override
  Widget build(BuildContext context) {
    final isEnglish = context.locale.languageCode == 'en';

    return BlocProvider(
      create: (context) => SwiperBloc(),
      child: Builder(builder: (context) {
        return Stack(
          children: [
            Container(
              height: 64,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: widget.isStart
                        ? [
                            AppColors.primary500,
                            const Color(0xff45D36D),
                          ]
                        : [
                            const Color(0xffF64542),
                            const Color(0xffE42E67),
                          ]),
                borderRadius: const BorderRadius.all(Radius.circular(100)),
              ),
            ),
            Positioned.fill(
              child: Center(
                child: Text(
                  widget.isStart ? 'start_trip'.tr() : 'end_trip'.tr(),
                  style: AppTextStyles.getBoldStyle(
                    fontSize: 18,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              top: -4,
              left: isEnglish ? 230 : null,
              right: isEnglish ? null : 230,
              child: SizedBox(
                height: 75,
                width: 300,
                child: _AnimatingArrows(
                  type: SwiperType.horizontal,
                  isRTL: !isEnglish,
                ),
              ),
            ),
            BlocBuilder<SwiperBloc, SwiperState>(
              builder: (context, state) {
                return Positioned(
                  left: isEnglish ? 6 : null,
                  right: isEnglish ? null : 6,
                  top: 5,
                  child: GestureDetector(
                    onPanStart: (details) {
                      context.read<SwiperBloc>().add(
                            RecordStartPosition(val: details.globalPosition.dx),
                          );
                    },
                    onPanUpdate: (details) {
                      context.read<SwiperBloc>().add(
                            RecordUpdate(val: details.delta.dx),
                          );
                    },
                    onPanEnd: (details) {
                      context.read<SwiperBloc>().add(
                            SwipeEnd(
                              callback: widget.callback,
                            ),
                          );
                    },
                    child: Transform.translate(
                      offset: Offset(
                        isEnglish ? state.current : state.current,
                        0,
                      ),
                      child: Container(
                        height: 52,
                        width: 52,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.arrow_forward,
                            color: widget.isStart
                                ? AppColors.primary500
                                : const Color(0xffE42E67),
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      }),
    );
  }
}

///This enum is used to define which type of swiper widget
///you want the package to return.
///
///The [horizontal] and [vertical] here correspond to the direction of swiping axis
enum SwiperType {
  horizontal,
  vertical;
}

class _AnimatingArrows extends StatefulWidget {
  const _AnimatingArrows({
    required this.type,
    this.isRTL = true,
  });
  final SwiperType type;
  final bool isRTL;
  @override
  State<_AnimatingArrows> createState() => __AnimatingArrowsState();
}

class __AnimatingArrowsState extends State<_AnimatingArrows>
    with TickerProviderStateMixin {
  late AnimationController _controllerOne;
  late AnimationController _controllerTwo;

  late Animation<double> _xOne;
  late CurvedAnimation _xOneCurved;
  late Animation<double> _opacityOne;

  late Animation<double> _xTwo;
  late CurvedAnimation _xTwoCurved;
  late Animation<double> _opacityTwo;

  @override
  void initState() {
    super.initState();
    _controllerOne = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000));
    _controllerTwo = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000));

    _xOneCurved =
        CurvedAnimation(parent: _controllerOne, curve: Curves.easeInOutQuart);
    _xOne = Tween<double>(begin: 0, end: 30).animate(_xOneCurved);
    _opacityOne = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0, end: 1), weight: 3),
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: 0), weight: 1),
    ]).animate(_controllerOne);

    _xTwoCurved =
        CurvedAnimation(parent: _controllerTwo, curve: Curves.easeInOutQuart);
    _xTwo = Tween<double>(begin: 0, end: 30).animate(_xTwoCurved);
    _opacityTwo = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0, end: 1), weight: 3),
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: 0), weight: 1),
    ]).animate(_controllerTwo);

    initiateAnimation();
  }

  @override
  void dispose() {
    _controllerOne.dispose();
    _controllerTwo.dispose();
    super.dispose();
  }

  Future<void> initiateAnimation() async {
    _controllerOne.repeat();
    await Future.delayed(const Duration(milliseconds: 800));
    _controllerTwo.repeat();
  }

  @override
  Widget build(BuildContext context) {
    final arrowDirection = widget.isRTL ? 1.0 : -1.0;

    return Stack(
      children: [
        Positioned(
          top: 26,
          child: AnimatedBuilder(
            animation: _controllerOne,
            builder: (context, child) => Transform.translate(
              offset: Offset(
                  widget.type == SwiperType.horizontal
                      ? _xOne.value * arrowDirection
                      : 0,
                  widget.type == SwiperType.vertical ? _xOne.value : 0),
              child: Transform.rotate(
                angle: widget.type == SwiperType.horizontal
                    ? (widget.isRTL ? 0 : math.pi)
                    : math.pi / 2,
                child: Icon(
                  !widget.isRTL
                      ? Icons.arrow_back_ios
                      : Icons.arrow_forward_ios,
                  size: 18,
                  color: Colors.white.withOpacity(_opacityOne.value),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 26,
          child: AnimatedBuilder(
            animation: _controllerTwo,
            builder: (context, child) => Transform.translate(
              offset: Offset(
                  widget.type == SwiperType.horizontal
                      ? _xTwo.value * arrowDirection
                      : 0,
                  widget.type == SwiperType.vertical ? _xTwo.value : 0),
              child: Transform.rotate(
                angle: widget.type == SwiperType.horizontal
                    ? (widget.isRTL ? 0 : math.pi)
                    : math.pi / 2,
                child: Icon(
                  !widget.isRTL
                      ? Icons.arrow_back_ios
                      : Icons.arrow_forward_ios,
                  size: 18,
                  color: Colors.white.withOpacity(_opacityTwo.value),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
