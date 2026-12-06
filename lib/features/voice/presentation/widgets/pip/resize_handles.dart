import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/pip_resize_edge.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_snap.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const double _kEdgeThickness = 6;
const double _kCornerSize = 14;
const double _kGripSize = 16;

typedef VoicePipResizeUpdate =
    void Function(VoicePipResizeEdge edge, Offset totalDelta);

class VoicePipResizeHandles extends StatelessWidget {
  const VoicePipResizeHandles({
    required this.gripCorner,
    required this.label,
    required this.visible,
    required this.onResizeStart,
    required this.onResizeUpdate,
    required this.onResizeEnd,
    required this.onGripStep,
    required this.onGripReset,
    required this.width,
    required this.minWidth,
    required this.maxWidth,
    super.key,
  });

  final VoicePipCorner gripCorner;
  final String label;
  final bool visible;
  final VoidCallback onResizeStart;
  final VoicePipResizeUpdate onResizeUpdate;
  final VoidCallback onResizeEnd;
  final ValueChanged<double> onGripStep;
  final VoidCallback onGripReset;
  final double width;
  final double minWidth;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        for (final VoicePipResizeEdge edge in VoicePipResizeEdge.values)
          _positioned(edge, _ResizeZone(edge: edge, handles: this)),
        _gripPositioned(_ResizeGrip(corner: gripCorner, handles: this)),
      ],
    );
  }

  Widget _positioned(VoicePipResizeEdge edge, Widget child) {
    return switch (edge) {
      VoicePipResizeEdge.top => Positioned(
        left: _kCornerSize,
        right: _kCornerSize,
        top: 0,
        height: _kEdgeThickness,
        child: child,
      ),
      VoicePipResizeEdge.bottom => Positioned(
        left: _kCornerSize,
        right: _kCornerSize,
        bottom: 0,
        height: _kEdgeThickness,
        child: child,
      ),
      VoicePipResizeEdge.left => Positioned(
        top: _kCornerSize,
        bottom: _kCornerSize,
        left: 0,
        width: _kEdgeThickness,
        child: child,
      ),
      VoicePipResizeEdge.right => Positioned(
        top: _kCornerSize,
        bottom: _kCornerSize,
        right: 0,
        width: _kEdgeThickness,
        child: child,
      ),
      VoicePipResizeEdge.topLeft => Positioned(
        left: 0,
        top: 0,
        width: _kCornerSize,
        height: _kCornerSize,
        child: child,
      ),
      VoicePipResizeEdge.topRight => Positioned(
        right: 0,
        top: 0,
        width: _kCornerSize,
        height: _kCornerSize,
        child: child,
      ),
      VoicePipResizeEdge.bottomLeft => Positioned(
        left: 0,
        bottom: 0,
        width: _kCornerSize,
        height: _kCornerSize,
        child: child,
      ),
      VoicePipResizeEdge.bottomRight => Positioned(
        right: 0,
        bottom: 0,
        width: _kCornerSize,
        height: _kCornerSize,
        child: child,
      ),
    };
  }

  Widget _gripPositioned(Widget child) {
    const double inset = 2;
    return switch (gripCorner) {
      VoicePipCorner.topLeft => Positioned(
        left: inset,
        top: inset,
        child: child,
      ),
      VoicePipCorner.topRight => Positioned(
        right: inset,
        top: inset,
        child: child,
      ),
      VoicePipCorner.bottomLeft => Positioned(
        left: inset,
        bottom: inset,
        child: child,
      ),
      VoicePipCorner.bottomRight => Positioned(
        right: inset,
        bottom: inset,
        child: child,
      ),
    };
  }
}

MouseCursor _cursorFor(VoicePipResizeEdge edge) => switch (edge) {
  VoicePipResizeEdge.top ||
  VoicePipResizeEdge.bottom => SystemMouseCursors.resizeUpDown,
  VoicePipResizeEdge.left ||
  VoicePipResizeEdge.right => SystemMouseCursors.resizeLeftRight,
  VoicePipResizeEdge.topLeft ||
  VoicePipResizeEdge.bottomRight => SystemMouseCursors.resizeUpLeftDownRight,
  VoicePipResizeEdge.topRight ||
  VoicePipResizeEdge.bottomLeft => SystemMouseCursors.resizeUpRightDownLeft,
};

class _ResizeZone extends StatefulWidget {
  const _ResizeZone({required this.edge, required this.handles});

  final VoicePipResizeEdge edge;
  final VoicePipResizeHandles handles;

  @override
  State<_ResizeZone> createState() => _ResizeZoneState();
}

class _ResizeZoneState extends State<_ResizeZone> {
  Offset _start = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: _cursorFor(widget.edge),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onPanStart: (DragStartDetails d) {
          _start = d.globalPosition;
          widget.handles.onResizeStart();
        },
        onPanUpdate: (DragUpdateDetails d) => widget.handles.onResizeUpdate(
          widget.edge,
          d.globalPosition - _start,
        ),
        onPanEnd: (DragEndDetails _) => widget.handles.onResizeEnd(),
        onPanCancel: widget.handles.onResizeEnd,
        onDoubleTap: widget.handles.onGripReset,
      ),
    );
  }
}

class _ResizeGrip extends StatefulWidget {
  const _ResizeGrip({required this.corner, required this.handles});

  final VoicePipCorner corner;
  final VoicePipResizeHandles handles;

  @override
  State<_ResizeGrip> createState() => _ResizeGripState();
}

class _ResizeGripState extends State<_ResizeGrip> {
  bool _focused = false;
  Offset _start = Offset.zero;

  VoicePipResizeEdge get _edge => switch (widget.corner) {
    VoicePipCorner.topLeft => VoicePipResizeEdge.topLeft,
    VoicePipCorner.topRight => VoicePipResizeEdge.topRight,
    VoicePipCorner.bottomLeft => VoicePipResizeEdge.bottomLeft,
    VoicePipCorner.bottomRight => VoicePipResizeEdge.bottomRight,
  };

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final VoicePipCorner corner = widget.corner;
    final double step = HardwareKeyboard.instance.isShiftPressed
        ? kVoicePipDesktopKeyboardLargeStep
        : kVoicePipDesktopKeyboardStep;
    final bool growsRight =
        corner == VoicePipCorner.topRight ||
        corner == VoicePipCorner.bottomRight;
    final bool growsDown =
        corner == VoicePipCorner.bottomLeft ||
        corner == VoicePipCorner.bottomRight;
    final LogicalKeyboardKey key = event.logicalKey;
    final double? delta;
    if (key == LogicalKeyboardKey.arrowRight) {
      delta = growsRight ? step : -step;
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      delta = growsRight ? -step : step;
    } else if (key == LogicalKeyboardKey.arrowDown) {
      delta = growsDown ? step : -step;
    } else if (key == LogicalKeyboardKey.arrowUp) {
      delta = growsDown ? -step : step;
    } else {
      delta = null;
    }
    if (delta == null) {
      return KeyEventResult.ignored;
    }
    widget.handles.onGripStep(delta);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final VoicePipResizeHandles handles = widget.handles;
    final int quarterTurns = switch (widget.corner) {
      VoicePipCorner.bottomRight => 0,
      VoicePipCorner.bottomLeft => 1,
      VoicePipCorner.topLeft => 2,
      VoicePipCorner.topRight => 3,
    };
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double upper = math.max(handles.minWidth, handles.maxWidth);
    final double increased = (handles.width + kVoicePipDesktopKeyboardStep)
        .clamp(handles.minWidth, upper);
    final double decreased = (handles.width - kVoicePipDesktopKeyboardStep)
        .clamp(handles.minWidth, upper);
    return FluxerTooltip(
      message: handles.label,
      excludeFromSemantics: true,
      child: Semantics(
        slider: true,
        label: handles.label,
        value: l10n.voiceA11yPipWidth(handles.width.round()),
        increasedValue: l10n.voiceA11yPipWidth(increased.round()),
        decreasedValue: l10n.voiceA11yPipWidth(decreased.round()),
        onIncrease: handles.width < handles.maxWidth
            ? () => handles.onGripStep(kVoicePipDesktopKeyboardStep)
            : null,
        onDecrease: handles.width > handles.minWidth
            ? () => handles.onGripStep(-kVoicePipDesktopKeyboardStep)
            : null,
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: _onKey,
          child: FluxerActivatable(
            onActivate: handles.onGripReset,
            onFocusChange: (bool focused) => setState(() => _focused = focused),
            child: AnimatedOpacity(
              opacity: handles.visible || _focused ? 1 : 0,
              duration: const Duration(milliseconds: 150),
              alwaysIncludeSemantics: true,
              child: MouseRegion(
                cursor: _cursorFor(_edge),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  excludeFromSemantics: true,
                  onPanStart: (DragStartDetails d) {
                    _start = d.globalPosition;
                    handles.onResizeStart();
                  },
                  onPanUpdate: (DragUpdateDetails d) =>
                      handles.onResizeUpdate(_edge, d.globalPosition - _start),
                  onPanEnd: (DragEndDetails _) => handles.onResizeEnd(),
                  onPanCancel: handles.onResizeEnd,
                  onDoubleTap: handles.onGripReset,
                  child: SizedBox.square(
                    dimension: _kGripSize,
                    child: RotatedBox(
                      quarterTurns: quarterTurns,
                      child: const PhosphorIcon(
                        PhosphorIconsBold.arrowsOutSimple,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
