import 'dart:math' as math;

import 'package:fluxer_app/material_ui.dart';

class InAppNotificationDeckMotion {
  InAppNotificationDeckMotion({
    required this.drag,
    required this.shift,
    required this.fade,
  }) : listenable = Listenable.merge(<Listenable>[drag, shift, fade]);

  final AnimationController drag;
  final AnimationController shift;
  final AnimationController fade;
  final Listenable listenable;

  Curve shiftCurve = Curves.easeOutCubic;
  double width = 1;
  double _shiftFrom = 0;

  double get lift {
    final double dragLift = width <= 0
        ? 0
        : (drag.value.abs() / width).clamp(0, 1);
    return math.max(dragLift, fade.value);
  }

  double get frontOpacity => 1 - fade.value;

  double get _remaining =>
      _shiftFrom * (1 - shiftCurve.transform(shift.value.clamp(0, 1)));

  double depth(int index) {
    final double base = index + _remaining;
    return index == 0 ? base : (base - lift).clamp(0, double.infinity);
  }

  void startShift({required Duration duration}) {
    _shiftFrom = 1 - lift;
    drag.value = 0;
    fade.value = 0;
    if (_shiftFrom <= 0 || duration == Duration.zero) {
      _shiftFrom = 0;
      shift.value = 1;
      return;
    }
    shift
      ..duration = duration
      ..forward(from: 0);
  }

  void reset() {
    drag.value = 0;
    fade.value = 0;
    shift.value = 1;
    _shiftFrom = 0;
  }
}
