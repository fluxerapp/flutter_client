import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceStageBadgeArt extends StatelessWidget {
  const VoiceStageBadgeArt({
    required this.icon,
    this.arrowUp = false,
    super.key,
  });

  final IconData icon;
  final bool arrowUp;

  static const double _kHeight = 144;
  static const double _kBadgeSize = 80;
  static const double _kRingWidth = 8;
  static const double _kRingAlpha = 0.24;
  static const double _kIconSize = 40;
  static const double _kArrowSize = 22;
  static const double _kArrowBottom = -4;
  static const double _kArrowEnd = -10;
  static const double _kFillMix = 0.76;
  static const double _kDarkMix = 0.35;
  static const double _kLightMix = 0.22;
  static const Color _kBlack = Color(0xFF000000);
  static const Color _kWhite = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color online = context.colors.statusOnline;
    final Color fill = fluxerCssColorMix(online, _kBlack, _kFillMix);
    final double mix = light ? _kLightMix : _kDarkMix;
    final Color base = light
        ? context.colors.backgroundPrimary
        : context.colors.backgroundSecondary;
    return ExcludeSemantics(
      child: CustomPaint(
        painter: _BadgeBandPainter(
          from: fluxerCssColorMix(online, base, mix),
          to: fluxerCssColorMix(fill, base, mix),
        ),
        child: SizedBox(
          height: _kHeight,
          width: double.infinity,
          child: Center(
            child: Container(
              width: _kBadgeSize,
              height: _kBadgeSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: fill,
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: fill.withValues(alpha: _kRingAlpha),
                    spreadRadius: _kRingWidth,
                  ),
                ],
              ),
              child: SizedBox.square(
                dimension: _kIconSize,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    Icon(icon, size: _kIconSize, color: _kWhite),
                    if (arrowUp)
                      const PositionedDirectional(
                        bottom: _kArrowBottom,
                        end: _kArrowEnd,
                        child: Icon(
                          PhosphorIconsBold.arrowUp,
                          size: _kArrowSize,
                          color: _kWhite,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BadgeBandPainter extends CustomPainter {
  const _BadgeBandPainter({required this.from, required this.to});

  final Color from;
  final Color to;

  static const double _kAngle = 160;

  @override
  void paint(Canvas canvas, Size size) {
    const double radians = _kAngle * math.pi / 180;
    final Offset direction = Offset(math.sin(radians), -math.cos(radians));
    final double length =
        (size.width * math.sin(radians)).abs() +
        (size.height * math.cos(radians)).abs();
    final Offset center = size.center(Offset.zero);
    final Offset half = direction * (length / 2);
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.linear(center - half, center + half, <Color>[
          from,
          to,
        ]),
    );
  }

  @override
  bool shouldRepaint(_BadgeBandPainter oldDelegate) =>
      oldDelegate.from != from || oldDelegate.to != to;
}
