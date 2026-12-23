import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

typedef VoiceTrackVolumeSetter =
    Future<void> Function(double volume, MediaStreamTrack track);

String? parseUserIdFromParticipantIdentity(String identity) {
  final RegExpMatch? match = RegExp(
    r'^(?:user_|m:)?(\d+)(?:$|[_\-:])',
  ).firstMatch(identity);
  return match?.group(1);
}

String? resolveUserIdFromVoiceStates(
  String identity,
  Iterable<VoiceState> voiceStates,
) {
  final String? parsed = parseUserIdFromParticipantIdentity(identity);
  if (parsed != null) {
    return parsed;
  }
  if (identity.isEmpty) {
    return null;
  }
  for (final VoiceState vs in voiceStates) {
    if (vs.userId.isEmpty) {
      continue;
    }
    final String? connId = vs.connectionId;
    if (connId != null &&
        connId.isNotEmpty &&
        (identity == connId ||
            identity.endsWith('_$connId') ||
            identity.endsWith(':$connId'))) {
      return vs.userId;
    }
    final String? sessionId = vs.sessionId;
    if (sessionId != null && sessionId.isNotEmpty && identity == sessionId) {
      return vs.userId;
    }
    if (identity == vs.userId) {
      return vs.userId;
    }
  }
  return null;
}

double resolveParticipantTrackVolume({
  required int participantVolumePercent,
  required int outputVolumePercent,
  bool locallyMuted = false,
}) {
  if (locallyMuted) {
    return 0;
  }
  return composedBoostedVoiceTrackVolume(<int>[
    participantVolumePercent,
    outputVolumePercent,
  ]);
}

Future<void> applyParticipantVolumeToTrack({
  required AudioTrack track,
  required int participantVolumePercent,
  required int outputVolumePercent,
  bool locallyMuted = false,
  VoiceTrackVolumeSetter setTrackVolume = Helper.setVolume,
}) async {
  final double volume = resolveParticipantTrackVolume(
    participantVolumePercent: participantVolumePercent,
    outputVolumePercent: outputVolumePercent,
    locallyMuted: locallyMuted,
  );
  await setTrackVolume(volume, track.mediaStreamTrack);
}

Future<void> applyParticipantVolumeToMedia({
  required VoiceMediaRoom? media,
  required String userId,
  required int participantVolumePercent,
  required int outputVolumePercent,
  bool locallyMuted = false,
  String? Function(VoiceMediaParticipant participant)? resolveUserId,
  VoiceTrackVolumeSetter setTrackVolume = Helper.setVolume,
}) async {
  if (media == null || userId.isEmpty) {
    return;
  }
  for (final VoiceMediaParticipant participant in media.participants) {
    final String? participantUserId =
        resolveUserId?.call(participant) ?? participant.userId;
    if (participantUserId != userId) {
      continue;
    }
    for (final AudioTrack track in participant.voiceAudioTracks) {
      try {
        await applyParticipantVolumeToTrack(
          track: track,
          participantVolumePercent: participantVolumePercent,
          outputVolumePercent: outputVolumePercent,
          locallyMuted: locallyMuted,
          setTrackVolume: setTrackVolume,
        );
      } on Object catch (error) {
        talker.warning(
          '[Voice] Failed to apply participant volume '
          '(userId=$userId, identity=${participant.identity}): $error',
        );
      }
    }
  }
}

Future<void> applyAllParticipantVolumesToMedia({
  required VoiceMediaRoom? media,
  required Map<String, int> participantVolumes,
  required Map<String, bool> participantLocalMutes,
  required int outputVolumePercent,
  String? Function(VoiceMediaParticipant participant)? resolveUserId,
  VoiceTrackVolumeSetter setTrackVolume = Helper.setVolume,
}) async {
  if (media == null) {
    return;
  }
  for (final VoiceMediaParticipant participant in media.participants) {
    final String? userId =
        resolveUserId?.call(participant) ?? participant.userId;
    if (userId == null) {
      continue;
    }
    for (final AudioTrack track in participant.voiceAudioTracks) {
      try {
        await applyParticipantVolumeToTrack(
          track: track,
          participantVolumePercent: defaultParticipantVolumeForUser(
            participantVolumes: participantVolumes,
            userId: userId,
          ),
          outputVolumePercent: outputVolumePercent,
          locallyMuted: participantLocalMutes[userId] ?? false,
          setTrackVolume: setTrackVolume,
        );
      } on Object catch (error) {
        talker.warning(
          '[Voice] Failed to apply participant volume '
          '(userId=$userId, identity=${participant.identity}): $error',
        );
      }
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
