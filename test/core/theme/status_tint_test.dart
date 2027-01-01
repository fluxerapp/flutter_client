import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';

double _contrast(Color a, Color b) {
  final double first = a.computeLuminance() + 0.05;
  final double second = b.computeLuminance() + 0.05;
  return first > second ? first / second : second / first;
}

void main() {
  final Map<String, FluxerColorTheme> themes = <String, FluxerColorTheme>{
    'dark': buildDarkColorTheme(),
    'coal': buildCoalColorTheme(),
    'light': buildLightColorTheme(),
  };
  for (final MapEntry<String, FluxerColorTheme> entry in themes.entries) {
    final FluxerColorTheme colors = entry.value;
    final Color sheet = colors.backgroundSecondaryAlt;

    test('danger tint stays readable in the ${entry.key} theme', () {
      final Color fill = Color.alphaBlend(colors.dangerTintFill, sheet);
      expect(
        _contrast(colors.dangerTintForeground, fill),
        greaterThanOrEqualTo(3),
      );
      expect(_contrast(colors.textPrimary, fill), greaterThanOrEqualTo(4.5));
    });

    test('online tint stays readable in the ${entry.key} theme', () {
      final Color fill = Color.alphaBlend(colors.onlineTintFill, sheet);
      expect(
        _contrast(colors.onlineTintForeground, fill),
        greaterThanOrEqualTo(3),
      );
      expect(
        _contrast(colors.onlineTintForeground, sheet),
        greaterThanOrEqualTo(4.5),
      );
    });
  }
}
