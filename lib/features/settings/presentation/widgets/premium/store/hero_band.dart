import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_stars.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreHeroBand extends StatelessWidget {
  const PremiumStoreHeroBand({
    required this.heroArtAsset,
    required this.title,
    this.lead,
    this.below,
    this.summary,
    super.key,
  });

  final String heroArtAsset;
  final String title;
  final String? lead;
  final Widget? below;
  final Widget? summary;

  static double waveHeightFor(double width) => (width * 0.04).clamp(24, 56);

  @override
  Widget build(BuildContext context) {
    final PremiumPagePalette palette = PremiumStorePageScope.paletteOf(context);
    final Brightness brightness = Theme.of(context).brightness;
    final double viewportHeight = PremiumStorePageScope.sizeOf(context).height;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double gutter = PremiumStorePageScope.gutterFor(width);
        final double wave = waveHeightFor(width);
        final bool tiny = width <= 256;
        final bool compact = width <= 352;
        final double topPadding = tiny
            ? 36
            : compact
            ? 40
            : (viewportHeight * 0.06).clamp(44, 80);
        final double atomWidth = tiny
            ? 56
            : compact
            ? (viewportHeight * 0.14).clamp(0, 72)
            : (viewportHeight * 0.16).clamp(0, width >= 768 ? 112 : 88);
        final double displaySize = tiny
            ? 26
            : compact
            ? 32
            : (24 + width * 0.024).clamp(34, 52);
        final double gap = compact ? 10 : 14;
        final bool tallScript = _usesTallScript(context);

        return Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      palette.bandTop(brightness),
                      palette.bandBottom(brightness),
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: PremiumStoreHeroStars(color: palette.bandStars),
            ),
            Container(
              width: width,
              padding: EdgeInsets.fromLTRB(
                gutter,
                topPadding,
                gutter,
                PremiumStorePanelFrame.kOverlap + wave + 20,
              ),
              child: Column(
                children: [
                  Image.asset(
                    heroArtAsset,
                    width: atomWidth,
                    fit: BoxFit.contain,
                    excludeFromSemantics: true,
                  ),
                  SizedBox(height: gap),
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: context.textStyles.display.copyWith(
                        fontSize: displaySize,
                        fontWeight: FontWeight.w700,
                        height: tallScript ? 1.3 : 1.05,
                        letterSpacing: tallScript ? 0 : displaySize * -0.02,
                        color: palette.bandInk,
                      ),
                    ),
                  ),
                  if (lead != null) ...[
                    SizedBox(height: gap),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 576),
                      child: Text(
                        lead!,
                        textAlign: TextAlign.center,
                        style: context.textStyles.display.copyWith(
                          fontSize: compact ? 16 : 17,
                          height: 1.55,
                          color: palette.bandInkMuted,
                        ),
                      ),
                    ),
                  ],
                  if (below != null) ...[SizedBox(height: gap), below!],
                  if (summary != null) ...[
                    SizedBox(height: gap + 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: PremiumStorePanelFrame.kWidth,
                      ),
                      child: summary,
                    ),
                  ],
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: wave,
              child: CustomPaint(
                painter: _WavePainter(color: context.colors.backgroundPrimary),
              ),
            ),
          ],
        );
      },
    );
  }

  static bool _usesTallScript(BuildContext context) {
    final Locale locale = Localizations.localeOf(context);
    return const {
      'th',
      'hi',
      'bn',
      'vi',
      'ja',
      'ko',
      'zh',
    }.contains(locale.languageCode);
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width / 1200;
    final double h = size.height / 60;
    final Path wave = Path()
      ..moveTo(0, 60 * h)
      ..lineTo(0, 30 * h)
      ..cubicTo(100 * w, 6 * h, 200 * w, 6 * h, 300 * w, 24 * h)
      ..cubicTo(400 * w, 42 * h, 500 * w, 52 * h, 600 * w, 36 * h)
      ..cubicTo(700 * w, 20 * h, 800 * w, 0, 900 * w, 8 * h)
      ..cubicTo(1000 * w, 16 * h, 1100 * w, 40 * h, 1200 * w, 30 * h)
      ..lineTo(1200 * w, 60 * h)
      ..close();
    canvas.drawPath(wave, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) => oldDelegate.color != color;
}
