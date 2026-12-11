import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class PollColors {
  const PollColors({
    required this.card,
    required this.row,
    required this.rowHover,
    required this.rowPressed,
    required this.bar,
    required this.winnerBar,
    required this.selected,
    required this.selectedHover,
    required this.mine,
    required this.mineBar,
    required this.selectedBorder,
    required this.mark,
    required this.onMark,
    required this.ring,
    required this.ringDisabled,
    required this.meta,
    required this.count,
    required this.quietPercent,
    required this.trophy,
  });

  factory PollColors.of(BuildContext context) => PollColors.resolve(
    context.colors,
    brightness: Theme.of(context).brightness,
  );

  factory PollColors.resolve(
    FluxerColorTheme colors, {
    required Brightness brightness,
  }) {
    final bool light = brightness == Brightness.light;
    final bool flatBackgrounds =
        colors.backgroundPrimary == colors.backgroundSecondary;
    final Color card = light
        ? colors.backgroundSecondary
        : colors.backgroundSecondaryAlt;
    final Color row = light
        ? colors.backgroundPrimary
        : flatBackgrounds
        ? fluxerCssColorMix(
            colors.textPrimary,
            colors.backgroundSecondaryAlt,
            0.05,
          )
        : colors.backgroundTertiary;
    final Color accent = light ? colors.brandPrimary : colors.brandPrimaryLight;
    Color text(double weight) =>
        fluxerCssColorMix(colors.textPrimary, row, weight);
    Color tint(double weight) => fluxerCssColorMix(accent, row, weight);
    return PollColors(
      card: card,
      row: row,
      rowHover: text(light ? 0.04 : 0.05),
      rowPressed: text(light ? 0.07 : 0.08),
      bar: text(light ? 0.06 : 0.07),
      winnerBar: text(light ? 0.12 : 0.13),
      selected: tint(light ? 0.06 : 0.1),
      selectedHover: tint(light ? 0.08 : 0.13),
      mine: tint(light ? 0.06 : 0.1),
      mineBar: tint(light ? 0.18 : 0.2),
      selectedBorder: tint(0.55),
      mark: light ? tint(0.8) : accent,
      onMark: light ? colors.textOnBrandPrimary : card,
      ring: colors.textTertiaryMuted,
      ringDisabled: fluxerCssColorMix(colors.textTertiaryMuted, row, 0.5),
      meta: light ? colors.textPrimaryMuted : colors.textTertiary,
      count: light ? colors.textSecondary : colors.textPrimaryMuted,
      quietPercent: light ? colors.textSecondary : colors.textPrimaryMuted,
      trophy: colors.textSecondary,
    );
  }

  final Color card;
  final Color row;
  final Color rowHover;
  final Color rowPressed;
  final Color bar;
  final Color winnerBar;
  final Color selected;
  final Color selectedHover;
  final Color mine;
  final Color mineBar;
  final Color selectedBorder;
  final Color mark;
  final Color onMark;
  final Color ring;
  final Color ringDisabled;
  final Color meta;
  final Color count;
  final Color quietPercent;
  final Color trophy;
}
