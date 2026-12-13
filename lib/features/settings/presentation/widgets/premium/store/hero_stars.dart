import 'dart:ui' as ui;

import 'package:fluxer_app/material_ui.dart';

enum _StarKind { spark, dot, plus, ring }

class _Star {
  const _Star(
    this.kind,
    this.x,
    this.y,
    this.size, {
    this.opacity = 1,
    this.stroke = 0,
  });

  final _StarKind kind;
  final double x;
  final double y;
  final double size;
  final double opacity;
  final double stroke;
}

const List<_Star> _kStars = [
  _Star(_StarKind.spark, 118, 128, 1.08),
  _Star(_StarKind.dot, 262, 404, 5.4, opacity: 0.7),
  _Star(_StarKind.plus, 236, 250, 0.6, opacity: 0.6),
  _Star(_StarKind.ring, 386, 72, 12.15, opacity: 0.55, stroke: 4.86),
  _Star(_StarKind.spark, 468, 452, 0.6075, opacity: 0.85),
  _Star(_StarKind.dot, 556, 214, 4.05, opacity: 0.6),
  _Star(_StarKind.plus, 690, 520, 0.525, opacity: 0.5),
  _Star(_StarKind.spark, 742, 58, 0.4725, opacity: 0.75),
  _Star(_StarKind.ring, 700, 300, 9.45, opacity: 0.45, stroke: 3.78),
  _Star(_StarKind.dot, 846, 168, 4.73, opacity: 0.65),
  _Star(_StarKind.spark, 1150, 112, 0.81, opacity: 0.95),
  _Star(_StarKind.plus, 1188, 438, 0.675, opacity: 0.6),
  _Star(_StarKind.dot, 1296, 46, 3.38, opacity: 0.55),
  _Star(_StarKind.ring, 1352, 300, 14.85, opacity: 0.55, stroke: 5.94),
  _Star(_StarKind.spark, 1478, 500, 0.4725, opacity: 0.75),
  _Star(_StarKind.plus, 1530, 150, 0.487778, opacity: 0.5),
  _Star(_StarKind.dot, 40, 340, 4.05, opacity: 0.55),
  _Star(_StarKind.spark, 1760, 340, 0.675, opacity: 0.85),
  _Star(_StarKind.ring, 1900, 80, 10.8, opacity: 0.5, stroke: 4.32),
  _Star(_StarKind.plus, 1640, 520, 0.525, opacity: 0.5),
  _Star(_StarKind.dot, 1980, 470, 4.05, opacity: 0.6),
];

class PremiumStoreHeroStars extends StatelessWidget {
  const PremiumStoreHeroStars({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: RepaintBoundary(
          child: CustomPaint(painter: _StarsPainter(color)),
        ),
      ),
    );
  }
}

class _StarsPainter extends CustomPainter {
  const _StarsPainter(this.color);

  final Color color;

  static const double _kTileWidth = 2000;
  static const double _kTileHeight = 560;
  static const double _kLayerOpacity = 0.6;

  static final Path _spark = Path()
    ..moveTo(0, -20)
    ..cubicTo(1.5, -8, 8, -1.5, 20, 0)
    ..cubicTo(8, 1.5, 1.5, 8, 0, 20)
    ..cubicTo(-1.5, 8, -8, 1.5, -20, 0)
    ..cubicTo(-8, -1.5, -1.5, -8, 0, -20)
    ..close();

  static final Path _plus = Path()
    ..moveTo(-4, -18)
    ..relativeLineTo(8, 0)
    ..relativeLineTo(0, 14)
    ..relativeLineTo(14, 0)
    ..relativeLineTo(0, 8)
    ..lineTo(4, 4)
    ..relativeLineTo(0, 14)
    ..relativeLineTo(-8, 0)
    ..lineTo(-4, 4)
    ..relativeLineTo(-14, 0)
    ..relativeLineTo(0, -8)
    ..relativeLineTo(14, 0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }
    final Rect bounds = Offset.zero & size;
    canvas.saveLayer(bounds, Paint());
    final double origin = (size.width - _kTileWidth) / 2;
    double start = origin;
    while (start > 0) {
      start -= _kTileWidth;
    }
    for (double tileY = 0; tileY < size.height; tileY += _kTileHeight) {
      for (double tileX = start; tileX < size.width; tileX += _kTileWidth) {
        _paintTile(canvas, Offset(tileX, tileY));
      }
    }
    final double centre = size.width <= 640 ? 0.8 : 0.4;
    final double mid = size.width / 2;
    double stop(double x) => (x / size.width).clamp(0.0, 1.0);
    const Color full = Color(0xFF000000);
    final Color faded = Color.fromRGBO(0, 0, 0, centre);
    canvas
      ..drawRect(
        bounds,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = ui.Gradient.linear(
            Offset.zero,
            Offset(size.width, 0),
            [full, full, faded, faded, full, full],
            [
              0,
              stop(mid - 576),
              stop(mid - 320),
              stop(mid + 320),
              stop(mid + 576),
              1,
            ],
          ),
      )
      ..restore();
  }

  void _paintTile(Canvas canvas, Offset tile) {
    for (final _Star star in _kStars) {
      final Color color = this.color.withValues(
        alpha: _kLayerOpacity * star.opacity,
      );
      final Offset centre = tile + Offset(star.x, star.y);
      switch (star.kind) {
        case _StarKind.dot:
          canvas.drawCircle(centre, star.size, Paint()..color = color);
        case _StarKind.ring:
          canvas.drawCircle(
            centre,
            star.size,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = star.stroke,
          );
        case _StarKind.spark || _StarKind.plus:
          canvas
            ..save()
            ..translate(centre.dx, centre.dy)
            ..scale(star.size)
            ..drawPath(
              star.kind == _StarKind.spark ? _spark : _plus,
              Paint()..color = color,
            )
            ..restore();
      }
    }
  }

  @override
  bool shouldRepaint(_StarsPainter oldDelegate) => oldDelegate.color != color;
}
