import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';

@immutable
class SoundSelection {
  const SoundSelection({
    required this.start,
    required this.end,
    required this.total,
  });

  SoundSelection.initial(this.total)
    : start = Duration.zero,
      end = _min(total, kSoundMaxDuration);

  final Duration start;
  final Duration end;
  final Duration total;

  Duration get length => end - start;

  bool get isValid =>
      length >= kSoundMinDuration && length <= kSoundMaxDuration;

  SoundSelection moveStart(Duration by) => _with(
    start: _max(
      _clamp(start + by, Duration.zero, end - kSoundMinDuration),
      end - kSoundMaxDuration,
    ),
  );

  SoundSelection moveEnd(Duration by) => _with(
    end: _min(
      _clamp(end + by, start + kSoundMinDuration, total),
      start + kSoundMaxDuration,
    ),
  );

  SoundSelection shift(Duration by) {
    final Duration moved = _clamp(start + by, Duration.zero, total - length);
    return _with(start: moved, end: moved + length);
  }

  SoundSelection _with({Duration? start, Duration? end}) => SoundSelection(
    start: start ?? this.start,
    end: end ?? this.end,
    total: total,
  );

  static Duration _min(Duration a, Duration b) => a < b ? a : b;

  static Duration _max(Duration a, Duration b) => a > b ? a : b;

  static Duration _clamp(Duration value, Duration low, Duration high) =>
      _max(low, _min(value, high));

  @override
  bool operator ==(Object other) =>
      other is SoundSelection &&
      other.start == start &&
      other.end == end &&
      other.total == total;

  @override
  int get hashCode => Object.hash(start, end, total);
}
