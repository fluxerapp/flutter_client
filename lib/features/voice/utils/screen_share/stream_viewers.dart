import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_dart/gateway.dart';

String? streamOwnerKey(VoiceState stream) {
  final String? channelId = stream.channelId;
  if (channelId == null || channelId.isEmpty) {
    return null;
  }
  final String? guildId = stream.guildId;
  return guildId == null || guildId.isEmpty
      ? 'call:$channelId:${stream.userId}'
      : 'guild:$guildId:$channelId:${stream.userId}';
}

bool watchesStream(VoiceState viewer, VoiceState stream) {
  final List<String> keys = viewer.viewerStreamKeys;
  return keys.isNotEmpty &&
      (keys.contains(
            buildViewerStreamKey(voice: stream, isScreenShareTile: true),
          ) ||
          keys.contains(streamOwnerKey(stream)));
}

bool isViewerOf(
  VoiceState viewer,
  VoiceState stream, {
  required String? localConnectionId,
}) =>
    viewer.userId != stream.userId &&
    (localConnectionId == null || viewer.connectionId != localConnectionId) &&
    watchesStream(viewer, stream);

int viewerCount(VoiceState stream, List<VoiceState> voices) => voices
    .where(
      (VoiceState viewer) =>
          isViewerOf(viewer, stream, localConnectionId: null),
    )
    .length;

FluxerSfxClip? viewerSound({
  required List<VoiceState> previous,
  required List<VoiceState> next,
  required String localConnectionId,
  required String? localUserId,
}) {
  final VoiceState? self = next
      .where((VoiceState voice) => voice.connectionId == localConnectionId)
      .firstOrNull;
  if (self == null) {
    return null;
  }
  final List<VoiceState> streams = <VoiceState>[
    for (final VoiceState voice in next)
      if (voice.selfStream &&
          (voice.userId == localUserId || watchesStream(self, voice)))
        voice,
  ];
  bool left = false;
  for (final VoiceState viewer in next) {
    if (viewer.connectionId == localConnectionId) {
      continue;
    }
    final VoiceState? before = previous
        .where((VoiceState voice) => voice.connectionId == viewer.connectionId)
        .firstOrNull;
    for (final VoiceState stream in streams) {
      final bool watches = watchesStream(viewer, stream);
      final bool watched = before != null && watchesStream(before, stream);
      if (watches && !watched) {
        return FluxerSfxClip.viewerJoin;
      }
      left |= watched && !watches;
    }
  }
  return left ? FluxerSfxClip.viewerLeave : null;
}
