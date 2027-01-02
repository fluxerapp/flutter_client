import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/remote_volume_max_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_audio_provider.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

typedef StreamVolume = ({int volume, int maxVolume, bool muted});

StreamVolume watchStreamVolume(WidgetRef ref, String streamKey) {
  final int maxVolume = ref.watch(remoteVolumeMaxProvider);
  final (int volume, bool muted) = ref.watch(
    voiceStreamAudioProvider.select(
      (VoiceStreamAudioPrefsState s) =>
          (s.volumeFor(streamKey), s.isMuted(streamKey)),
    ),
  );
  return (
    volume: math.min(volume, maxVolume),
    maxVolume: maxVolume,
    muted: muted,
  );
}

void setStreamVolume(WidgetRef ref, String streamKey, double value) {
  final VoiceStreamAudio notifier = ref.read(voiceStreamAudioProvider.notifier);
  unawaited(notifier.setVolume(streamKey, value.round()));
  if (value > 0 && ref.read(voiceStreamAudioProvider).isMuted(streamKey)) {
    unawaited(notifier.setMuted(streamKey, muted: false));
  }
}

void toggleStreamMute(WidgetRef ref, String streamKey) {
  final bool muted = ref.read(voiceStreamAudioProvider).isMuted(streamKey);
  unawaited(
    ref
        .read(voiceStreamAudioProvider.notifier)
        .setMuted(streamKey, muted: !muted),
  );
}

PhosphorIconData streamVolumeIcon(int volume, {required bool muted}) {
  if (muted || volume == 0) {
    return PhosphorIconsFill.speakerX;
  }
  if (volume < 50) {
    return PhosphorIconsFill.speakerLow;
  }
  return PhosphorIconsFill.speakerHigh;
}
