import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_activatable.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';

const EdgeInsetsGeometry kFluxerDesktopSidebarRowMargin =
    EdgeInsetsDirectional.only(start: 8, end: 8);
const EdgeInsetsGeometry kFluxerDesktopSidebarRowPadding = EdgeInsets.symmetric(
  horizontal: 8,
  vertical: 6,
);

class FluxerSelectableRow extends StatefulWidget {
  const FluxerSelectableRow({
    required this.isSelected,
    required this.selectedColor,
    required this.borderRadius,
    this.child,
    this.childBuilder,
    this.selectedBorderColor,
    this.isActive = false,
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
    this.height,
    this.hoverColor,
    this.pressedColor,
    this.semanticLabel,
    this.semanticHint,
    this.semanticValue,
    this.expanded,
    this.header = false,
    this.customSemanticsActions,
    this.contextMenuSemanticLabel,
    this.onTap,
    this.onDoubleTap,
    this.waitForDoubleTap = false,
    this.onLongPress,
    this.onSecondaryTapUp,
    this.onContextMenuRequested,
    this.desktopSidebar = false,
    this.desktopMargin = kFluxerDesktopSidebarRowMargin,
    super.key,
  }) : assert(
         child != null || childBuilder != null,
         'Provide child or childBuilder.',
       );

  final bool isSelected;
  final Color selectedColor;
  final Color? selectedBorderColor;
  final bool isActive;
  final BorderRadius borderRadius;
  final Widget? child;
  final Widget Function(BuildContext context, Set<WidgetState> states)?
  childBuilder;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final double? height;
  final Color? hoverColor;
  final Color? pressedColor;
  final String? semanticLabel;
  final String? semanticHint;
  final String? semanticValue;
  final bool? expanded;
  final bool header;
  final Map<CustomSemanticsAction, VoidCallback>? customSemanticsActions;
  final String? contextMenuSemanticLabel;
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final bool waitForDoubleTap;
  final VoidCallback? onLongPress;
  final GestureTapUpCallback? onSecondaryTapUp;
  final Future<void> Function(TapUpDetails details)? onContextMenuRequested;
  final bool desktopSidebar;
  final EdgeInsetsGeometry desktopMargin;

  @override
  State<FluxerSelectableRow> createState() => _FluxerSelectableRowState();
}

class _FluxerSelectableRowState extends State<FluxerSelectableRow>
    with WindowHoverGate<FluxerSelectableRow> {
  bool _pressed = false;
  bool _hovered = false;
  bool _focused = false;
  bool _contextMenuOpen = false;
  Duration? _lastTapStamp;

  Future<void> _handleContextMenuRequested(TapUpDetails details) async {
    setState(() => _contextMenuOpen = true);
    try {
      await widget.onContextMenuRequested!(details);
    } finally {
      if (mounted) {
        setState(() => _contextMenuOpen = false);
      }
    }
  }

  void _handleSecondaryTapDown(TapDownDetails details) {
    final TapUpDetails up = fluxerTapUpFromDown(details);
    if (widget.onContextMenuRequested != null) {
      _handleContextMenuRequested(up).ignore();
    } else {
      widget.onSecondaryTapUp?.call(up);
    }
  }

  bool get _hasContextMenu =>
      widget.onContextMenuRequested != null || widget.onSecondaryTapUp != null;

  void _openContextMenuAtCenter() {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final Offset local = box.size.center(Offset.zero);
    final TapUpDetails details = TapUpDetails(
      kind: PointerDeviceKind.mouse,
      localPosition: local,
      globalPosition: box.localToGlobal(local),
    );
    if (widget.onContextMenuRequested != null) {
      _handleContextMenuRequested(details).ignore();
    } else {
      widget.onSecondaryTapUp?.call(details);
    }
  }

  Map<CustomSemanticsAction, VoidCallback>? _semanticsActions(
    BuildContext context,
  ) {
    final Map<CustomSemanticsAction, VoidCallback>? custom =
        widget.customSemanticsActions;
    if (!_hasContextMenu) {
      return custom;
    }
    final String label =
        widget.contextMenuSemanticLabel ??
        FluxerLocalizations.of(context).a11yMoreOptions;
    return <CustomSemanticsAction, VoidCallback>{
      ...?custom,
      CustomSemanticsAction(label: label): _openContextMenuAtCenter,
    };
  }

  void _setHovered(bool value) {
    syncHoverGate(hovered: value);
    if (_hovered != value) {
      setState(() => _hovered = value);
    }
  }

  void _setFocused(bool value) {
    if (_focused != value) {
      setState(() => _focused = value);
    }
  }

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  void _handleTap() {
    final VoidCallback? onDoubleTap = widget.onDoubleTap;
    if (onDoubleTap == null) {
      widget.onTap?.call();
      return;
    }
    final Duration now = Duration(
      microseconds: DateTime.now().microsecondsSinceEpoch,
    );
    final Duration? last = _lastTapStamp;
    if (last != null && now - last <= kDoubleTapTimeout) {
      _lastTapStamp = null;
      onDoubleTap();
      return;
    }
    _lastTapStamp = now;
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final bool isInteractive =
        widget.onTap != null ||
        widget.onLongPress != null ||
        widget.onSecondaryTapUp != null ||
        widget.onContextMenuRequested != null;
    final colors = context.colors;
    final bool desktop = widget.desktopSidebar;
    final Color? hoverColor = desktop
        ? colors.surfaceInteractiveHoverBg
        : widget.hoverColor;
    final Color effectiveHoverColor =
        hoverColor ?? colors.backgroundModifierHover;
    final BorderRadius borderRadius = desktop
        ? context.layout.radiusMd
        : widget.borderRadius;
    final bool hoverPainted =
        _contextMenuOpen ||
        (_hovered &&
            hoverAllowed &&
            (isInteractive ||
                (widget.onDoubleTap != null && hoverColor != null)));
    final Color? fill = widget.isSelected
        ? (desktop ? colors.surfaceInteractiveSelectedBg : widget.selectedColor)
        : hoverPainted
        ? effectiveHoverColor
        : (_pressed || widget.isActive)
        ? (desktop ? colors.surfaceInteractiveHoverBg : widget.pressedColor) ??
              colors.listItemPressedBg
        : null;
    final bool showHoverState =
        !widget.isSelected &&
        ((_hovered && hoverAllowed) || _contextMenuOpen || _pressed);
    final Color? borderColor = widget.isSelected && !isFluxerMobileOs
        ? widget.selectedBorderColor
        : null;
    final Widget row = Padding(
      padding: desktop ? widget.desktopMargin : widget.margin,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverDuration: Duration.zero,
          hoverColor: Colors.transparent,
          onHover: _setHovered,
          onFocusChange: _setFocused,
          mouseCursor: isInteractive
              ? SystemMouseCursors.click
              : MouseCursor.defer,
          onHighlightChanged: isInteractive ? _setPressed : null,
          onTap: widget.waitForDoubleTap
              ? widget.onTap
              : widget.onTap == null && widget.onDoubleTap == null
              ? null
              : _handleTap,
          onDoubleTap: widget.waitForDoubleTap ? widget.onDoubleTap : null,
          onLongPress: widget.onLongPress,
          onSecondaryTapDown: _hasContextMenu && fluxerContextMenuOnPointerDown
              ? _handleSecondaryTapDown
              : null,
          onSecondaryTapUp: fluxerContextMenuOnPointerDown
              ? null
              : widget.onContextMenuRequested != null
              ? _handleContextMenuRequested
              : widget.onSecondaryTapUp,
          child: FluxerFocusRing(
            focused: _focused,
            borderRadius: borderRadius,
            child: Container(
              height: widget.height,
              padding: desktop
                  ? kFluxerDesktopSidebarRowPadding
                  : widget.padding,
              decoration: fill == null
                  ? null
                  : BoxDecoration(color: fill, borderRadius: borderRadius),
              foregroundDecoration: borderColor == null
                  ? null
                  : BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: borderRadius,
                    ),
              child:
                  widget.childBuilder?.call(context, <WidgetState>{
                    if (showHoverState) WidgetState.hovered,
                    if (_focused) WidgetState.focused,
                  }) ??
                  widget.child,
            ),
          ),
        ),
      ),
    );

    final Widget keyboardRow = _hasContextMenu
        ? Shortcuts(
            shortcuts: const <ShortcutActivator, Intent>{
              SingleActivator(LogicalKeyboardKey.f10, shift: true):
                  FluxerContextMenuIntent(),
              SingleActivator(LogicalKeyboardKey.contextMenu):
                  FluxerContextMenuIntent(),
            },
            child: Actions(
              actions: <Type, Action<Intent>>{
                FluxerContextMenuIntent:
                    CallbackAction<FluxerContextMenuIntent>(
                      onInvoke: (_) {
                        _openContextMenuAtCenter();
                        return null;
                      },
                    ),
              },
              child: row,
            ),
          )
        : row;

    if (widget.semanticLabel == null) {
      if (!isInteractive) {
        return keyboardRow;
      }
      return Semantics(
        container: true,
        button: widget.onTap != null,
        selected: widget.isSelected,
        expanded: widget.expanded,
        header: widget.header,
        hint: widget.semanticHint,
        value: widget.semanticValue,
        customSemanticsActions: _semanticsActions(context),
        child: keyboardRow,
      );
    }

    return Semantics(
      container: true,
      button: widget.onTap != null,
      selected: widget.isSelected,
      expanded: widget.expanded,
      header: widget.header,
      label: widget.semanticLabel,
      hint: widget.semanticHint,
      value: widget.semanticValue,
      onTap: widget.onTap,
      onLongPress: _hasContextMenu ? null : widget.onLongPress,
      customSemanticsActions: _semanticsActions(context),
      child: ExcludeSemantics(child: keyboardRow),
    );
  }
}
