import 'package:flutter/scheduler.dart';
import 'package:fluxer_app/features/shell/foldable/device_fold_posture.dart';
import 'package:fluxer_app/material_ui.dart';

class LocalFold extends StatefulWidget {
  const LocalFold({required this.child, super.key});

  final Widget child;

  static DeviceFoldPosture postureOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_LocalFoldScope>()?.posture ??
      deviceFoldPostureOf(context);

  @override
  State<LocalFold> createState() => _LocalFoldState();
}

class _LocalFoldState extends State<LocalFold> {
  static const int _kStableFrames = 3;

  Rect? _bounds;
  int _framesLeft = 0;
  bool _isMeasuring = false;

  void _measure() {
    _framesLeft = _kStableFrames;
    if (_isMeasuring) {
      return;
    }
    _isMeasuring = true;
    _scheduleMeasure();
  }

  void _scheduleMeasure() {
    SchedulerBinding.instance
      ..addPostFrameCallback(_onFrame)
      ..scheduleFrame();
  }

  void _onFrame(Duration _) {
    final RenderObject? box = mounted ? context.findRenderObject() : null;
    if (box is! RenderBox || !box.hasSize) {
      _isMeasuring = false;
      return;
    }
    final Rect bounds = box.localToGlobal(Offset.zero) & box.size;
    if (bounds == _bounds) {
      _framesLeft--;
    } else {
      _framesLeft = _kStableFrames;
      setState(() => _bounds = bounds);
    }
    if (_framesLeft > 0) {
      _scheduleMeasure();
    } else {
      _isMeasuring = false;
    }
  }

  DeviceFoldPosture _localize(DeviceFoldPosture posture) {
    final Rect? hinge = posture.hingeBounds;
    final Rect? bounds = _bounds;
    if (hinge == null || hinge.isEmpty || bounds == null) {
      return posture;
    }
    if (!hinge.overlaps(bounds)) {
      return const DeviceFoldPosture.flat();
    }
    return DeviceFoldPosture(
      kind: posture.kind,
      hingeBounds: hinge.shift(-bounds.topLeft),
      splitSidebarAtHinge: posture.splitSidebarAtHinge,
    );
  }

  @override
  Widget build(BuildContext context) {
    final DeviceFoldPosture posture = deviceFoldPostureOf(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints _) {
        if (posture.avoidsFloatingSurfaces) {
          _measure();
        }
        return _LocalFoldScope(
          posture: _localize(posture),
          child: widget.child,
        );
      },
    );
  }
}

class _LocalFoldScope extends InheritedWidget {
  const _LocalFoldScope({required this.posture, required super.child});

  final DeviceFoldPosture posture;

  @override
  bool updateShouldNotify(_LocalFoldScope oldWidget) =>
      oldWidget.posture.kind != posture.kind ||
      oldWidget.posture.hingeBounds != posture.hingeBounds;
}
