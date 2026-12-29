import 'package:flutter/foundation.dart';

@immutable
class SoundCooldown {
  const SoundCooldown({required this.startedAt, required this.endsAt});

  final DateTime startedAt;
  final DateTime endsAt;

  Duration remaining(DateTime now) =>
      now.isBefore(endsAt) ? endsAt.difference(now) : Duration.zero;

  double remainingFraction(DateTime now) {
    final int length = endsAt.difference(startedAt).inMicroseconds;
    return length <= 0
        ? 0
        : (remaining(now).inMicroseconds / length).clamp(0, 1).toDouble();
  }
}
