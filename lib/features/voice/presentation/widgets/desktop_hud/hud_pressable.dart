import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

typedef VoiceHudPressableBuilder =
    Widget Function(BuildContext context, Set<WidgetState> states);

class VoiceHudPressable extends StatefulWidget {
  const VoiceHudPressable({
    required this.tooltip,
    required this.builder,
    this.onPressed,
    this.onSecondaryPressed,
    this.semanticLabel,
    this.semanticHint,
    this.semanticEnabled,
    this.toggled,
    super.key,
  });

  final String tooltip;
  final VoiceHudPressableBuilder builder;
  final ValueChanged<BuildContext>? onPressed;
  final ValueChanged<BuildContext>? onSecondaryPressed;
  final String? semanticLabel;
  final String? semanticHint;
  final bool? semanticEnabled;
  final bool? toggled;

  @override
  State<VoiceHudPressable> createState() => _VoiceHudPressableState();
}

class _VoiceHudPressableState extends State<VoiceHudPressable> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _enabled => widget.onPressed != null;

  Set<WidgetState> get _states => <WidgetState>{
    if (!_enabled) WidgetState.disabled,
    if (_hovered && _enabled) WidgetState.hovered,
    if (_pressed && _enabled) WidgetState.pressed,
    if (_focused && _enabled) WidgetState.focused,
  };

  void _activate() => widget.onPressed?.call(context);

  void _setPressed({required bool value}) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  void _openSecondary() => widget.onSecondaryPressed?.call(context);

  @override
  Widget build(BuildContext context) {
    final bool enabled = _enabled;
    final bool hasSecondary = widget.onSecondaryPressed != null;
    return Semantics(
      button: true,
      label: widget.semanticLabel ?? widget.tooltip,
      hint: widget.semanticHint,
      toggled: widget.toggled,
      enabled: widget.semanticEnabled ?? enabled,
      focusable: enabled,
      onTap: enabled ? _activate : null,
      customSemanticsActions: hasSecondary
          ? <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: FluxerLocalizations.of(context).a11yMoreOptions,
              ): _openSecondary,
            }
          : null,
      child: Tooltip(
        message: widget.tooltip,
        preferBelow: false,
        excludeFromSemantics: true,
        child: FocusableActionDetector(
          enabled: enabled,
          includeFocusSemantics: false,
          mouseCursor: enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          onShowFocusHighlight: (bool value) {
            if (_focused != value) {
              setState(() => _focused = value);
            }
          },
          onShowHoverHighlight: (bool value) {
            if (_hovered != value) {
              setState(() => _hovered = value);
            }
          },
          shortcuts: hasSecondary
              ? const <ShortcutActivator, Intent>{
                  SingleActivator(LogicalKeyboardKey.f10, shift: true):
                      FluxerContextMenuIntent(),
                  SingleActivator(LogicalKeyboardKey.contextMenu):
                      FluxerContextMenuIntent(),
                }
              : null,
          actions: <Type, Action<Intent>>{
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (ActivateIntent intent) {
                _activate();
                return null;
              },
            ),
            if (hasSecondary)
              FluxerContextMenuIntent: CallbackAction<FluxerContextMenuIntent>(
                onInvoke: (FluxerContextMenuIntent intent) {
                  _openSecondary();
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
            onSecondaryTapUp: widget.onSecondaryPressed == null
                ? null
                : (_) => widget.onSecondaryPressed!(context),
            child: widget.builder(context, _states),
          ),
        ),
      ),
    );
  }
}
