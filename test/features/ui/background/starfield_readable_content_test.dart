import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/background/starfield_readable_content.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/pump_fluxer_app.dart';

const Color _brightestStar = Color(0xFF9B96A5);
const double _minimumContrast = 4.5;

double _contrast(Color text, Color background) {
  final double a = text.computeLuminance();
  final double b = background.computeLuminance();
  return a > b ? (a + 0.05) / (b + 0.05) : (b + 0.05) / (a + 0.05);
}

Future<Color> _centerPixel(WidgetTester tester, GlobalKey key) async {
  final Color? color = await tester.runAsync(() async {
    final RenderRepaintBoundary boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final ui.Image image = await boundary.toImage();
    final ByteData bytes = (await image.toByteData())!;
    final int offset =
        ((image.height ~/ 2) * image.width + image.width ~/ 2) * 4;
    image.dispose();
    return Color.fromARGB(
      255,
      bytes.getUint8(offset),
      bytes.getUint8(offset + 1),
      bytes.getUint8(offset + 2),
    );
  });
  return color!;
}

void main() {
  for (final (String name, FluxerColorTheme theme) in [
    ('dark', buildDarkColorTheme()),
    ('coal', buildCoalColorTheme()),
  ]) {
    testWidgets('keeps $name text readable over a star', (tester) async {
      late FluxerColorTheme colors;
      late Color inputError;
      final GlobalKey boundaryKey = GlobalKey();
      await tester.pumpWidget(
        pumpFluxerApp(
          theme: cachedFluxerTheme(colorTheme: theme),
          child: RepaintBoundary(
            key: boundaryKey,
            child: ColoredBox(
              color: _brightestStar,
              child: StarfieldReadableContent(
                child: Builder(
                  builder: (BuildContext context) {
                    colors = context.colors;
                    inputError = Theme.of(
                      context,
                    ).inputDecorationTheme.errorStyle!.color!;
                    return const SizedBox.expand();
                  },
                ),
              ),
            ),
          ),
        ),
      );

      final Color dimmedStar = await _centerPixel(tester, boundaryKey);

      for (final Color color in [
        colors.textPrimary,
        colors.textSecondary,
        colors.textPrimaryMuted,
        colors.textTertiary,
        colors.textLink,
        colors.textDanger,
        inputError,
      ]) {
        expect(
          _contrast(color, dimmedStar),
          greaterThanOrEqualTo(_minimumContrast),
        );
      }
      expect(colors.backgroundTertiary, theme.backgroundTertiary);
      expect(colors.statusDanger, theme.statusDanger);
    });
  }
}
