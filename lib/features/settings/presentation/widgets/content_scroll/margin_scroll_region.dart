import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/material_ui.dart';

class SettingsMarginScrollRegion extends StatefulWidget {
  const SettingsMarginScrollRegion({required this.controller, super.key});

  final ScrollController? controller;

  @override
  State<SettingsMarginScrollRegion> createState() =>
      _SettingsMarginScrollRegionState();
}

class _SettingsMarginScrollRegionState
    extends State<SettingsMarginScrollRegion> {
  Drag? _drag;
  ScrollHoldController? _hold;

  ScrollPosition? get _position {
    final ScrollController? controller = widget.controller;
    if (controller == null || !controller.hasClients) {
      return null;
    }
    return controller.positions.last;
  }

  @override
  void didUpdateWidget(SettingsMarginScrollRegion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _cancelGesture();
    }
  }

  @override
  void dispose() {
    _cancelGesture();
    super.dispose();
  }

  void _cancelGesture() {
    _hold?.cancel();
    _drag?.cancel();
    _hold = null;
    _drag = null;
  }

  void _disposeHold() {
    _hold = null;
  }

  void _disposeDrag() {
    _drag = null;
  }

  void _handleDragDown(DragDownDetails details) {
    _hold = _position?.hold(_disposeHold);
  }

  void _handleDragStart(DragStartDetails details) {
    final ScrollPosition? position = _position;
    if (position == null) {
      return;
    }
    _drag = position.drag(details, _disposeDrag);
    _hold = null;
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    _drag?.update(details);
  }

  void _handleDragEnd(DragEndDetails details) {
    _drag?.end(details);
  }

  double _pointerScrollDelta(
    PointerScrollEvent event,
    ScrollPosition position,
  ) {
    final Set<LogicalKeyboardKey> modifiers = ScrollConfiguration.of(
      context,
    ).pointerAxisModifiers;
    final bool flipAxes =
        event.kind == PointerDeviceKind.mouse &&
        HardwareKeyboard.instance.logicalKeysPressed.any(modifiers.contains);
    final double delta = flipAxes ? event.scrollDelta.dx : event.scrollDelta.dy;
    return axisDirectionIsReversed(position.axisDirection) ? -delta : delta;
  }

  void _handlePointerSignal(PointerSignalEvent event) {
    final ScrollPosition? position = _position;
    if (position == null) {
      return;
    }
    if (event is PointerScrollInertiaCancelEvent) {
      position.pointerScroll(0);
      return;
    }
    if (event is! PointerScrollEvent ||
        !position.physics.shouldAcceptUserOffset(position)) {
      return;
    }
    final double delta = _pointerScrollDelta(event, position);
    final double target = (position.pixels + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if (delta == 0 || target == position.pixels) {
      return;
    }
    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (PointerSignalEvent event) => position.pointerScroll(delta),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ScrollBehavior behavior = ScrollConfiguration.of(context);
    final ScrollPhysics? physics = _position?.physics;
    return RawGestureDetector(
      behavior: HitTestBehavior.opaque,
      gestures: <Type, GestureRecognizerFactory>{
        VerticalDragGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<VerticalDragGestureRecognizer>(
              () => VerticalDragGestureRecognizer(
                supportedDevices: behavior.dragDevices,
              ),
              (VerticalDragGestureRecognizer instance) {
                instance
                  ..onDown = _handleDragDown
                  ..onStart = _handleDragStart
                  ..onUpdate = _handleDragUpdate
                  ..onEnd = _handleDragEnd
                  ..onCancel = _cancelGesture
                  ..minFlingDistance = physics?.minFlingDistance
                  ..minFlingVelocity = physics?.minFlingVelocity
                  ..maxFlingVelocity = physics?.maxFlingVelocity
                  ..velocityTrackerBuilder = behavior.velocityTrackerBuilder(
                    context,
                  )
                  ..multitouchDragStrategy = behavior.getMultitouchDragStrategy(
                    context,
                  )
                  ..gestureSettings = MediaQuery.maybeGestureSettingsOf(context)
                  ..supportedDevices = behavior.dragDevices;
              },
            ),
      },
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerSignal: _handlePointerSignal,
      ),
    );
  }
}
