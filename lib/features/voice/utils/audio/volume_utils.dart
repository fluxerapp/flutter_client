import 'dart:math' as math;

import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';

const int _unityGainPercent = 100;
const int _quietRangeExponent = 3;
const int _loudRangeGain = 4;
const int _engineRangeGain = 2;
const double _legacyQuietRangeDecades = 1.2;
const double kMaxVoiceTrackVolume = 10;

double inputVoiceVolumePercentToGain(int value) =>
    boostedVoiceVolumePercentToTrackVolume(clampVoiceVolumePercent(value));

double boostedVoiceVolumePercentToTrackVolume(int value) {
  final int clamped = clampRemoteVolumePercent(value);
  if (clamped <= _unityGainPercent) {
    return math
        .pow(clamped / _unityGainPercent, _quietRangeExponent)
        .toDouble();
  }
  if (clamped <= kMaxVoiceVolumePercent) {
    return math
        .pow(
          _loudRangeGain,
          (clamped - _unityGainPercent) /
              (kMaxVoiceVolumePercent - _unityGainPercent),
        )
        .toDouble();
  }
  return _loudRangeGain *
      math
          .pow(
            _engineRangeGain,
            (clamped - kMaxVoiceVolumePercent) /
                (kMaxEngineVolumePercent - kMaxVoiceVolumePercent),
          )
          .toDouble();
}

int cubicVoiceVolumePercent(int legacy) {
  if (legacy <= 0 || legacy >= _unityGainPercent) {
    return legacy;
  }
  final double decades =
      ((legacy - _unityGainPercent) / _unityGainPercent) *
      _legacyQuietRangeDecades;
  return (_unityGainPercent * math.pow(10, decades / _quietRangeExponent))
      .round();
}

int widerVoiceVolumePercent(int legacy) => legacy <= _unityGainPercent
    ? legacy
    : _unityGainPercent + (legacy - _unityGainPercent) ~/ 2;

int curvedInputVolumePercent(int legacy) {
  if (legacy <= 0 || legacy == _unityGainPercent) {
    return legacy;
  }
  final double gain = legacy / _unityGainPercent;
  final double percent = gain < 1
      ? _unityGainPercent * math.pow(gain, 1 / _quietRangeExponent).toDouble()
      : _unityGainPercent * (1 + math.log(gain) / math.log(_loudRangeGain));
  return clampVoiceVolumePercent(percent.round());
}

double composedBoostedVoiceTrackVolume(Iterable<int> volumeParts) {
  return clampVoiceTrackVolume(
    volumeParts.fold(
      1,
      (double gain, int part) =>
          gain * boostedVoiceVolumePercentToTrackVolume(part),
    ),
  );
}

double clampVoiceTrackVolume(double volume) {
  if (!volume.isFinite || volume <= 0) {
    return 0;
  }
  if (volume >= kMaxVoiceTrackVolume) {
    return kMaxVoiceTrackVolume;
  }
  return volume;
}
