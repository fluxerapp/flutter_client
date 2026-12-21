import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/preview/fluxer_widget_preview.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_activatable.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_semantic_label_scope.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/input_modality.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';

typedef FluxerTappableBuilder =
    Widget Function(BuildContext context, Set<WidgetState> states);

class FluxerTappable extends StatefulWidget {
  const FluxerTappable({
    required this.builder,
    this.onTap,
    this.onKeyboardActivate,
    this.onLongPress,
    this.onSecondaryTapUp,
    this.enabled = true,
    this.selected = false,
    this.toggled,
    this.checked,
    this.inMutuallyExclusiveGroup = false,
    this.expanded,
    this.header = false,
    this.link = false,
    this.linkUrl,
    this.container = false,
    this.button,
    this.minSize,
    this.semanticLabel,
    this.semanticHint,
    this.semanticValue,
    this.customSemanticsActions,
    this.contextMenuSemanticLabel,
    this.excludeChildSemantics = false,
    this.hitTestBehavior = HitTestBehavior.opaque,
    this.showFocusRing = true,
    this.focusRingRadius,
    this.focusRingOutset = 0,
    this.focusNode,
    this.onHoverChange,
    this.onFocusChange,
    super.key,
  });

  final FluxerTappableBuilder builder;
  final VoidCallback? onTap;
  final VoidCallback? onKeyboardActivate;
  final VoidCallback? onLongPress;
  final GestureTapUpCallback? onSecondaryTapUp;
  final bool enabled;
  final bool selected;
  final bool? toggled;
  final bool? checked;
  final bool inMutuallyExclusiveGroup;
  final bool? expanded;
  final bool header;
  final bool link;
  final Uri? linkUrl;
  final bool container;
  final bool? button;
  final Size? minSize;
  final String? semanticLabel;
  final String? semanticHint;
  final String? semanticValue;
  final Map<CustomSemanticsAction, VoidCallback>? customSemanticsActions;
  final String? contextMenuSemanticLabel;
  final bool excludeChildSemantics;
  final HitTestBehavior hitTestBehavior;
  final bool showFocusRing;
  final BorderRadius? focusRingRadius;
  final double focusRingOutset;
  final FocusNode? focusNode;
  final ValueChanged<bool>? onHoverChange;
  final ValueChanged<bool>? onFocusChange;

  @override
  State<FluxerTappable> createState() => _FluxerTappableState();
}

class _FluxerTappableState extends State<FluxerTappable>
    with WindowHoverGate<FluxerTappable> {
  bool _isHovered = false;
  bool _isPressed = false;
  bool _pressedByTouch = false;
  bool _isFocused = false;

  Set<WidgetState> get _states => {
    if (!widget.enabled) WidgetState.disabled,
    if (widget.selected) WidgetState.selected,
    if (_isHovered && widget.enabled && hoverAllowed) WidgetState.hovered,
    if (_isPressed && widget.enabled) WidgetState.pressed,
    if (_isFocused && widget.enabled) WidgetState.focused,
  };

  void _handleTapDown(TapDownDetails details) {
    if (!widget.enabled) {
      return;
    }
    final PointerDeviceKind? kind = details.kind;
    setState(() {
      _isPressed = true;
      _pressedByTouch = kind == null || isTouchPointerKind(kind);
    });
  }

  void _handleTapUp(TapUpDetails _) {
    setState(() => _isPressed = false);
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
  }

  void _handleSecondaryTapDown(TapDownDetails details) {
    widget.onSecondaryTapUp?.call(fluxerTapUpFromDown(details));
  }

  void _openContextMenuAtCenter() {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final Offset local = box.size.center(Offset.zero);
    widget.onSecondaryTapUp?.call(
      TapUpDetails(
        kind: PointerDeviceKind.mouse,
        localPosition: local,
        globalPosition: box.localToGlobal(local),
      ),
    );
  }

  Map<CustomSemanticsAction, VoidCallback>? _semanticsActions(
    BuildContext context,
  ) {
    final Map<CustomSemanticsAction, VoidCallback>? custom =
        widget.customSemanticsActions;
    if (!widget.enabled) {
      return null;
    }
    if (widget.onSecondaryTapUp == null) {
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

  bool _debugLabelReported = false;

  bool _debugCheckLabel(BuildContext context, {required bool isInteractive}) {
    if (!_debugLabelReported &&
        isInteractive &&
        widget.excludeChildSemantics &&
        widget.semanticLabel == null &&
        !FluxerSemanticLabelScope.hasLabel(context)) {
      _debugLabelReported = true;
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: FlutterError(
            'FluxerTappable excludes its children but has no semanticLabel, '
            'so screen readers announce it without a name.',
          ),
          library: 'fluxer_ui',
        ),
      );
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final motion = context.motion;
    final bool dimOnPress = _pressedByTouch;
    final content = widget.builder(context, _states);
    final constrainedContent = widget.minSize == null
        ? content
        : ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: widget.minSize!.width,
              minHeight: widget.minSize!.height,
            ),
            child: content,
          );

    final isInteractive = widget.onTap != null || widget.onLongPress != null;
    assert(
      _debugCheckLabel(context, isInteractive: isInteractive),
      'FluxerTappable label check',
    );
    final VoidCallback? contextMenu = !widget.enabled
        ? null
        : widget.onSecondaryTapUp != null
        ? _openContextMenuAtCenter
        : widget.onLongPress;
    final bool contextMenuOnDown =
        widget.enabled &&
        widget.onSecondaryTapUp != null &&
        fluxerContextMenuOnPointerDown;
    final semanticsChild = widget.excludeChildSemantics
        ? ExcludeSemantics(child: constrainedContent)
        : constrainedContent;

    return Semantics(
      label: widget.semanticLabel,
      hint: widget.semanticHint,
      value: widget.semanticValue,
      customSemanticsActions: _semanticsActions(context),
      button:
          widget.button ?? ((isInteractive || !widget.enabled) && !widget.link),
      link: widget.link,
      linkUrl: widget.linkUrl,
      enabled: widget.enabled,
      focusable: widget.enabled && isInteractive,
      selected: widget.selected,
      toggled: widget.toggled,
      checked: widget.checked,
      inMutuallyExclusiveGroup: widget.inMutuallyExclusiveGroup,
      expanded: widget.expanded,
      header: widget.header,
      container: widget.container || !widget.enabled,
      onTap: widget.enabled ? widget.onTap : null,
      onLongPress: widget.enabled && widget.onSecondaryTapUp == null
          ? widget.onLongPress
          : null,
      child: MouseRegion(
        cursor: widget.enabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.forbidden,
        onEnter: (_) {
          attachHoverGate();
          setState(() => _isHovered = true);
          widget.onHoverChange?.call(true);
        },
        onExit: (_) {
          detachHoverGate();
          setState(() {
            _isHovered = false;
            _isPressed = false;
          });
          widget.onHoverChange?.call(false);
        },
        child: FluxerActivatable(
          onActivate: widget.onKeyboardActivate ?? widget.onTap,
          onContextMenu: contextMenu,
          enabled: widget.enabled,
          focusable: isInteractive,
          showFocusRing: widget.showFocusRing,
          focusRingRadius: widget.focusRingRadius,
          focusRingOutset: widget.focusRingOutset,
          focusNode: widget.focusNode,
          onFocusChange: (focused) {
            setState(() => _isFocused = focused);
            widget.onFocusChange?.call(focused);
          },
          child: GestureDetector(
            behavior: widget.hitTestBehavior,
            excludeFromSemantics: true,
            onTap: widget.enabled ? widget.onTap : null,
            onLongPress: widget.enabled ? widget.onLongPress : null,
            onSecondaryTapDown: contextMenuOnDown
                ? _handleSecondaryTapDown
                : null,
            onSecondaryTapUp: widget.enabled && !contextMenuOnDown
                ? widget.onSecondaryTapUp
                : null,
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            child: AnimatedOpacity(
              opacity: _isPressed && dimOnPress
                  ? 0.7
                  : (widget.enabled ? 1.0 : 0.5),
              duration: _isPressed && dimOnPress
                  ? Duration(milliseconds: motion.fast.inMilliseconds ~/ 2)
                  : motion.fast,
              curve: motion.curve,
              child: semanticsChild,
            ),
          ),
        ),
      ),
    );
  }
}

@FluxerWidgetPreview(name: 'Default', group: 'FluxerTappable')
Widget fluxerTappablePreview() {
  return FluxerTappable(
    onTap: () {},
    builder: (context, states) {
      final colors = context.colors;
      final hovered = states.contains(WidgetState.hovered);
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: hovered
              ? colors.backgroundModifierHover
              : colors.backgroundTertiary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text('Tappable row', style: context.textStyles.bodyMedium),
      );
    },
  );
}
