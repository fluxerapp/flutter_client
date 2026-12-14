import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/poll_colors.dart';
import 'package:fluxer_app/material_ui.dart';

class SelfAssignableRoleColors {
  const SelfAssignableRoleColors({
    required this.card,
    required this.row,
    required this.rowHover,
    required this.rowPressed,
    required this.selected,
    required this.selectedHover,
    required this.selectedBorder,
    required this.meta,
    required this.outline,
    required this.ring,
  });

  factory SelfAssignableRoleColors.of(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final bool light = Theme.of(context).brightness == Brightness.light;
    final PollColors poll = PollColors.resolve(
      colors,
      brightness: Theme.of(context).brightness,
    );
    return SelfAssignableRoleColors(
      card: poll.card,
      row: poll.row,
      rowHover: poll.rowHover,
      rowPressed: poll.rowPressed,
      selected: poll.selected,
      selectedHover: poll.selectedHover,
      selectedBorder: poll.selectedBorder,
      meta: poll.meta,
      outline: fluxerCssColorMix(
        colors.textPrimary,
        poll.card,
        light ? 0.14 : 0.1,
      ),
      ring: poll.ring,
    );
  }

  final Color card;
  final Color row;
  final Color rowHover;
  final Color rowPressed;
  final Color selected;
  final Color selectedHover;
  final Color selectedBorder;
  final Color meta;
  final Color outline;
  final Color ring;
}
