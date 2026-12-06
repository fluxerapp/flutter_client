import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/stage/music_gain.dart';

void main() {
  test('music volume is half the output volume, capped at 200%', () {
    expect(stageMusicVolume(100), 0.5);
    expect(stageMusicVolume(35), closeTo(0.175, 1e-9));
    expect(stageMusicVolume(200), 1);
    expect(stageMusicVolume(300), 1);
    expect(stageMusicVolume(-10), 0);
  });

  test('fades are linear over their duration', () {
    const Duration fade = Duration(milliseconds: 1200);
    expect(
      stageMusicRampGain(
        from: kStageMusicSilentGain,
        target: 0.5,
        elapsed: const Duration(milliseconds: 600),
        duration: fade,
      ),
      closeTo(0.25, 1e-3),
    );
    expect(
      stageMusicRampGain(
        from: 0.5,
        target: kStageMusicSilentGain,
        elapsed: const Duration(seconds: 2),
        duration: const Duration(milliseconds: 600),
      ),
      closeTo(kStageMusicSilentGain, 1e-9),
    );
  });

  test('volume changes glide like WebAudio setTargetAtTime', () {
    const Duration tau = Duration(milliseconds: 400);
    expect(
      stageMusicGlideGain(
        from: 0.5,
        target: 0.175,
        elapsed: tau,
        timeConstant: tau,
      ),
      closeTo(0.175 + 0.325 * exp(-1), 1e-9),
    );
    expect(
      stageMusicGlideGain(
        from: 0.5,
        target: 0.175,
        elapsed: Duration.zero,
        timeConstant: tau,
      ),
      0.5,
    );
  });
}
