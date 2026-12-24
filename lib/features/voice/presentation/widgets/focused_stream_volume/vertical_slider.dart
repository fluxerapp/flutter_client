import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const double _kTrackHeight = 80;
const double _kHostWidth = 20;
const double _kTrackWidth = 4;
const double _kThumbSize = 12;

class VoiceVerticalVolumeSlider extends StatelessWidget {
  const VoiceVerticalVolumeSlider({
    required this.value,
    required this.maxValue,
    required this.onChanged,
    required this.onDragChanged,
    required this.semanticLabel,
    super.key,
  });

  final double value;
  final double maxValue;
  final ValueChanged<double> onChanged;
  final ValueChanged<bool> onDragChanged;
  final String semanticLabel;

  double _valueAt(double dy) {
    final double fraction = 1 - (dy / _kTrackHeight).clamp(0.0, 1.0);
    return (fraction * maxValue).roundToDouble();
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    final double step = maxValue / 20;
    if (key == LogicalKeyboardKey.arrowUp ||
        key == LogicalKeyboardKey.arrowRight) {
      onChanged((value + step).clamp(0, maxValue));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.arrowLeft) {
      onChanged((value - step).clamp(0, maxValue));
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final double fraction = maxValue <= 0
        ? 0
        : (value / maxValue).clamp(0.0, 1.0);
    final double step = maxValue / 20;
    final double increased = (value + step).clamp(0, maxValue);
    final double decreased = (value - step).clamp(0, maxValue);
    return Semantics(
      slider: true,
      label: semanticLabel,
      value: l10n.settingsA11yPercent(value.round()),
      increasedValue: l10n.settingsA11yPercent(increased.round()),
      decreasedValue: l10n.settingsA11yPercent(decreased.round()),
      onIncrease: value < maxValue ? () => onChanged(increased) : null,
      onDecrease: value > 0 ? () => onChanged(decreased) : null,
      child: Focus(
        onKeyEvent: _onKey,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTapDown: (TapDownDetails d) =>
                onChanged(_valueAt(d.localPosition.dy)),
            onVerticalDragStart: (DragStartDetails d) {
              onDragChanged(true);
              onChanged(_valueAt(d.localPosition.dy));
            },
            onVerticalDragUpdate: (DragUpdateDetails d) =>
                onChanged(_valueAt(d.localPosition.dy)),
            onVerticalDragEnd: (DragEndDetails _) => onDragChanged(false),
            onVerticalDragCancel: () => onDragChanged(false),
            onDoubleTap: () => onChanged(kDefaultVoiceVolumePercent.toDouble()),
            child: SizedBox(
              width: _kHostWidth,
              height: _kTrackHeight,
              child: CustomPaint(
                painter: _VerticalSliderPainter(
                  fraction: fraction,
                  track: colors.backgroundModifierAccent,
                  fill: colors.brandPrimary,
                  thumb: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VerticalSliderPainter extends CustomPainter {
  _VerticalSliderPainter({
    required this.fraction,
    required this.track,
    required this.fill,
    required this.thumb,
  });

  final double fraction;
  final Color track;
  final Color fill;
  final Color thumb;

  @override
  void paint(Canvas canvas, Size size) {
    final double x = size.width / 2;
    final RRect trackRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(x - _kTrackWidth / 2, 0, _kTrackWidth, size.height),
      const Radius.circular(_kTrackWidth / 2),
    );
    final double y = size.height * (1 - fraction);
    canvas
      ..drawRRect(trackRect, Paint()..color = track)
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(
            x - _kTrackWidth / 2,
            y,
            x + _kTrackWidth / 2,
            size.height,
          ),
          const Radius.circular(_kTrackWidth / 2),
        ),
        Paint()..color = fill,
      )
      ..drawCircle(
        Offset(x, y.clamp(_kThumbSize / 2, size.height - _kThumbSize / 2)),
        _kThumbSize / 2,
        Paint()..color = thumb,
      );
  }

  @override
  bool shouldRepaint(covariant _VerticalSliderPainter old) =>
      old.fraction != fraction ||
      old.track != track ||
      old.fill != fill ||
      old.thumb != thumb;
}
