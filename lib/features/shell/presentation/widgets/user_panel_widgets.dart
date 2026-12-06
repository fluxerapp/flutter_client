import 'package:flutter/semantics.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';

const double kUserAreaContentHeight = 36;
const double kUserPanelControlSize = 32;
const double kUserPanelControlIconSize = 20;
const double kUserAreaDesktopBoxHeight = 58;
const double kUserAreaDesktopBoxInset = 6;
const double kUserAreaDesktopInnerInset = 8;
const double kUserAreaDesktopContentHeight = 32;

class UserAreaDivider extends StatelessWidget {
  const UserAreaDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: context.colors.userAreaDividerColor);
  }
}

Color _mixColor(Color base, Color tint, double opacity) {
  return Color.alphaBlend(tint.withValues(alpha: opacity), base);
}

class UserPanelControlButton extends StatefulWidget {
  const UserPanelControlButton({
    required this.icon,
    required this.onPressed,
    this.isActive = false,
    this.isSelected = false,
    this.tooltip,
    this.tooltipKeybindAction,
    this.onContextMenu,
    this.onLongPress,
    this.locked = false,
    this.forceHover = false,
    this.toggleSemanticLabel,
    this.semanticHint,
    super.key,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final bool isActive;
  final bool isSelected;
  final String? toggleSemanticLabel;
  final String? semanticHint;
  final String? tooltip;
  final KeybindAction? tooltipKeybindAction;
  final GestureTapUpCallback? onContextMenu;
  final VoidCallback? onLongPress;
  final bool locked;
  final bool forceHover;

  @override
  State<UserPanelControlButton> createState() => _UserPanelControlButtonState();
}

class _UserPanelControlButtonState extends State<UserPanelControlButton>
    with WindowHoverGate<UserPanelControlButton> {
  bool _hovered = false;

  void _setHovered(bool value) {
    syncHoverGate(hovered: value);
    setState(() => _hovered = value);
  }

  Color _resolvedBackground(
    BuildContext context, {
    required bool hovered,
    required bool lockedHover,
  }) => lockedHover
      ? _mixColor(
          Colors.transparent,
          context.colors.controlButtonDangerText,
          0.15,
        )
      : _background(context, hovered: hovered);

  Color _resolvedForeground(
    BuildContext context, {
    required bool hovered,
    required bool lockedHover,
  }) => lockedHover
      ? context.colors.controlButtonDangerText
      : _foreground(context, hovered: hovered);

  Color _background(BuildContext context, {required bool hovered}) {
    final colors = context.colors;
    if (hovered) {
      if (widget.isActive) {
        return _mixColor(
          Colors.transparent,
          colors.controlButtonDangerText,
          0.2,
        );
      }
      if (widget.isSelected) {
        return _mixColor(Colors.transparent, colors.textPrimary, 0.12);
      }
      return _mixColor(Colors.transparent, colors.controlButtonNormalText, 0.1);
    }
    if (widget.isActive) {
      return _mixColor(Colors.transparent, colors.controlButtonDangerText, 0.1);
    }
    if (widget.isSelected) {
      return colors.backgroundModifierSelected;
    }
    return Colors.transparent;
  }

  Color _foreground(BuildContext context, {required bool hovered}) {
    final colors = context.colors;
    if (hovered && !widget.isActive && !widget.isSelected) {
      return colors.controlButtonHoverText;
    }
    return widget.isActive
        ? colors.controlButtonDangerText
        : widget.isSelected
        ? colors.surfaceInteractiveSelectedColor
        : colors.controlButtonNormalText;
  }

  Widget _buildDesktop(BuildContext context) {
    final bool enabled = widget.onPressed != null;
    final String? toggleLabel = widget.toggleSemanticLabel;
    final String? tooltip = widget.tooltip;
    final Widget button = FluxerTappable(
      onTap: widget.onPressed,
      onSecondaryTapUp: widget.onContextMenu,
      onLongPress: widget.onLongPress,
      selected: widget.isSelected,
      toggled: toggleLabel == null ? null : widget.isActive,
      semanticLabel: toggleLabel ?? tooltip,
      semanticHint: widget.semanticHint,
      excludeChildSemantics: toggleLabel != null || tooltip != null,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered =
            (enabled && states.contains(WidgetState.hovered)) ||
            (widget.forceHover && !widget.locked);
        final bool lockedHover =
            widget.locked && states.contains(WidgetState.hovered);
        final Widget box = SizedBox.square(
          dimension: kUserPanelControlSize,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _resolvedBackground(
                context,
                hovered: hovered,
                lockedHover: lockedHover,
              ),
              borderRadius: context.layout.radiusMd,
            ),
            child: Center(
              child: IconTheme(
                data: IconThemeData(
                  color: _resolvedForeground(
                    context,
                    hovered: hovered,
                    lockedHover: lockedHover,
                  ),
                  size: kUserPanelControlIconSize,
                ),
                child: widget.icon,
              ),
            ),
          ),
        );
        if (!widget.locked) {
          return box;
        }
        return MouseRegion(
          cursor: SystemMouseCursors.forbidden,
          child: Opacity(opacity: 0.5, child: box),
        );
      },
    );
    if (widget.tooltip == null || widget.tooltip!.isEmpty) {
      return button;
    }
    return FluxerTooltip(
      message: widget.tooltip,
      keybindAction: widget.tooltipKeybindAction,
      excludeFromSemantics: true,
      child: button,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (usesDesktopPointerUi(context)) {
      return _buildDesktop(context);
    }
    final layout = context.layout;
    final bool enabled = widget.onPressed != null;
    final bool pointerOver = _hovered && hoverAllowed;
    final bool hovered = enabled && pointerOver;
    final bool lockedHover = widget.locked && pointerOver;
    final GestureTapUpCallback? onContextMenu = widget.onContextMenu;

    final String? toggleLabel = widget.toggleSemanticLabel;
    final String? tooltip = widget.tooltip;
    final Widget button = Semantics(
      container: true,
      button: true,
      enabled: enabled,
      selected: widget.isSelected,
      toggled: toggleLabel == null ? null : widget.isActive,
      label: toggleLabel ?? tooltip,
      hint: widget.semanticHint,
      child: Opacity(
        opacity: widget.locked ? 0.5 : 1,
        child: MouseRegion(
          cursor: widget.locked
              ? SystemMouseCursors.forbidden
              : MouseCursor.defer,
          onEnter: (_) => _setHovered(true),
          onExit: (_) => _setHovered(false),
          child: SizedBox(
            width: kUserPanelControlSize,
            height: kUserPanelControlSize,
            child: Material(
              color: _resolvedBackground(
                context,
                hovered: hovered,
                lockedHover: lockedHover,
              ),
              borderRadius: layout.radiusMd,
              child: InkWell(
                borderRadius: layout.radiusMd,
                hoverColor: Colors.transparent,
                onTap: widget.onPressed,
                onLongPress: widget.onLongPress,
                onSecondaryTapDown:
                    onContextMenu != null && fluxerContextMenuOnPointerDown
                    ? (TapDownDetails details) =>
                          onContextMenu(fluxerTapUpFromDown(details))
                    : null,
                onSecondaryTapUp: fluxerContextMenuOnPointerDown
                    ? null
                    : onContextMenu,
                child: Center(
                  child: IconTheme(
                    data: IconThemeData(
                      color: _resolvedForeground(
                        context,
                        hovered: hovered,
                        lockedHover: lockedHover,
                      ),
                      size: kUserPanelControlIconSize,
                    ),
                    child: widget.icon,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip == null || widget.tooltip!.isEmpty) {
      return button;
    }
    return Tooltip(
      message: widget.tooltip,
      excludeFromSemantics: true,
      child: button,
    );
  }
}

class UserPanelMediaButton extends StatefulWidget {
  const UserPanelMediaButton({
    required this.icon,
    required this.onPressed,
    this.isActive = false,
    this.enabled = true,
    this.tooltip,
    this.semanticLabel,
    this.onContextMenu,
    this.onLongPress,
    this.label,
    this.ariaDisabled = false,
    super.key,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final bool isActive;
  final bool enabled;
  final String? tooltip;
  final String? semanticLabel;
  final void Function(TapDownDetails details)? onContextMenu;
  final VoidCallback? onLongPress;
  final String? label;
  final bool ariaDisabled;

  @override
  State<UserPanelMediaButton> createState() => _UserPanelMediaButtonState();
}

class _UserPanelMediaButtonState extends State<UserPanelMediaButton>
    with WindowHoverGate<UserPanelMediaButton> {
  bool _hovered = false;

  static const double _kLabeledIconSize = 18;
  static const double _kLabelGap = 8;
  static const double _kLabelPadding = 8;
  static const double _kLabelFontSize = 13;
  static const double _kLabelLineHeight = 16;

  bool get _enabled => widget.enabled && !widget.ariaDisabled;

  VoidCallback? _onTap({required bool canInteract}) {
    if (canInteract) {
      return widget.onPressed;
    }
    return widget.ariaDisabled ? () {} : null;
  }

  void _setHovered(bool value) {
    syncHoverGate(hovered: value);
    setState(() => _hovered = value);
  }

  Widget _content(BuildContext context, Color foreground) {
    final String? label = widget.label;
    if (label == null) {
      return Center(
        child: IconTheme(
          data: IconThemeData(
            color: foreground,
            size: kUserPanelControlIconSize,
          ),
          child: widget.icon,
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _kLabelPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: _kLabelGap,
        children: <Widget>[
          IconTheme(
            data: IconThemeData(color: foreground, size: _kLabeledIconSize),
            child: widget.icon,
          ),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: context.textStyles.bodySmall.copyWith(
                color: foreground,
                fontSize: _kLabelFontSize,
                fontWeight: FontWeight.w600,
                height: _kLabelLineHeight / _kLabelFontSize,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final bool canInteract = _enabled && widget.onPressed != null;
    if (usesDesktopPointerUi(context)) {
      return _buildDesktop(context, canInteract: canInteract);
    }

    Color background;
    Color border;
    Color foreground;

    if (!_enabled) {
      background = Colors.transparent;
      border = colors.panelControlBorder.withValues(alpha: 0.45);
      foreground = colors.controlButtonNormalText.withValues(alpha: 0.3);
    } else {
      background = fluxerCssColorMix(
        colors.backgroundModifierHover,
        Colors.transparent,
        0.7,
      );
      border = colors.backgroundModifierHover;
      foreground = colors.controlButtonNormalText;
    }

    if (_enabled && widget.isActive) {
      background = _mixColor(Colors.transparent, colors.statusOnline, 0.15);
      border = _mixColor(Colors.transparent, colors.statusOnline, 0.3);
      foreground = colors.statusOnline;
    } else if (_enabled && canInteract && _hovered && hoverAllowed) {
      background = _mixColor(
        Colors.transparent,
        colors.controlButtonNormalText,
        0.1,
      );
      foreground = colors.controlButtonHoverText;
      border = colors.backgroundModifierSelected;
    }

    final Widget button = Semantics(
      button: true,
      enabled: canInteract,
      toggled: widget.isActive,
      label: widget.semanticLabel ?? widget.tooltip,
      child: MouseRegion(
        onEnter: canInteract ? (_) => _setHovered(true) : null,
        onExit: canInteract ? (_) => _setHovered(false) : null,
        child: SizedBox(
          height: kUserPanelControlSize,
          width: double.infinity,
          child: Material(
            color: background,
            shape: RoundedRectangleBorder(
              borderRadius: layout.radiusMd,
              side: BorderSide(color: border),
            ),
            child: InkWell(
              borderRadius: layout.radiusMd,
              hoverColor: Colors.transparent,
              onTap: _onTap(canInteract: canInteract),
              onLongPress: widget.onLongPress,
              onSecondaryTapDown: widget.onContextMenu,
              child: _content(context, foreground),
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip == null || widget.tooltip!.isEmpty) {
      return button;
    }
    return Tooltip(
      message: widget.tooltip,
      excludeFromSemantics: true,
      child: button,
    );
  }

  Widget _buildDesktop(BuildContext context, {required bool canInteract}) {
    final colors = context.colors;
    final layout = context.layout;
    final bool hovered = canInteract && _hovered && hoverAllowed;

    Color background = fluxerCssColorMix(
      colors.backgroundModifierHover,
      Colors.transparent,
      0.7,
    );
    Color border = colors.backgroundModifierHover;
    Color foreground = colors.controlButtonNormalText;
    if (widget.isActive) {
      background = fluxerCssColorMix(
        colors.statusOnline,
        Colors.transparent,
        hovered ? 0.2 : 0.15,
      );
      border = fluxerCssColorMix(colors.statusOnline, Colors.transparent, 0.3);
      foreground = colors.statusOnline;
    } else if (hovered) {
      background = fluxerCssColorMix(
        colors.controlButtonNormalText,
        Colors.transparent,
        0.1,
      );
      foreground = colors.controlButtonHoverText;
      border = colors.backgroundModifierSelected;
    }

    final void Function(TapDownDetails details)? onContextMenu =
        widget.onContextMenu;
    final Widget button = Semantics(
      container: true,
      button: true,
      enabled: canInteract,
      toggled: widget.isActive,
      label: widget.semanticLabel ?? widget.tooltip,
      customSemanticsActions: onContextMenu == null
          ? null
          : <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: FluxerLocalizations.of(context).a11yMoreOptions,
              ): () =>
                  onContextMenu(_centerTapDown(context)),
            },
      child: MouseRegion(
        cursor: _enabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.forbidden,
        onEnter: canInteract ? (_) => _setHovered(true) : null,
        onExit: canInteract ? (_) => _setHovered(false) : null,
        child: Opacity(
          opacity: _enabled ? 1 : 0.5,
          child: SizedBox(
            height: kUserPanelControlSize,
            width: double.infinity,
            child: Material(
              color: background,
              shape: RoundedRectangleBorder(
                borderRadius: layout.radiusMd,
                side: BorderSide(color: border),
              ),
              child: InkWell(
                borderRadius: layout.radiusMd,
                hoverColor: Colors.transparent,
                splashFactory: NoSplash.splashFactory,
                highlightColor: Colors.transparent,
                mouseCursor: _enabled
                    ? SystemMouseCursors.click
                    : SystemMouseCursors.forbidden,
                onTap: _onTap(canInteract: canInteract),
                onSecondaryTapDown: widget.onContextMenu,
                child: _content(context, foreground),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip == null || widget.tooltip!.isEmpty) {
      return button;
    }
    return FluxerTooltip(
      message: widget.tooltip,
      excludeFromSemantics: true,
      child: button,
    );
  }

  TapDownDetails _centerTapDown(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return TapDownDetails();
    }
    final Offset local = box.size.center(Offset.zero);
    return TapDownDetails(
      localPosition: local,
      globalPosition: box.localToGlobal(local),
    );
  }
}
