import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/utils/connection/ping_scale.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class CallPingGraph extends StatelessWidget {
  const CallPingGraph({required this.history, super.key});

  static const double _kHeight = 104;
  static const double _kPlotMargin = 8;
  static const double _kAxisGap = 8;

  final List<int> history;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final TextStyle axisStyle = context.textStyles.smallText.copyWith(
      fontSize: 11,
      height: 16 / 11,
      fontWeight: FontWeight.w400,
      color: colors.textTertiary,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    if (history.isEmpty) {
      return SizedBox(
        height: _kHeight,
        child: Center(
          child: Text(
            l10n.voiceStatsPingGraphEmpty,
            style: axisStyle.copyWith(fontSize: 12),
          ),
        ),
      );
    }
    final List<int> samples = history.sublist(
      math.max(0, history.length - kPingGraphSamples),
    );
    final int scale = pingScale(samples);
    return Semantics(
      image: true,
      label: l10n.voiceStatsPingGraph,
      value: l10n.voiceConnectionLatencyMs(samples.last),
      excludeSemantics: true,
      child: SizedBox(
        height: _kHeight,
        child: Row(
          textDirection: TextDirection.ltr,
          spacing: _kAxisGap,
          children: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                for (final int mark in <int>[scale, scale ~/ 2, 0])
                  Text('$mark', style: axisStyle),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: _kPlotMargin),
                child: CustomPaint(
                  size: Size.infinite,
                  painter: _PingPainter(
                    samples: samples,
                    scale: scale,
                    line: colors.statusOnline,
                    grid: colors.backgroundModifierAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PingPainter extends CustomPainter {
  const _PingPainter({
    required this.samples,
    required this.scale,
    required this.line,
    required this.grid,
  });

  static const double _kLineWidth = 2;
  static const double _kDotRadius = 3;

  final List<int> samples;
  final int scale;
  final Color line;
  final Color grid;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()..color = grid;
    for (final double y in <double>[0, size.height / 2, size.height]) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    final double plot = size.width - _kDotRadius;
    final double step = plot / (kPingGraphSamples - 1);
    final int empty = kPingGraphSamples - samples.length;
    final List<Offset> points = <Offset>[
      for (final (int index, int sample) in samples.indexed)
        Offset(
          (empty + index) * step,
          size.height * (1 - math.min(sample / scale, 1)),
        ),
    ];
    if (points.length > 1) {
      canvas.drawPath(
        Path()..addPolygon(points, false),
        Paint()
          ..color = line
          ..style = PaintingStyle.stroke
          ..strokeWidth = _kLineWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
    canvas.drawCircle(points.last, _kDotRadius, Paint()..color = line);
  }

  @override
  bool shouldRepaint(_PingPainter oldDelegate) =>
      oldDelegate.samples != samples ||
      oldDelegate.scale != scale ||
      oldDelegate.line != line ||
      oldDelegate.grid != grid;
}
