import 'package:flutter/gestures.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class StripItemSlot extends StatefulWidget {
  const StripItemSlot({
    required this.id,
    required this.entrance,
    required this.onDrag,
    required this.onDragEnd,
    required this.onDragCancel,
    required this.onHold,
    required this.child,
    super.key,
  });

  static const double _kHoldDragThreshold = 4;
  static const Duration _kHoldDelay = Duration(milliseconds: 400);

  final String id;
  final Duration entrance;
  final void Function(String id, double delta, Offset global) onDrag;
  final VoidCallback onDragEnd;
  final VoidCallback onDragCancel;
  final void Function(String id) onHold;
  final Widget child;

  static String? focusedId() => FocusManager.instance.primaryFocus?.context
      ?.findAncestorWidgetOfExactType<StripItemSlot>()
      ?.id;

  @override
  State<StripItemSlot> createState() => _StripItemSlotState();
}

class _StripItemSlotState extends State<StripItemSlot> {
  late final double _from = widget.entrance > Duration.zero ? 0 : 1;
  double _delta = 0;
  bool _heldAndMoved = false;

  void _onHoldMove(LongPressMoveUpdateDetails details) {
    final double delta = details.localOffsetFromOrigin.dx;
    _heldAndMoved =
        _heldAndMoved ||
        details.localOffsetFromOrigin.distance >
            StripItemSlot._kHoldDragThreshold;
    if (_heldAndMoved) {
      widget.onDrag(widget.id, delta, details.globalPosition);
    }
  }

  void _onHoldEnd(LongPressEndDetails _) {
    if (_heldAndMoved) {
      widget.onDragEnd();
    } else {
      widget.onHold(widget.id);
    }
  }

  @override
  Widget build(BuildContext context) => RawGestureDetector(
    excludeFromSemantics: true,
    gestures: <Type, GestureRecognizerFactory>{
      PanGestureRecognizer:
          GestureRecognizerFactoryWithHandlers<PanGestureRecognizer>(
            () => PanGestureRecognizer(
              supportedDevices: const <PointerDeviceKind>{
                PointerDeviceKind.mouse,
                PointerDeviceKind.stylus,
                PointerDeviceKind.invertedStylus,
              },
            ),
            (PanGestureRecognizer recognizer) => recognizer
              ..dragStartBehavior = DragStartBehavior.down
              ..onStart = ((_) => _delta = 0)
              ..onUpdate = (DragUpdateDetails details) {
                _delta += details.delta.dx;
                widget.onDrag(widget.id, _delta, details.globalPosition);
              }
              ..onEnd = ((_) => widget.onDragEnd())
              ..onCancel = widget.onDragCancel,
          ),
      LongPressGestureRecognizer:
          GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
            () => LongPressGestureRecognizer(
              duration: StripItemSlot._kHoldDelay,
              supportedDevices: const <PointerDeviceKind>{
                PointerDeviceKind.touch,
              },
            ),
            (LongPressGestureRecognizer recognizer) => recognizer
              ..onLongPressStart = (_) {
                _heldAndMoved = false;
                FluxerHaptics.medium();
              }
              ..onLongPressMoveUpdate = _onHoldMove
              ..onLongPressEnd = _onHoldEnd
              ..onLongPressCancel = widget.onDragCancel,
          ),
    },
    child: TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: _from, end: 1),
      duration: widget.entrance,
      curve: Curves.ease,
      builder: (BuildContext context, double opacity, Widget? child) =>
          Opacity(opacity: opacity, child: child),
      child: widget.child,
    ),
  );
}
