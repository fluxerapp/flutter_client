import 'dart:math' as math;

import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:test/test.dart';

void main() {
  test('input volume follows the same curve up to four times as loud', () {
    expect(inputVoiceVolumePercentToGain(100), 1);
    expect(inputVoiceVolumePercentToGain(50), closeTo(0.125, 0.0001));
    expect(inputVoiceVolumePercentToGain(200), closeTo(4, 0.0001));
    expect(inputVoiceVolumePercentToGain(800), closeTo(4, 0.0001));
    expect(inputVoiceVolumePercentToGain(0), 0);
  });

  test('boostedVoiceVolumePercentToTrackVolume matches web curve', () {
    expect(boostedVoiceVolumePercentToTrackVolume(0), 0);
    expect(boostedVoiceVolumePercentToTrackVolume(100), closeTo(1, 0.0001));
    expect(boostedVoiceVolumePercentToTrackVolume(200), closeTo(4, 0.0001));
    expect(boostedVoiceVolumePercentToTrackVolume(500), closeTo(5.6569, 0.001));
    expect(boostedVoiceVolumePercentToTrackVolume(800), closeTo(8, 0.0001));
    expect(boostedVoiceVolumePercentToTrackVolume(900), closeTo(8, 0.0001));
    expect(boostedVoiceVolumePercentToTrackVolume(50), closeTo(0.125, 0.0001));
    expect(boostedVoiceVolumePercentToTrackVolume(10), closeTo(0.001, 0.0001));
  });

  test('converted volumes sound as loud as they did on the old curve', () {
    double oldGain(int percent) =>
        math.pow(10, (percent - 100) / 100 * 1.2).toDouble();
    expect(cubicVoiceVolumePercent(50), 63);
    for (final int percent in <int>[1, 25, 50, 75, 99]) {
      expect(
        boostedVoiceVolumePercentToTrackVolume(
          cubicVoiceVolumePercent(percent),
        ),
        closeTo(oldGain(percent), 0.02),
      );
    }
    for (final int percent in <int>[0, 100, 150, 200]) {
      expect(cubicVoiceVolumePercent(percent), percent);
    }
  });

  test('volumes from the narrower range keep their loudness', () {
    double oldGain(int percent) =>
        percent <= 100 ? 1 : math.pow(2, (percent - 100) / 100).toDouble();
    for (final int percent in <int>[100, 120, 150, 200]) {
      expect(
        boostedVoiceVolumePercentToTrackVolume(
          widerVoiceVolumePercent(percent),
        ),
        closeTo(oldGain(percent), 0.02),
      );
    }
    for (final int percent in <int>[0, 40, 100]) {
      expect(widerVoiceVolumePercent(percent), percent);
    }
  });

  test('a straight input volume keeps its loudness on the curve', () {
    for (final int percent in <int>[0, 10, 50, 100, 150, 200]) {
      expect(
        inputVoiceVolumePercentToGain(curvedInputVolumePercent(percent)),
        closeTo(percent / 100, 0.02),
      );
    }
  });

  test('volumes multiply as gains and stop at the loudest track volume', () {
    expect(
      composedBoostedVoiceTrackVolume(<int>[50, 200]),
      closeTo(0.5, 0.0001),
    );
    expect(
      composedBoostedVoiceTrackVolume(<int>[200, 200]),
      kMaxVoiceTrackVolume,
    );
    expect(composedBoostedVoiceTrackVolume(<int>[0, 200]), 0);
  });
}
