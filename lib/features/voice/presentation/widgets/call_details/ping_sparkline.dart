import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class CallPingSparkline extends StatelessWidget {
  const CallPingSparkline({
    required this.history,
    required this.color,
    super.key,
  });

  static const double _kHeight = 47;

  final List<int> history;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      image: true,
      label: l10n.voiceStatsPingGraph,
      value: history.isEmpty
          ? null
          : l10n.voiceConnectionLatencyMs(history.last),
      child: CustomPaint(
        size: const Size(double.infinity, _kHeight),
        painter: _SparklinePainter(
          history: history,
          color: color,
          base: context.colors.backgroundModifierAccent,
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  const _SparklinePainter({
    required this.history,
    required this.color,
    required this.base,
  });

  static const int _kSamples = 60;
  static const double _kInset = 3;
  static const double _kLineWidth = 1.75;
  static const double _kFill = 0.16;
  static const int _kMinScale = 100;
  static const int _kScaleStep = 50;
  static const int _kHeadroom = 10;

  final List<int> history;
  final Color color;
  final Color base;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(
      Offset(0, size.height - 0.5),
      Offset(size.width, size.height - 0.5),
      Paint()..color = base,
    );
    final List<int> samples = history.sublist(
      math.max(0, history.length - _kSamples),
    );
    if (samples.length < 2) {
      return;
    }
    final int scale = math.max(
      _kMinScale,
      ((samples.reduce(math.max) + _kHeadroom) / _kScaleStep).ceil() *
          _kScaleStep,
    );
    final double usable = size.height - _kInset * 2;
    final int empty = _kSamples - samples.length;
    final List<Offset> points = <Offset>[
      for (final (int index, int sample) in samples.indexed)
        Offset(
          (empty + index) / (_kSamples - 1) * size.width,
          _kInset + usable * (1 - sample / scale),
        ),
    ];
    canvas
      ..drawPath(
        Path()..addPolygon(<Offset>[
          Offset(points.first.dx, size.height),
          ...points,
          Offset(points.last.dx, size.height),
        ], true),
        Paint()..color = fluxerCssColorMix(color, Colors.transparent, _kFill),
      )
      ..drawPath(
        Path()..addPolygon(points, false),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = _kLineWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_SparklinePainter oldDelegate) =>
      oldDelegate.history != history ||
      oldDelegate.color != color ||
      oldDelegate.base != base;
}
