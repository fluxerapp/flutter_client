import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerPaneResizeHandle extends StatefulWidget {
  const FluxerPaneResizeHandle({
    required this.width,
    required this.onResize,
    required this.label,
    required this.percentOf,
    this.onResizeEnd,
    super.key,
  });

  static const double kHitWidth = 8;
  static const double _kKeyboardStep = 16;

  final double width;
  final ValueChanged<double> onResize;
  final VoidCallback? onResizeEnd;
  final String label;
  final int Function(double width) percentOf;

  @override
  State<FluxerPaneResizeHandle> createState() => _FluxerPaneResizeHandleState();
}

class _FluxerPaneResizeHandleState extends State<FluxerPaneResizeHandle> {
  static const double _kFocusLineWidth = 2;

  final FocusNode _focusNode = FocusNode(debugLabel: 'FluxerPaneResizeHandle');
  double? _startWidth;
  double _delta = 0;
  bool _focused = false;

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  double get _growSign =>
      Directionality.of(context) == TextDirection.rtl ? 1 : -1;

  void _nudge(double amount) {
    widget
      ..onResize(widget.width + amount)
      ..onResizeEnd?.call();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final LogicalKeyboardKey grow = rtl
        ? LogicalKeyboardKey.arrowRight
        : LogicalKeyboardKey.arrowLeft;
    final LogicalKeyboardKey shrink = rtl
        ? LogicalKeyboardKey.arrowLeft
        : LogicalKeyboardKey.arrowRight;
    if (event.logicalKey == grow) {
      _nudge(FluxerPaneResizeHandle._kKeyboardStep);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == shrink) {
      _nudge(-FluxerPaneResizeHandle._kKeyboardStep);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    const double step = FluxerPaneResizeHandle._kKeyboardStep;
    return Semantics(
      slider: true,
      label: widget.label,
      value: '${widget.percentOf(widget.width)}%',
      increasedValue: '${widget.percentOf(widget.width + step)}%',
      decreasedValue: '${widget.percentOf(widget.width - step)}%',
      onIncrease: () => _nudge(FluxerPaneResizeHandle._kKeyboardStep),
      onDecrease: () => _nudge(-FluxerPaneResizeHandle._kKeyboardStep),
      child: Focus(
        focusNode: _focusNode,
        onKeyEvent: _onKey,
        onFocusChange: (bool focused) => setState(() => _focused = focused),
        child: MouseRegion(
          cursor: SystemMouseCursors.resizeColumn,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            excludeFromSemantics: true,
            onHorizontalDragStart: (_) {
              _startWidth = widget.width;
              _delta = 0;
            },
            onHorizontalDragUpdate: (DragUpdateDetails details) {
              final double? start = _startWidth;
              if (start == null) {
                return;
              }
              _delta += details.delta.dx * _growSign;
              widget.onResize(start + _delta);
            },
            onHorizontalDragEnd: (_) {
              _startWidth = null;
              widget.onResizeEnd?.call();
            },
            onHorizontalDragCancel: () {
              _startWidth = null;
              widget.onResizeEnd?.call();
            },
            child: SizedBox(
              width: FluxerPaneResizeHandle.kHitWidth,
              child: _focused
                  ? Center(
                      child: SizedBox(
                        width: _kFocusLineWidth,
                        height: double.infinity,
                        child: ColoredBox(color: context.colors.focusPrimary),
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
