import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/custom_theme_css.dart';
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
  const Map<String, String> customThemes = <String, String>{
    'neon':
        '--background-secondary-alt: #0b0220; --status-online: #39ff14; '
        '--status-danger: #ff2079; --text-primary: #f5e9ff;',
    'pastel':
        '--background-secondary-alt: #fff1e6; --status-online: #2e9e6b; '
        '--status-danger: #c2455a; --text-primary: #3b2a2a;',
  };
  for (final MapEntry<String, String> entry in customThemes.entries) {
    themes[entry.key] = applyCustomThemeCss(
      buildDarkColorTheme(),
      css: ':root { ${entry.value} }',
      saturationFactor: 1,
    );
  }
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
