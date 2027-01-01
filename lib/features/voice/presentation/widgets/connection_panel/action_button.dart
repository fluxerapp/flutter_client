import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

enum PanelActionTone { neutral, positive, pending, brand }

class ConnectionPanelActionButton extends StatelessWidget {
  const ConnectionPanelActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.text,
    this.tone = PanelActionTone.neutral,
    this.isOpen = false,
    this.isDisabled = false,
    this.toggled,
    this.onContextMenu,
    this.onLongPress,
    super.key,
  });

  static double heightOf(BuildContext context) =>
      usesDesktopPointerUi(context) ? _kHeight : context.layout.touchTargetMin;

  static const double _kHeight = 32;
  static const double _kIconSize = 20;
  static const double _kLabeledIconSize = 18;
  static const double _kDisabledWeight = 0.45;
  static const double _kHoverWeight = 0.88;
  static const double _kFillWeight = 0.72;
  static const double _kFillHoverWeight = 0.62;

  final Widget icon;
  final String label;
  final void Function(BuildContext anchor)? onPressed;
  final String? text;
  final PanelActionTone tone;
  final bool isOpen;
  final bool isDisabled;
  final bool? toggled;
  final void Function(BuildContext anchor, Offset position)? onContextMenu;
  final void Function(BuildContext anchor)? onLongPress;

  Color _background(FluxerColorTheme colors, {required bool hovered}) =>
      switch (tone) {
        PanelActionTone.neutral =>
          hovered || isOpen
              ? fluxerCssColorMix(
                  colors.backgroundTertiary,
                  colors.textPrimary,
                  _kHoverWeight,
                )
              : colors.backgroundTertiary,
        PanelActionTone.positive => _filled(
          colors.statusOnline,
          hovered: hovered,
        ),
        PanelActionTone.pending => _filled(colors.statusIdle, hovered: hovered),
        PanelActionTone.brand =>
          hovered ? colors.brandSecondary : colors.brandPrimary,
      };

  Color _filled(Color color, {required bool hovered}) => fluxerCssColorMix(
    color,
    Colors.black,
    hovered ? _kFillHoverWeight : _kFillWeight,
  );

  Color _foreground(FluxerColorTheme colors, {required bool hovered}) {
    if (isDisabled) {
      return fluxerCssColorMix(
        colors.controlButtonNormalText,
        colors.backgroundTertiary,
        _kDisabledWeight,
      );
    }
    return switch (tone) {
      PanelActionTone.neutral when text == null && !hovered && !isOpen =>
        colors.controlButtonNormalText,
      PanelActionTone.neutral => colors.controlButtonHoverText,
      PanelActionTone.positive || PanelActionTone.pending => Colors.white,
      PanelActionTone.brand => colors.brandPrimaryFill,
    };
  }

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final void Function(BuildContext)? onPressed = this.onPressed;
    final void Function(BuildContext, Offset)? onContextMenu =
        this.onContextMenu;
    final void Function(BuildContext)? onLongPress = this.onLongPress;
    final Widget button = FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: Builder(
        builder: (BuildContext anchor) => FluxerTappable(
          onTap: onPressed == null ? null : () => onPressed(anchor),
          onSecondaryTapUp: onContextMenu == null
              ? null
              : (TapUpDetails details) =>
                    onContextMenu(anchor, details.globalPosition),
          onLongPress: onLongPress == null ? null : () => onLongPress(anchor),
          button: true,
          semanticLabel: label,
          toggled: toggled,
          excludeChildSemantics: true,
          focusRingRadius: context.layout.radiusLg,
          builder: (BuildContext context, Set<WidgetState> states) {
            final bool hovered =
                !isDisabled && states.contains(WidgetState.hovered);
            final Color foreground = _foreground(colors, hovered: hovered);
            final Widget face = AnimatedContainer(
              duration: context.motion.fast,
              constraints: BoxConstraints(minHeight: heightOf(context)),
              padding: text == null
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: _background(colors, hovered: hovered),
                borderRadius: context.layout.radiusLg,
              ),
              child: IconTheme(
                data: IconThemeData(
                  color: foreground,
                  size: text == null ? _kIconSize : _kLabeledIconSize,
                ),
                child: _content(context, foreground),
              ),
            );
            return isDisabled
                ? MouseRegion(cursor: SystemMouseCursors.forbidden, child: face)
                : face;
          },
        ),
      ),
    );
    return isDisabled
        ? Semantics(
            container: true,
            button: true,
            enabled: false,
            label: label,
            onTap: onPressed == null ? null : () => onPressed(context),
            excludeSemantics: true,
            child: button,
          )
        : button;
  }

  Widget _content(BuildContext context, Color foreground) {
    final String? text = this.text;
    if (text == null) {
      return Center(child: icon);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: context.layout.s2,
      children: <Widget>[
        icon,
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.label.copyWith(
              fontSize: 14,
              height: 16 / 14,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ),
      ],
    );
  }
}
