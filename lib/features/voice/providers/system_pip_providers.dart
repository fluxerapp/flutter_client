import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/features/voice/utils/pip/system_pip_target.dart';
import 'package:livekit_client/livekit_client.dart';

const double kVoiceSystemPipLargeEdge = 360;

@immutable
class VoiceSystemPipTarget {
  const VoiceSystemPipTarget({
    required this.tileId,
    required this.participant,
    required this.isScreenShare,
    required this.isSharing,
  });

  final String tileId;
  final VoiceMediaParticipant participant;
  final bool isScreenShare;
  final bool isSharing;

  TrackSource get trackSource =>
      isScreenShare ? TrackSource.screenShareVideo : TrackSource.camera;

  VoiceVideo? get video =>
      isScreenShare ? participant.screenShareTrack : participant.cameraTrack;

  @override
  bool operator ==(Object other) {
    return other is VoiceSystemPipTarget &&
        other.tileId == tileId &&
        identical(other.participant, participant) &&
        other.isScreenShare == isScreenShare &&
        other.isSharing == isSharing;
  }

  @override
  int get hashCode => Object.hash(
    tileId,
    identityHashCode(participant),
    isScreenShare,
    isSharing,
  );
}

VideoQuality voiceSystemPipQuality({
  required bool isScreenShare,
  required Size? pipSize,
}) {
  final bool large =
      pipSize != null &&
      math.max(pipSize.width, pipSize.height) >= kVoiceSystemPipLargeEdge;
  if (isScreenShare) {
    return large ? VideoQuality.HIGH : VideoQuality.MEDIUM;
  }
  return large ? VideoQuality.MEDIUM : VideoQuality.LOW;
}

typedef _VoiceSystemPipSession = ({
  String? participantsKey,
  VoiceMediaRoom? media,
  String? connectionId,
});

final voiceSystemPipTargetProvider = Provider<VoiceSystemPipTarget?>((Ref ref) {
  final _VoiceSystemPipSession session = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState voice) => (
        participantsKey: voiceSessionParticipantsKey(voice),
        media: voice.media,
        connectionId: voice.activeConnectionId,
      ),
    ),
  );
  final String? key = session.participantsKey;
  if (key == null) {
    return null;
  }
  final List<VoiceChannelParticipantData> participants = ref.watch(
    voiceChannelParticipantsProvider(key),
  );
  final String? currentUserId = ref.watch(currentUserIdProvider);
  final Set<String> blockedUserIds = ref.watch(blockedUserIdsProvider);
  final Set<String> blockedTileIds = <String>{
    for (final VoiceChannelParticipantData participant in participants)
      if (participant.userId != currentUserId &&
          blockedUserIds.contains(participant.userId))
        for (final VoiceParticipantTileSource source
            in VoiceParticipantTileSource.values)
          voiceParticipantTileId(
            voice: participant.voice,
            userId: participant.userId,
            source: source,
          ),
  };
  final String? featuredTileId = ref.watch(voicePipFeaturedTileIdProvider);
  final bool inAppPipVisible =
      ref.watch(voicePipOverlayPhaseProvider) == VoicePipOverlayPhase.pip;
  final String? tileId = resolveVoiceSystemPipTileId(
    expandedTileId: ref.watch(
      voiceScreenShareFullscreenProvider.select(
        (prefs) => prefs.userExpanded ? prefs.expandedTileId : null,
      ),
    ),
    pinnedTileId: ref.watch(
      voiceCallLayoutProvider.select(
        (VoiceCallLayoutState state) => state.pinnedTileId,
      ),
    ),
    watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
    preferredTileId: inAppPipVisible ? featuredTileId : null,
    lockedTileId: ref.watch(voiceSystemPipLockedTileProvider),
    featuredTileId: featuredTileId,
    blockedTileIds: blockedTileIds,
    candidates: buildVoicePipCandidates(
      participants: participants,
      media: session.media,
      currentUserId: currentUserId,
      localConnectionId: session.connectionId,
      includeScreenShares: !ref.watch(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) => s.disableScreenSharePip,
        ),
      ),
    ),
  );
  if (tileId == null) {
    return null;
  }
  final ({String identity, VoiceParticipantTileSource source})? parsed =
      parseVoiceParticipantTileId(tileId);
  if (parsed == null) {
    return null;
  }
  for (final VoiceChannelParticipantData participant in participants) {
    if (voiceParticipantTileId(
          voice: participant.voice,
          userId: participant.userId,
          source: parsed.source,
        ) !=
        tileId) {
      continue;
    }
    final VoiceMediaParticipant? media = resolveVoiceParticipant(
      media: session.media,
      voice: participant.voice,
      userId: participant.userId,
      currentUserId: currentUserId,
      localConnectionId: session.connectionId,
    );
    if (media == null) {
      return null;
    }
    final bool isScreenShare =
        parsed.source == VoiceParticipantTileSource.screenShare;
    return VoiceSystemPipTarget(
      tileId: tileId,
      participant: media,
      isScreenShare: isScreenShare,
      isSharing: isScreenShare
          ? participant.voice.selfStream
          : participant.voice.selfVideo,
    );
  }
  return null;
});

class VoiceSystemPipActive extends Notifier<bool> {
  @override
  bool build() => false;

  void set({required bool active}) {
    if (state != active) {
      state = active;
    }
  }
}

final voiceSystemPipActiveProvider =
    NotifierProvider<VoiceSystemPipActive, bool>(VoiceSystemPipActive.new);

class VoiceSystemPipLockedTile extends Notifier<String?> {
  @override
  String? build() => null;

  void lock(String? tileId) {
    if (state != tileId) {
      state = tileId;
    }
  }
}

final voiceSystemPipLockedTileProvider =
    NotifierProvider<VoiceSystemPipLockedTile, String?>(
      VoiceSystemPipLockedTile.new,
    );
