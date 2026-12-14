import 'dart:math' as math;

import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

const int _kSecondsPerMinute = 60;
const int _kSecondsPerHour = 3600;
const int _kSecondsPerDay = 86400;

String formatSlowmodeCountdown(Duration remaining) {
  final int totalSeconds = (remaining.inMilliseconds / 1000).ceil();
  final int hours = totalSeconds ~/ _kSecondsPerHour;
  final int minutes = (totalSeconds % _kSecondsPerHour) ~/ _kSecondsPerMinute;
  final int seconds = totalSeconds % _kSecondsPerMinute;
  final String mm = minutes.toString().padLeft(2, '0');
  final String ss = seconds.toString().padLeft(2, '0');
  if (hours > 0) {
    final String hh = hours.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  }
  return '$mm:$ss';
}

String formatSlowmodeDurationLabel(FluxerLocalizations l10n, int seconds) {
  final int totalSeconds = math.max(1, seconds);
  if (totalSeconds < _kSecondsPerMinute) {
    return l10n.slowmodeDurationSeconds(totalSeconds);
  }
  if (totalSeconds < _kSecondsPerHour) {
    final int minutes = totalSeconds ~/ _kSecondsPerMinute;
    final int remainingSeconds = totalSeconds % _kSecondsPerMinute;
    final String minutePart = l10n.slowmodeDurationMinutes(minutes);
    if (remainingSeconds == 0) {
      return minutePart;
    }
    return '$minutePart ${l10n.slowmodeDurationSeconds(remainingSeconds)}';
  }
  if (totalSeconds < _kSecondsPerDay) {
    final int hours = totalSeconds ~/ _kSecondsPerHour;
    final int minutes = ((totalSeconds % _kSecondsPerHour) / _kSecondsPerMinute)
        .round();
    final String hourPart = l10n.slowmodeDurationHours(hours);
    if (minutes == 0) {
      return hourPart;
    }
    return '$hourPart ${l10n.slowmodeDurationMinutes(minutes)}';
  }
  return l10n.slowmodeDurationDays((totalSeconds / _kSecondsPerDay).round());
}
