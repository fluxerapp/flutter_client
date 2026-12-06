import 'dart:math';

const double kStageMusicGain = 0.5;
const double kStageMusicSilentGain = 0.0001;

double stageMusicVolume(int outputVolumePercent) =>
    (outputVolumePercent / 100).clamp(0.0, 2.0) * kStageMusicGain;

double stageMusicRampGain({
  required double from,
  required double target,
  required Duration elapsed,
  required Duration duration,
}) {
  final double t = min(
    1,
    elapsed.inMicroseconds / max(1, duration.inMicroseconds),
  );
  return from + (target - from) * t;
}

double stageMusicGlideGain({
  required double from,
  required double target,
  required Duration elapsed,
  required Duration timeConstant,
}) =>
    target +
    (from - target) *
        exp(-elapsed.inMicroseconds / max(1, timeConstant.inMicroseconds));
