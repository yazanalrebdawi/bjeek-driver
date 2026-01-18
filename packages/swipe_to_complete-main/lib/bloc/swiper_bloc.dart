import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'swiper_event.dart';
part 'swiper_state.dart';

class SwiperBloc extends Bloc<SwiperEvent, SwiperState> {
  SwiperBloc() : super(SwiperState(current: 0, start: 0)) {
    on<RecordStartPosition>((event, emit) {
      return emit(SwiperState(current: state.current, start: event.val));
    });
    on<RecordUpdate>((event, emit) {
      final newCurrent = state.current + event.val;

      // For RTL (right-to-left): allow negative values (swiping left)
      // For LTR (left-to-right): allow positive values (swiping right)
      // Check bounds: -170 to 170 pixels movement
      if (newCurrent < -170 || newCurrent > 170) {
        return;
      }

      return emit(
        SwiperState(current: newCurrent, start: state.start),
      );
    });
    on<SwipeEnd>((event, emit) {
      // For RTL: complete when swiped left enough (negative value)
      // For LTR: complete when swiped right enough (positive value)
      // Using absolute value to support both directions
      if (state.current.abs() >= 165) {
        event.callback();
      }

      return emit(SwiperState(current: 0, start: 0));
    });
  }
}
