import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class MessagePressHighlightController extends ValueNotifier<bool> {
  MessagePressHighlightController() : super(false);

  PointerDownEvent? _press;
  double _slop = kTouchSlop;
  Timer? _delay;

  bool start(BuildContext context, PointerDownEvent event) {
    if (_press != null || event.buttons != kPrimaryButton) {
      return false;
    }
    _press = event;
    _slop = MediaQuery.gestureSettingsOf(context).touchSlop ?? kTouchSlop;
    _delay = Timer(kPressTimeout, () => value = true);
    return true;
  }

  bool cancelIfNeeded(PointerEvent event) {
    final PointerDownEvent? down = _press;
    if (down == null || event.pointer != down.pointer) {
      return false;
    }
    if (event is PointerMoveEvent &&
        (event.position - down.position).distance <= _slop) {
      return false;
    }
    _stopTracking();
    value = false;
    return true;
  }

  void showForActions() {
    _stopTracking();
    value = true;
  }

  void _stopTracking() {
    _delay?.cancel();
    _press = null;
  }

  @override
  void dispose() {
    _stopTracking();
    super.dispose();
  }
}

class MessageLongPressHighlight extends StatelessWidget {
  const MessageLongPressHighlight({required this.active, super.key});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: active ? 1 : 0,
        duration: context.motion.fast,
        curve: context.motion.curve,
        child: ColoredBox(color: context.colors.backgroundModifierHover),
      ),
    );
  }
}
