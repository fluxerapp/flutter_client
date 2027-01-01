import 'dart:math' as math;

import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';

const double _kGainMax = 3;

double soundGain({
  required double soundVolume,
  required int soundboardVolume,
  required int outputVolume,
  required double masterVolume,
}) => math.min(
  _kGainMax,
  soundVolume.clamp(0, 1) *
      soundboardVolume.clamp(0, 100) /
      100 *
      boostedVoiceVolumePercentToTrackVolume(outputVolume) *
      boostedVoiceVolumePercentToTrackVolume(masterVolume.round()),
);
