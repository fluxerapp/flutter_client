import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/selection.dart';
import 'package:fluxer_app/features/soundboard/utils/seconds_label.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

typedef _Move = SoundSelection Function(SoundSelection from, Duration by);

class SoundTrimWaveform extends StatefulWidget {
  static const int kBins = 600;
  static const double _kHeight = 96;
  static const double _kRadius = 8;
  static const double _kRegionOpacity = 0.12;
  static const double _kRegionEdge = 2;
  static const double _kPlayheadWidth = 2;
  static const double _kHandleWidth = 14;
  static const double _kTouchWidth = 44;

  const SoundTrimWaveform({
    required this.waveform,
    required this.selection,
    required this.playhead,
    required this.onChanged,
    super.key,
  });

  final SoundWaveform waveform;
  final SoundSelection selection;
  final Animation<double> playhead;
  final ValueChanged<SoundSelection> onChanged;

  @override
  State<SoundTrimWaveform> createState() => _SoundTrimWaveformState();
}

class _SoundTrimWaveformState extends State<SoundTrimWaveform> {
  SoundSelection? _dragOrigin;
  double _dragged = 0;
  bool _draggingRegion = false;

  double _fraction(Duration at) =>
      at.inMicroseconds / math.max(1, widget.selection.total.inMicroseconds);

  Widget _draggable({
    required double width,
    required _Move move,
    required Widget child,
    bool region = false,
  }) {
    void end() => setState(() {
      _dragOrigin = null;
      _draggingRegion = false;
    });
    return FluxerGestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onHorizontalDragStart: (DragStartDetails details) => setState(() {
        _dragOrigin = widget.selection;
        _dragged = 0;
        _draggingRegion = region;
      }),
      onHorizontalDragUpdate: (DragUpdateDetails details) {
        final SoundSelection? origin = _dragOrigin;
        if (origin != null) {
          _dragged += details.delta.dx;
          widget.onChanged(move(origin, origin.total * (_dragged / width)));
        }
      },
      onHorizontalDragEnd: (_) => end(),
      onHorizontalDragCancel: end,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    final SoundSelection selection = widget.selection;
    final double hitWidth = usesDesktopPointerUi(context)
        ? SoundTrimWaveform._kHandleWidth
        : SoundTrimWaveform._kTouchWidth;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        height: SoundTrimWaveform._kHeight,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double width = constraints.maxWidth;
            final double start = _fraction(selection.start) * width;
            final double end = _fraction(selection.end) * width;
            Widget handle({
              required double at,
              required String label,
              required Duration Function(SoundSelection from) edge,
              required _Move move,
            }) => Positioned(
              left: at - hitWidth / 2,
              width: hitWidth,
              top: 0,
              bottom: 0,
              child: _draggable(
                width: width,
                move: move,
                child: _TrimHandle(
                  label: label,
                  value: edge(selection),
                  onStep: (Duration by) =>
                      widget.onChanged(move(selection, by)),
                  valueAfter: (Duration by) => edge(move(selection, by)),
                ),
              ),
            );
            return ClipRRect(
              borderRadius: BorderRadius.circular(SoundTrimWaveform._kRadius),
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: _WaveformPainter(
                          waveform: widget.waveform,
                          background: colors.backgroundTertiary,
                          color: colors.textTertiary,
                          pixelRatio: MediaQuery.devicePixelRatioOf(context),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: start,
                    width: math.max(0, end - start),
                    top: 0,
                    bottom: 0,
                    child: MouseRegion(
                      cursor: _draggingRegion
                          ? SystemMouseCursors.grabbing
                          : SystemMouseCursors.grab,
                      child: _draggable(
                        width: width,
                        region: true,
                        move: (SoundSelection from, Duration by) =>
                            from.shift(by),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.textPrimary.withValues(
                              alpha: SoundTrimWaveform._kRegionOpacity,
                            ),
                            border: Border.symmetric(
                              vertical: BorderSide(
                                color: colors.textSecondary,
                                width: SoundTrimWaveform._kRegionEdge,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  handle(
                    at: start,
                    label: l10n.soundboardTrimStart,
                    edge: (SoundSelection from) => from.start,
                    move: (SoundSelection from, Duration by) =>
                        from.moveStart(by),
                  ),
                  handle(
                    at: end,
                    label: l10n.soundboardTrimEnd,
                    edge: (SoundSelection from) => from.end,
                    move: (SoundSelection from, Duration by) =>
                        from.moveEnd(by),
                  ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: AnimatedBuilder(
                        animation: widget.playhead,
                        builder: (BuildContext context, Widget? child) =>
                            widget.playhead.isAnimating
                            ? Align(
                                alignment: Alignment.centerLeft,
                                child: Transform.translate(
                                  offset: Offset(
                                    start +
                                        (end - start) * widget.playhead.value -
                                        SoundTrimWaveform._kPlayheadWidth / 2,
                                    0,
                                  ),
                                  child: child,
                                ),
                              )
                            : const SizedBox.shrink(),
                        child: Container(
                          width: SoundTrimWaveform._kPlayheadWidth,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TrimHandle extends StatefulWidget {
  static const Duration _kStep = Duration(milliseconds: 50);
  static const double _kRadius = 4;
  static const double _kFocusBorder = 2;
  static const Size _kGrip = Size(2, 28);
  static const double _kGripOpacity = 0.85;

  const _TrimHandle({
    required this.label,
    required this.value,
    required this.onStep,
    required this.valueAfter,
  });

  final String label;
  final Duration value;
  final ValueChanged<Duration> onStep;
  final Duration Function(Duration by) valueAfter;

  @override
  State<_TrimHandle> createState() => _TrimHandleState();
}

class _TrimHandleState extends State<_TrimHandle> {
  bool _focused = false;

  void _back() => widget.onStep(-_TrimHandle._kStep);

  void _forward() => widget.onStep(_TrimHandle._kStep);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    String after(Duration by) => soundSecondsLabel(l10n, widget.valueAfter(by));
    return Semantics(
      slider: true,
      label: widget.label,
      value: soundSecondsLabel(l10n, widget.value),
      increasedValue: after(_TrimHandle._kStep),
      decreasedValue: after(-_TrimHandle._kStep),
      onIncrease: _forward,
      onDecrease: _back,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.arrowLeft): _back,
          const SingleActivator(LogicalKeyboardKey.arrowDown): _back,
          const SingleActivator(LogicalKeyboardKey.arrowRight): _forward,
          const SingleActivator(LogicalKeyboardKey.arrowUp): _forward,
        },
        child: FocusableActionDetector(
          mouseCursor: SystemMouseCursors.resizeLeftRight,
          onShowFocusHighlight: (bool focused) =>
              setState(() => _focused = focused),
          child: Center(
            child: Container(
              width: SoundTrimWaveform._kHandleWidth,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.textSecondary,
                borderRadius: BorderRadius.circular(_TrimHandle._kRadius),
                border: _focused
                    ? Border.all(
                        color: colors.brandPrimaryLight,
                        width: _TrimHandle._kFocusBorder,
                      )
                    : null,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.backgroundTertiary.withValues(
                    alpha: _TrimHandle._kGripOpacity,
                  ),
                  borderRadius: BorderRadius.circular(1),
                ),
                child: SizedBox.fromSize(size: _TrimHandle._kGrip),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  static const double _kMinInset = 4;
  static const double _kInsetFraction = 0.08;

  _WaveformPainter({
    required this.waveform,
    required this.background,
    required this.color,
    required this.pixelRatio,
  });

  final SoundWaveform waveform;
  final Color background;
  final Color color;
  final double pixelRatio;

  late final double _loudest = <double>[
    for (int bin = 0; bin < waveform.highs.length; bin++)
      math.max(waveform.lows[bin].abs(), waveform.highs[bin].abs()),
  ].fold(0, math.max);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(background, BlendMode.src);
    final double width = size.width * pixelRatio;
    final double height = size.height * pixelRatio;
    final double middle = height / 2;
    final double inset = math.min(
      math.max(0, middle - 1),
      math.max(
        _kMinInset * pixelRatio,
        (height * _kInsetFraction).roundToDouble(),
      ),
    );
    final double scale =
        math.max(1, middle - inset) / (_loudest > 0 ? _loudest : 1);
    final double bar = math.max(1, pixelRatio.floorToDouble());
    final int bins = waveform.highs.length;
    final Paint paint = Paint()
      ..color = color
      ..isAntiAlias = false;
    canvas.scale(1 / pixelRatio);
    for (int bin = 0; bin < bins; bin++) {
      final double top = middle - waveform.highs[bin] * scale;
      final double bottom = middle - waveform.lows[bin] * scale;
      canvas.drawRect(
        Rect.fromLTWH(
          (bin * width / bins).floorToDouble(),
          top,
          bar,
          math.max(1, bottom - top),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_WaveformPainter oldDelegate) =>
      !identical(oldDelegate.waveform, waveform) ||
      oldDelegate.background != background ||
      oldDelegate.color != color ||
      oldDelegate.pixelRatio != pixelRatio;
}
