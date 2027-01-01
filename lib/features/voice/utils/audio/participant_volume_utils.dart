import 'dart:math' as math;

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:livekit_client/livekit_client.dart';

String? parseUserIdFromParticipantIdentity(String identity) {
  final RegExpMatch? match = RegExp(r'^(?:user_|m:)(\d+)').firstMatch(identity);
  return match?.group(1);
}

int connectionVolumeFor(String identity, Map<String, int> connectionVolumes) {
  for (final MapEntry<String, int> entry in connectionVolumes.entries) {
    final String id = entry.key;
    if (identity == id ||
        identity.endsWith('_$id') ||
        identity.endsWith(':$id')) {
      return entry.value;
    }
  }
  return kDefaultVoiceVolumePercent;
}

double resolveParticipantTrackVolume({
  required int participantVolumePercent,
  required int outputVolumePercent,
  int connectionVolumePercent = kDefaultVoiceVolumePercent,
  int maxVolumePercent = kMaxVoiceVolumePercent,
  bool locallyMuted = false,
}) {
  if (locallyMuted) {
    return 0;
  }
  return composedBoostedVoiceTrackVolume(<int>[
    math.min(participantVolumePercent, maxVolumePercent),
    math.min(connectionVolumePercent, maxVolumePercent),
    outputVolumePercent,
  ]);
}

Future<void> applyParticipantVolumeToTrack({
  required AudioTrack track,
  required int participantVolumePercent,
  required int outputVolumePercent,
  int connectionVolumePercent = kDefaultVoiceVolumePercent,
  bool locallyMuted = false,
}) async {
  final double volume = resolveParticipantTrackVolume(
    participantVolumePercent: participantVolumePercent,
    outputVolumePercent: outputVolumePercent,
    connectionVolumePercent: connectionVolumePercent,
    locallyMuted: locallyMuted,
  );
  await Helper.setVolume(volume, track.mediaStreamTrack);
}

Future<void> applyParticipantVolumeToMedia({
  required VoiceMediaRoom? media,
  required String userId,
  required int participantVolumePercent,
  required int outputVolumePercent,
  Map<String, int> connectionVolumes = const <String, int>{},
  bool locallyMuted = false,
}) async {
  if (media == null || userId.isEmpty) {
    return;
  }
  for (final VoiceMediaParticipant participant in media.participants) {
    if (participant.userId != userId) {
      continue;
    }
    for (final AudioTrack track in participant.voiceAudioTracks) {
      await applyParticipantVolumeToTrack(
        track: track,
        participantVolumePercent: participantVolumePercent,
        outputVolumePercent: outputVolumePercent,
        connectionVolumePercent: connectionVolumeFor(
          participant.identity,
          connectionVolumes,
        ),
        locallyMuted: locallyMuted,
      );
    }
  }
}

Future<void> applyAllParticipantVolumesToMedia({
  required VoiceMediaRoom? media,
  required Map<String, int> participantVolumes,
  required Map<String, bool> participantLocalMutes,
  required int outputVolumePercent,
  Map<String, int> connectionVolumes = const <String, int>{},
}) async {
  if (media == null) {
    return;
  }
  for (final VoiceMediaParticipant participant in media.participants) {
    final String? userId = participant.userId;
    if (userId == null) {
      continue;
    }
    for (final AudioTrack track in participant.voiceAudioTracks) {
      await applyParticipantVolumeToTrack(
        track: track,
        participantVolumePercent: defaultParticipantVolumeForUser(
          participantVolumes: participantVolumes,
          userId: userId,
        ),
        outputVolumePercent: outputVolumePercent,
        connectionVolumePercent: connectionVolumeFor(
          participant.identity,
          connectionVolumes,
        ),
        locallyMuted: participantLocalMutes[userId] ?? false,
      );
    }
  }
}

Map<String, bool> effectiveParticipantLocalMutes({
  required Map<String, bool> participantLocalMutes,
  required Set<String> blockedUserIds,
}) {
  return <String, bool>{
    ...participantLocalMutes,
    for (final String userId in blockedUserIds) userId: true,
  };
}

int defaultParticipantVolumeForUser({
  required Map<String, int> participantVolumes,
  required String userId,
}) {
  return participantVolumes[userId] ?? kDefaultVoiceVolumePercent;
}
