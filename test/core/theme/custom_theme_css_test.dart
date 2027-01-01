import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/css_color_parser.dart';
import 'package:fluxer_app/core/theme/custom_theme_css.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/core/theme/variable_resolution.dart';
import 'package:fluxer_app/material_ui.dart';

void main() {
  group('custom_theme_css', () {
    test('extractThemeVariableOverrides parses css variables', () {
      const css =
          ':root { --background-primary: #112233; --text-primary: rgb(1, 2, 3); }';
      final overrides = extractThemeVariableOverrides(css);
      expect(overrides['--background-primary'], '#112233');
      expect(overrides['--text-primary'], 'rgb(1, 2, 3)');
    });

    test('parseCssColor handles hex and hsl with saturation factor', () {
      expect(
        parseCssColor('#AABBCC', saturationFactor: 1)?.toARGB32(),
        0xFFAABBCC,
      );
      final Color? hslColor = parseCssColor(
        'hsl(210, calc(100% * var(--saturation-factor)), 45%)',
        saturationFactor: 0.5,
      );
      expect(hslColor, isNotNull);
    });

    test('applyCustomThemeCss mirrors brand primary to linked tokens', () {
      const css = ':root { --brand-primary: #ff5500; }';
      final base = buildDarkColorTheme();
      final themed = applyCustomThemeCss(base, css: css, saturationFactor: 1);
      expect(themed.brandPrimary, const Color(0xFFFF5500));
      expect(themed.accentPrimary, const Color(0xFFFF5500));
      expect(themed.serverIconActive, const Color(0xFFFF5500));
      expect(themed.brandPrimaryLight, isNot(const Color(0xFFFF5500)));
    });

    test(
      'applyCustomThemeCss resolves var() references in override values',
      () {
        const css = '''
:root {
  --brand-primary: #ff5500;
  --accent-primary: var(--brand-primary);
}
''';
        final base = buildDarkColorTheme();
        final themed = applyCustomThemeCss(base, css: css, saturationFactor: 1);
        expect(themed.brandPrimary, const Color(0xFFFF5500));
        expect(themed.accentPrimary, const Color(0xFFFF5500));
      },
    );

    test('applyCustomThemeCss propagates text link aliases', () {
      const css = ':root { --text-link: #00aabb; }';
      final base = buildDarkColorTheme();
      final themed = applyCustomThemeCss(base, css: css, saturationFactor: 1);
      expect(themed.textLink, const Color(0xFF00AABB));
      expect(themed.accentInfo, const Color(0xFF00AABB));
      expect(themed.markupMentionText, const Color(0xFF00AABB));
    });

    test('parseCssColor resolves hsl calc saturation expressions', () {
      final Color? color = parseCssColor(
        'hsl(242, calc(70% * var(--saturation-factor)), 55%)',
        saturationFactor: 0.5,
      );
      expect(color, isNotNull);
    });

    test('parseCssColor keeps alpha in every supported notation', () {
      const Map<String, int> cases = <String, int>{
        '#abcd': 0xDDAABBCC,
        '#AABBCC80': 0x80AABBCC,
        'rgba(255, 255, 255, 0.08)': 0x14FFFFFF,
        'rgb(255, 255, 255, 8%)': 0x14FFFFFF,
        'rgb(255 255 255 / 0.08)': 0x14FFFFFF,
        'rgba(255 255 255 / 8%)': 0x14FFFFFF,
        'rgb(255 255 255/.5)': 0x80FFFFFF,
        'hsla(0, 100%, 50%, 0.5)': 0x80FF0000,
        'hsl(0, 100%, 50%, 50%)': 0x80FF0000,
        'hsl(0 100% 50% / 0.5)': 0x80FF0000,
        'hsla(0 calc(100% * var(--saturation-factor)) 50% / 50%)': 0x80FF0000,
        'color(srgb 1 0 0 / 0.5)': 0x80FF0000,
        'color(srgb 100% 0% 0% / 50%)': 0x80FF0000,
        'rgba(1, 2, 3, 0.5) !important': 0x80010203,
        'rgba(1, 2, 3, 0)': 0x00010203,
      };
      for (final MapEntry<String, int> entry in cases.entries) {
        expect(
          parseCssColor(entry.key, saturationFactor: 1)?.toARGB32(),
          entry.value,
          reason: entry.key,
        );
      }
    });

    test('parseCssColor stays opaque without alpha and clamps the range', () {
      const Map<String, int> cases = <String, int>{
        '#abc': 0xFFAABBCC,
        '#aabbccff': 0xFFAABBCC,
        'rgb(1, 2, 3)': 0xFF010203,
        'rgb(1 2 3)': 0xFF010203,
        'hsl(0 100% 50%)': 0xFFFF0000,
        'color(srgb 1 0 0)': 0xFFFF0000,
        'rgb(1 2 3 / 2)': 0xFF010203,
        'rgb(1 2 3 / 150%)': 0xFF010203,
        'rgb(1 2 3 / -1)': 0x00010203,
      };
      for (final MapEntry<String, int> entry in cases.entries) {
        expect(
          parseCssColor(entry.key, saturationFactor: 1)?.toARGB32(),
          entry.value,
          reason: entry.key,
        );
      }
    });

    test('parseCssColor rejects malformed alpha', () {
      for (final String value in <String>[
        'rgba(1, 2, 3, nope)',
        'rgb(1 2 3 / NaN)',
        'hsl(0 100% 50% /)',
        'color(srgb 1 0 0 / x%)',
      ]) {
        expect(
          parseCssColor(value, saturationFactor: 1),
          isNull,
          reason: value,
        );
      }
    });

    test('applyCustomThemeCss keeps translucent fills and their aliases', () {
      final themed = applyCustomThemeCss(
        buildDarkColorTheme(),
        css: ':root { --background-tertiary: rgba(255, 255, 255, 0.08); }',
        saturationFactor: 1,
      );
      expect(themed.backgroundTertiary, const Color(0x14FFFFFF));
      expect(themed.bgTableHeader, const Color(0x14FFFFFF));
    });

    test('var() keeps the alpha of overrides and base theme colors', () {
      const css = '''
:root {
  --background-primary: rgba(255, 255, 255, 0.08);
  --background-tertiary: var(--button-secondary-fill);
  --background-modifier-hover: var(--background-primary);
}
''';
      final base = buildDarkColorTheme();
      final themed = applyCustomThemeCss(base, css: css, saturationFactor: 1);
      expect(base.buttonSecondaryFill.a, lessThan(1));
      expect(
        themed.backgroundTertiary.toARGB32(),
        base.buttonSecondaryFill.toARGB32(),
      );
      expect(themed.backgroundModifierHover, const Color(0x14FFFFFF));
    });

    test('themeColorToCssHex writes alpha only for translucent colors', () {
      expect(themeColorToCssHex(const Color(0x1AFFFFFF)), '#ffffff1a');
      expect(themeColorToCssHex(const Color(0x00010203)), '#01020300');
      expect(themeColorToCssHex(const Color(0xFF010203)), '#010203');
    });

    test('translucent page and panel surfaces blend to solid colors', () {
      const Color tint = Color(0x14FFFFFF);
      const css = '''
:root {
  --background-primary: rgba(255, 255, 255, 0.08);
  --background-secondary: rgba(255, 255, 255, 0.08);
  --background-secondary-alt: rgba(255, 255, 255, 0.08);
  --background-floating: rgba(255, 255, 255, 0.08);
  --chat-background: rgba(255, 255, 255, 0.08);
  --background-textarea: rgba(255, 255, 255, 0.08);
}
''';
      for (final base in <FluxerColorTheme>[
        buildDarkColorTheme(),
        buildDarkLegacyColorTheme(),
        buildCoalColorTheme(),
        buildLightColorTheme(),
      ]) {
        expect(base.backgroundPrimary.a, 1);
        expect(base.chatBackground.a, 1);
        final themed = applyCustomThemeCss(base, css: css, saturationFactor: 1);
        final Color page = Color.alphaBlend(tint, base.backgroundPrimary);
        final Color panel = Color.alphaBlend(tint, page);
        expect(themed.backgroundPrimary, page);
        expect(themed.backgroundSecondary, panel);
        expect(themed.backgroundSecondaryAlt, panel);
        expect(themed.backgroundFloating, panel);
        expect(themed.chatBackground, panel);
        expect(themed.backgroundTextarea, Color.alphaBlend(tint, panel));
        expect(themed.backgroundTextarea.a, 1);
      }
    });

    test('opaque surface overrides are applied unchanged', () {
      const css = '''
:root {
  --background-primary: #112233;
  --background-secondary: #223344;
  --background-textarea: #334455;
}
''';
      final themed = applyCustomThemeCss(
        buildDarkColorTheme(),
        css: css,
        saturationFactor: 1,
      );
      expect(themed.backgroundPrimary, const Color(0xFF112233));
      expect(themed.backgroundSecondary, const Color(0xFF223344));
      expect(themed.backgroundTextarea, const Color(0xFF334455));
    });

    test('normalizeCustomThemeCss treats blank values as null', () {
      expect(normalizeCustomThemeCss('   '), isNull);
      expect(normalizeCustomThemeCss(':root { }'), isNotNull);
    });

    test(
      'applyCustomThemeCss applies mode scope over root for active mode',
      () {
        const css = '''
.theme-coal { --brand-primary: #010203; }
:root { --brand-primary: #007fff; }
''';
        final base = buildCoalColorTheme();
        final themed = applyCustomThemeCss(
          base,
          css: css,
          saturationFactor: 1,
          mode: FluxerThemeMode.coal,
        );
        expect(themed.brandPrimary, const Color(0xFF010203));
      },
    );

    test(
      'applyCustomThemeCss applies .theme-dark override over :root on dark mode',
      () {
        const css = '''
:root { --brand-primary: #007fff; }
.theme-dark { --brand-primary: #ff5500; }
''';
        final base = buildDarkColorTheme();
        final themed = applyCustomThemeCss(
          base,
          css: css,
          saturationFactor: 1,
          mode: FluxerThemeMode.dark,
        );
        expect(themed.brandPrimary, const Color(0xFFFF5500));
      },
    );

    test('coal spoiler overlay uses a light fill on AMOLED black', () {
      final coal = buildCoalColorTheme();
      expect(coal.spoilerBackground, const Color(0x14FFFFFF));
      expect(coal.spoilerOverlayHoverColor, const Color(0x24FFFFFF));
    });

    test(
      'applyCustomThemeCss applies .theme-dark_legacy only in legacy mode',
      () {
        const css = '''
.theme-dark_legacy { --brand-primary: #112233; }
.theme-dark { --brand-primary: #445566; }
''';
        final legacy = applyCustomThemeCss(
          buildDarkLegacyColorTheme(),
          css: css,
          saturationFactor: 1,
          mode: FluxerThemeMode.darkLegacy,
        );
        final dark = applyCustomThemeCss(
          buildDarkColorTheme(),
          css: css,
          saturationFactor: 1,
          mode: FluxerThemeMode.dark,
        );
        expect(legacy.brandPrimary, const Color(0xFF112233));
        expect(dark.brandPrimary, const Color(0xFF445566));
      },
    );

    test('clampSaturationFactor clamps to 0..1', () {
      expect(clampSaturationFactor(-1), 0);
      expect(clampSaturationFactor(2), 1);
      expect(clampSaturationFactor(0.75), 0.75);
    });
  });
}
