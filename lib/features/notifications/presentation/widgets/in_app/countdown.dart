import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class InAppNotificationCountdown extends StatelessWidget {
  const InAppNotificationCountdown({
    required this.progress,
    required this.child,
    super.key,
  });

  static const double _kStrokeWidth = 2;

  final Animation<double>? progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Animation<double>? progress = this.progress;
    return Stack(
      children: <Widget>[
        Padding(padding: const EdgeInsets.all(_kStrokeWidth), child: child),
        if (progress != null)
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _RingPainter(
                    progress: progress,
                    color: colors.brandPrimary,
                    trackColor: colors.backgroundModifierAccent,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
  }) : super(repaint: progress);

  static const double _kStart = -math.pi / 2;

  final Animation<double> progress;
  final Color color;
  final Color trackColor;

  late final Paint _trackPaint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = InAppNotificationCountdown._kStrokeWidth
    ..color = trackColor;
  late final Paint _arcPaint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = InAppNotificationCountdown._kStrokeWidth
    ..strokeCap = StrokeCap.round
    ..color = color;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = (Offset.zero & size).deflate(
      InAppNotificationCountdown._kStrokeWidth / 2,
    );
    canvas.drawOval(rect, _trackPaint);
    final double remaining = (1 - progress.value).clamp(0, 1);
    if (remaining > 0) {
      canvas.drawArc(rect, _kStart, 2 * math.pi * remaining, false, _arcPaint);
    }
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.trackColor != trackColor;
}
