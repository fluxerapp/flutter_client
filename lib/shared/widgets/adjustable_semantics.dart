import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;

String spokenPlaybackDuration(FluxerLocalizations l10n, Duration duration) {
  final int totalSeconds = duration.inSeconds < 0 ? 0 : duration.inSeconds;
  final int hours = totalSeconds ~/ 3600;
  final int minutes = (totalSeconds % 3600) ~/ 60;
  final int seconds = totalSeconds % 60;
  return <String>[
    if (hours > 0) l10n.mediaA11yHours(hours),
    if (minutes > 0) l10n.mediaA11yMinutes(minutes),
    if (seconds > 0 || (hours == 0 && minutes == 0))
      l10n.mediaA11ySeconds(seconds),
  ].join(' ');
}

String spokenPlaybackPosition(
  FluxerLocalizations l10n, {
  required Duration position,
  required Duration duration,
}) {
  final String current = spokenPlaybackDuration(l10n, position);
  if (duration <= Duration.zero) {
    return current;
  }
  return l10n.mediaA11yPositionOfDuration(
    current,
    spokenPlaybackDuration(l10n, duration),
  );
}

String spokenPercent(FluxerLocalizations l10n, double fraction) =>
    NumberFormat.percentPattern(
      l10n.localeName,
    ).format(fraction.clamp(0.0, 1.0));

enum _AdjustableKind { percent, time }

class AdjustableSemantics extends StatelessWidget {
  const AdjustableSemantics.percent({
    required this.label,
    required this.fraction,
    required ValueChanged<double>? onChanged,
    required this.child,
    double step = 0.05,
    this.hint,
    this.enabled = true,
    super.key,
  }) : _kind = _AdjustableKind.percent,
       onFractionChanged = onChanged,
       fractionStep = step,
       position = Duration.zero,
       duration = Duration.zero,
       onSeek = null,
       timeStep = Duration.zero;

  const AdjustableSemantics.time({
    required this.label,
    required this.position,
    required this.duration,
    required this.onSeek,
    required this.child,
    Duration step = const Duration(seconds: 5),
    this.hint,
    this.enabled = true,
    super.key,
  }) : _kind = _AdjustableKind.time,
       fraction = 0,
       onFractionChanged = null,
       fractionStep = 0,
       timeStep = step;

  final _AdjustableKind _kind;
  final String label;
  final String? hint;
  final bool enabled;
  final Widget child;
  final double fraction;
  final ValueChanged<double>? onFractionChanged;
  final double fractionStep;
  final Duration position;
  final Duration duration;
  final ValueChanged<Duration>? onSeek;
  final Duration timeStep;

  Duration _clampTime(Duration target) {
    if (target < Duration.zero) {
      return Duration.zero;
    }
    if (duration > Duration.zero && target > duration) {
      return duration;
    }
    return target;
  }

  Widget _wrap({
    required String spokenValue,
    String? increased,
    String? decreased,
    VoidCallback? increase,
    VoidCallback? decrease,
  }) {
    return Semantics(
      container: true,
      slider: true,
      enabled: enabled,
      label: label,
      hint: hint,
      value: spokenValue,
      increasedValue: increase == null ? null : increased,
      decreasedValue: decrease == null ? null : decreased,
      onIncrease: enabled ? increase : null,
      onDecrease: enabled ? decrease : null,
      child: ExcludeSemantics(child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    switch (_kind) {
      case _AdjustableKind.percent:
        final double current = fraction.clamp(0.0, 1.0);
        final double up = (current + fractionStep).clamp(0.0, 1.0);
        final double down = (current - fractionStep).clamp(0.0, 1.0);
        final ValueChanged<double>? change = onFractionChanged;
        return _wrap(
          spokenValue: spokenPercent(l10n, current),
          increased: spokenPercent(l10n, up),
          decreased: spokenPercent(l10n, down),
          increase: change == null || up == current ? null : () => change(up),
          decrease: change == null || down == current
              ? null
              : () => change(down),
        );
      case _AdjustableKind.time:
        final Duration current = _clampTime(position);
        final Duration up = _clampTime(current + timeStep);
        final Duration down = _clampTime(current - timeStep);
        final ValueChanged<Duration>? seek = onSeek;
        String spoken(Duration at) =>
            spokenPlaybackPosition(l10n, position: at, duration: duration);
        return _wrap(
          spokenValue: spoken(current),
          increased: spoken(up),
          decreased: spoken(down),
          increase: seek == null || up == current ? null : () => seek(up),
          decrease: seek == null || down == current ? null : () => seek(down),
        );
    }
  }
}
