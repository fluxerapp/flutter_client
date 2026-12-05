import 'package:flutter/gestures.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/material_ui.dart';

TapUpDetails fluxerTapUpFromDown(TapDownDetails details) => TapUpDetails(
  kind: details.kind ?? PointerDeviceKind.mouse,
  localPosition: details.localPosition,
  globalPosition: details.globalPosition,
);

class FluxerGestureDetector extends StatelessWidget {
  const FluxerGestureDetector({
    super.key,
    this.child,
    this.onTapDown,
    this.onTapUp,
    this.onTap,
    this.onTapCancel,
    this.onSecondaryTap,
    this.onSecondaryTapDown,
    this.onSecondaryTapUp,
    this.onDoubleTapDown,
    this.onDoubleTap,
    this.onLongPress,
    this.onLongPressStart,
    this.onVerticalDragStart,
    this.onVerticalDragUpdate,
    this.onVerticalDragEnd,
    this.onVerticalDragCancel,
    this.onHorizontalDragStart,
    this.onHorizontalDragUpdate,
    this.onHorizontalDragEnd,
    this.onHorizontalDragCancel,
    this.onPanStart,
    this.onPanUpdate,
    this.onPanEnd,
    this.onPanCancel,
    this.behavior,
    this.excludeFromSemantics = false,
    this.dragStartBehavior = DragStartBehavior.start,
    this.cursor,
  });

  final Widget? child;
  final GestureTapDownCallback? onTapDown;
  final GestureTapUpCallback? onTapUp;
  final GestureTapCallback? onTap;
  final GestureTapCancelCallback? onTapCancel;
  final GestureTapCallback? onSecondaryTap;
  final GestureTapDownCallback? onSecondaryTapDown;
  final GestureTapUpCallback? onSecondaryTapUp;
  final GestureTapDownCallback? onDoubleTapDown;
  final GestureTapCallback? onDoubleTap;
  final GestureLongPressCallback? onLongPress;
  final GestureLongPressStartCallback? onLongPressStart;
  final GestureDragStartCallback? onVerticalDragStart;
  final GestureDragUpdateCallback? onVerticalDragUpdate;
  final GestureDragEndCallback? onVerticalDragEnd;
  final GestureDragCancelCallback? onVerticalDragCancel;
  final GestureDragStartCallback? onHorizontalDragStart;
  final GestureDragUpdateCallback? onHorizontalDragUpdate;
  final GestureDragEndCallback? onHorizontalDragEnd;
  final GestureDragCancelCallback? onHorizontalDragCancel;
  final GestureDragStartCallback? onPanStart;
  final GestureDragUpdateCallback? onPanUpdate;
  final GestureDragEndCallback? onPanEnd;
  final GestureDragCancelCallback? onPanCancel;
  final HitTestBehavior? behavior;
  final bool excludeFromSemantics;
  final DragStartBehavior dragStartBehavior;

  final MouseCursor? cursor;

  bool get _isClickable =>
      onTap != null ||
      onTapDown != null ||
      onTapUp != null ||
      onDoubleTap != null ||
      onDoubleTapDown != null ||
      onLongPress != null ||
      onLongPressStart != null ||
      onSecondaryTap != null ||
      onSecondaryTapDown != null ||
      onSecondaryTapUp != null;

  bool get _secondaryOnPointerDown =>
      onSecondaryTapUp != null &&
      onSecondaryTapDown == null &&
      onSecondaryTap == null &&
      fluxerContextMenuOnPointerDown;

  void _handleSecondaryTapDownAsUp(TapDownDetails details) {
    onSecondaryTapUp?.call(fluxerTapUpFromDown(details));
  }

  @override
  Widget build(BuildContext context) {
    final bool secondaryOnDown = _secondaryOnPointerDown;
    final detector = GestureDetector(
      onTapDown: onTapDown,
      onTapUp: onTapUp,
      onTap: onTap,
      onTapCancel: onTapCancel,
      onSecondaryTap: onSecondaryTap,
      onSecondaryTapDown: secondaryOnDown
          ? _handleSecondaryTapDownAsUp
          : onSecondaryTapDown,
      onSecondaryTapUp: secondaryOnDown ? null : onSecondaryTapUp,
      onDoubleTapDown: onDoubleTapDown,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      onLongPressStart: onLongPressStart,
      onVerticalDragStart: onVerticalDragStart,
      onVerticalDragUpdate: onVerticalDragUpdate,
      onVerticalDragEnd: onVerticalDragEnd,
      onVerticalDragCancel: onVerticalDragCancel,
      onHorizontalDragStart: onHorizontalDragStart,
      onHorizontalDragUpdate: onHorizontalDragUpdate,
      onHorizontalDragEnd: onHorizontalDragEnd,
      onHorizontalDragCancel: onHorizontalDragCancel,
      onPanStart: onPanStart,
      onPanUpdate: onPanUpdate,
      onPanEnd: onPanEnd,
      onPanCancel: onPanCancel,
      behavior: behavior,
      excludeFromSemantics: excludeFromSemantics || !_isClickable,
      dragStartBehavior: dragStartBehavior,
      child: child,
    );

    if (!_isClickable) {
      return detector;
    }

    return MouseRegion(
      cursor: cursor ?? SystemMouseCursors.click,
      child: detector,
    );
  }
}
