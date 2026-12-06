import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';

typedef MediaViewerPressableBuilder =
    Widget Function(BuildContext context, Set<WidgetState> states);

class MediaViewerPressable extends StatefulWidget {
  const MediaViewerPressable({
    required this.tooltip,
    required this.builder,
    this.onPressed,
    this.tooltipPosition = FluxerTooltipPosition.above,
    this.toggled,
    super.key,
  });

  final String tooltip;
  final MediaViewerPressableBuilder builder;
  final VoidCallback? onPressed;
  final FluxerTooltipPosition tooltipPosition;
  final bool? toggled;

  @override
  State<MediaViewerPressable> createState() => _MediaViewerPressableState();
}

class _MediaViewerPressableState extends State<MediaViewerPressable> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _enabled => widget.onPressed != null;

  Set<WidgetState> get _states => <WidgetState>{
    if (!_enabled) WidgetState.disabled,
    if (_hovered) WidgetState.hovered,
    if (_pressed && _enabled) WidgetState.pressed,
    if (_focused && _enabled) WidgetState.focused,
  };

  void _activate() => widget.onPressed?.call();

  void _setHovered({required bool value}) {
    if (_hovered != value) {
      setState(() => _hovered = value);
    }
  }

  void _setPressed({required bool value}) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled = _enabled;
    return Semantics(
      button: true,
      label: widget.tooltip,
      toggled: widget.toggled,
      enabled: enabled,
      focusable: enabled,
      onTap: enabled ? _activate : null,
      child: FluxerTooltip(
        message: widget.tooltip,
        position: widget.tooltipPosition,
        excludeFromSemantics: true,
        child: MouseRegion(
          cursor: enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.forbidden,
          onEnter: (_) => _setHovered(value: true),
          onExit: (_) => _setHovered(value: false),
          child: FocusableActionDetector(
            enabled: enabled,
            includeFocusSemantics: false,
            onShowFocusHighlight: (bool value) {
              if (_focused != value) {
                setState(() => _focused = value);
              }
            },
            actions: <Type, Action<Intent>>{
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (ActivateIntent intent) {
                  _activate();
                  return null;
                },
              ),
            },
            child: FluxerGestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTapDown: enabled ? (_) => _setPressed(value: true) : null,
              onTapUp: enabled ? (_) => _setPressed(value: false) : null,
              onTapCancel: enabled ? () => _setPressed(value: false) : null,
              onTap: enabled ? _activate : null,
              child: widget.builder(context, _states),
            ),
          ),
        ),
      ),
    );
  }
}
