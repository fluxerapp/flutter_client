import 'package:flutter/gestures.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/input_modality.dart';

class MessageDoubleTapGestureRecognizer extends DoubleTapGestureRecognizer {
  MessageDoubleTapGestureRecognizer({
    required this.ignoresPointer,
    super.debugOwner,
  }) : super(supportedDevices: kTouchPointerDeviceKinds);

  final bool Function(int pointer) ignoresPointer;

  @override
  bool isPointerAllowed(PointerDownEvent event) =>
      !ignoresPointer(event.pointer) &&
      !_hitsTappableTextSpan(event) &&
      super.isPointerAllowed(event);

  static bool _hitsTappableTextSpan(PointerDownEvent event) {
    final HitTestResult result = HitTestResult();
    GestureBinding.instance.hitTestInView(result, event.position, event.viewId);
    return result.path.any(
      (HitTestEntry entry) =>
          entry.target is TextSpan &&
          (entry.target as TextSpan).recognizer != null,
    );
  }
}
