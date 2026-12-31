import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/material_ui.dart';

Color connectionToneColor(
  BuildContext context,
  ConnectionTone tone, {
  double alertWeight = 0.85,
}) {
  final FluxerColorTheme colors = context.colors;
  final Color weak = fluxerCssColorMix(
    colors.statusDanger,
    colors.statusWarning,
    0.5,
  );
  if (Theme.of(context).brightness == Brightness.light) {
    final (Color color, double weight) = switch (tone) {
      ConnectionTone.good => (colors.statusOnline, 0.7),
      ConnectionTone.fair ||
      ConnectionTone.pending => (colors.statusIdle, 0.58),
      ConnectionTone.weak => (weak, 0.66),
      ConnectionTone.poor ||
      ConnectionTone.failed => (colors.statusDanger, 0.8),
    };
    return fluxerCssColorMix(color, Colors.black, weight);
  }
  return switch (tone) {
    ConnectionTone.good => colors.statusOnline,
    ConnectionTone.fair || ConnectionTone.pending => colors.statusIdle,
    ConnectionTone.weak => weak,
    ConnectionTone.poor || ConnectionTone.failed => fluxerCssColorMix(
      colors.statusDanger,
      Colors.white,
      alertWeight,
    ),
  };
}
