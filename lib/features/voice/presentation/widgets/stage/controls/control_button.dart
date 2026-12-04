import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_control_tone.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageControlButton extends StatelessWidget {
  const VoiceStageControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.semanticLabel,
    this.tone = StageControlTone.neutral,
    this.toggled,
    this.onSecondaryPressed,
    this.settingsTooltip,
    this.onSettingsPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final String? semanticLabel;
  final VoidCallback? onPressed;
  final StageControlTone tone;
  final bool? toggled;
  final ValueChanged<Offset>? onSecondaryPressed;
  final String? settingsTooltip;
  final ValueChanged<BuildContext>? onSettingsPressed;

  static const double _kSize = 48;
  static const double _kIconSize = 24;
  static const double _kCaretWidth = 28;
  static const double _kCaretIconSize = 14;
  static const double _kInnerRadius = 6;
  static const double _kSplitGap = 2;
  static const double _kDisabledOpacity = 0.45;

  ({Color background, Color foreground}) _colors(
    BuildContext context,
    Set<WidgetState> states,
  ) {
    final bool hovered = states.contains(WidgetState.hovered);
    final Color control = context.colors.backgroundTertiary;
    final Color controlHover = fluxerCssColorMix(
      control,
      context.colors.textPrimary,
      0.92,
    );
    return switch (tone) {
      StageControlTone.neutral => (
        background: hovered ? controlHover : control,
        foreground: context.colors.textPrimary,
      ),
      StageControlTone.success => (
        background: hovered
            ? context.colors.textSecondary
            : context.colors.textPrimary,
        foreground: context.colors.backgroundPrimary,
      ),
      StageControlTone.disconnect => (
        background: context.colors.statusDanger,
        foreground: Colors.white,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final ValueChanged<BuildContext>? onSettings = onSettingsPressed;
    final bool split = onSettings != null && !isMobileLayout(context);
    const Radius full = Radius.circular(_kSize / 2);
    const Radius inner = Radius.circular(_kInnerRadius);
    final Widget main = FluxerTooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: Opacity(
        opacity: onPressed == null ? _kDisabledOpacity : 1,
        child: FluxerTappable(
          enabled: onPressed != null,
          onTap: onPressed,
          onSecondaryTapUp: onSecondaryPressed == null
              ? null
              : (TapUpDetails d) => onSecondaryPressed!(d.globalPosition),
          toggled: toggled,
          semanticLabel: semanticLabel ?? tooltip,
          excludeChildSemantics: true,
          focusRingRadius: BorderRadius.circular(_kSize / 2),
          builder: (BuildContext context, Set<WidgetState> states) {
            final ({Color background, Color foreground}) c = _colors(
              context,
              states,
            );
            return AnimatedContainer(
              duration: context.motion.fast,
              width: _kSize,
              height: _kSize,
              decoration: BoxDecoration(
                color: c.background,
                borderRadius: BorderRadiusDirectional.horizontal(
                  start: full,
                  end: split ? inner : full,
                ).resolve(Directionality.of(context)),
              ),
              child: Icon(icon, size: _kIconSize, color: c.foreground),
            );
          },
        ),
      ),
    );
    if (!split) {
      return main;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: _kSplitGap,
      children: <Widget>[
        main,
        FluxerTooltip(
          message: settingsTooltip ?? tooltip,
          excludeFromSemantics: true,
          child: Builder(
            builder: (BuildContext anchor) => FluxerTappable(
              onTap: () => onSettings(anchor),
              semanticLabel: settingsTooltip ?? tooltip,
              excludeChildSemantics: true,
              builder: (BuildContext context, Set<WidgetState> states) {
                final bool hovered = states.contains(WidgetState.hovered);
                return AnimatedContainer(
                  duration: context.motion.fast,
                  width: _kCaretWidth,
                  height: _kSize,
                  decoration: BoxDecoration(
                    color: hovered
                        ? fluxerCssColorMix(
                            context.colors.backgroundTertiary,
                            context.colors.textPrimary,
                            0.92,
                          )
                        : context.colors.backgroundTertiary,
                    borderRadius: const BorderRadiusDirectional.horizontal(
                      start: inner,
                      end: full,
                    ).resolve(Directionality.of(context)),
                  ),
                  child: Icon(
                    PhosphorIconsBold.caretUp,
                    size: _kCaretIconSize,
                    color: hovered
                        ? context.colors.textPrimary
                        : context.colors.textSecondary,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
