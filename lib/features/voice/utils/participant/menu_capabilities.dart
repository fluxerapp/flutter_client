import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/utils/menu_capabilities.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_volume_provider.dart';
import 'package:fluxer_app/features/voice/providers/remote_volume_max_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_audio_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_visual_layout.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceParticipantMenuCapabilities {
  const VoiceParticipantMenuCapabilities({
    required this.isCurrentUser,
    required this.canFocus,
    required this.isFocused,
    required this.showSelfMute,
    required this.showSelfDeafen,
    required this.showCommunityMute,
    required this.showCommunityDeafen,
    required this.showDisconnect,
    required this.isSelfMuted,
    required this.isSelfDeafened,
    required this.isCommunityMuted,
    required this.isCommunityDeafened,
    required this.isScreenShareTile,
    required this.isOwnScreenShare,
    required this.isWatching,
    required this.showVolume,
    required this.volumePercent,
    required this.maxVolumePercent,
    required this.showBalance,
    required this.balancePercent,
    required this.showConnectionVolume,
    required this.connectionVolumePercent,
    required this.isLocallyMuted,
    required this.showStreamControls,
    required this.streamVolumePercent,
    required this.isStreamMuted,
    required this.showDisplayPreferences,
    required this.prioritizeSpeakingParticipants,
    this.streamKey,
  });

  final bool isCurrentUser;
  final bool canFocus;
  final bool isFocused;
  final bool showSelfMute;
  final bool showSelfDeafen;
  final bool showCommunityMute;
  final bool showCommunityDeafen;
  final bool showDisconnect;
  final bool isSelfMuted;
  final bool isSelfDeafened;
  final bool isCommunityMuted;
  final bool isCommunityDeafened;
  final bool isScreenShareTile;
  final bool isOwnScreenShare;
  final bool isWatching;
  final bool showVolume;
  final int volumePercent;
  final int maxVolumePercent;
  final bool showBalance;
  final int balancePercent;
  final bool showConnectionVolume;
  final int connectionVolumePercent;
  final bool isLocallyMuted;
  final bool showStreamControls;
  final int streamVolumePercent;
  final bool isStreamMuted;
  final bool showDisplayPreferences;
  final bool prioritizeSpeakingParticipants;
  final String? streamKey;
}

VoiceState watchTargetVoiceState(
  WidgetRef ref,
  VoiceParticipantMenuTarget target,
) {
  final VoiceState fallback = target.participant.voice;
  return ref.watch(
    voiceStatesMapProvider(watchAccountUserId(ref)).select((
      Map<String, VoiceState> map,
    ) {
      final String? connectionId = fallback.connectionId;
      if (connectionId != null) {
        for (final VoiceState voiceState in map.values) {
          if (voiceState.connectionId == connectionId) {
            return voiceState;
          }
        }
      }
      for (final VoiceState voiceState in map.values) {
        if (voiceState.userId != target.participant.userId) {
          continue;
        }
        if (voiceState.channelId != target.channelId) {
          continue;
        }
        final String? guildId = target.guildId;
        if (guildId == null) {
          if (voiceState.guildId != null && voiceState.guildId!.isNotEmpty) {
            continue;
          }
        } else if (voiceState.guildId != guildId) {
          continue;
        }
        return voiceState;
      }
      return fallback;
    }),
  );
}

VoiceParticipantMenuCapabilities buildVoiceParticipantMenuCapabilities({
  required WidgetRef ref,
  required VoiceParticipantMenuTarget target,
  required VoiceState voice,
  ProfileMenuCapabilities guildCapabilities = ProfileMenuCapabilities.none,
}) {
  final String? currentUserId = ref.watch(currentUserIdProvider);
  final String userId = target.participant.userId;
  final bool isCurrentUser = currentUserId != null && userId == currentUserId;
  final VoiceSessionState session = ref.watch(voiceSessionProvider);
  final bool isViewerInVoice =
      session.isInVoice && session.channelId == target.channelId;
  final VoiceCallLayoutState layout = ref.watch(voiceCallLayoutProvider);
  final bool isFocused = voiceCallTileIsFocused(
    isFocusMode: layout.mode == VoiceCallLayoutMode.focus,
    pinnedTileId: layout.pinnedTileId,
    tileId: target.tileId,
    effectiveMainTileId: layout.pinnedTileId,
  );
  final bool canFocus = isViewerInVoice;
  final EffectiveAudioState selfAudio = effectiveAudioStateFromVoiceState(
    voiceState: isCurrentUser ? voice : null,
    fallbackSelfMute: false,
    fallbackSelfDeaf: false,
  );
  final bool isCommunityMuted = voice.mute || voice.suppress;
  final bool isCommunityDeafened = voice.deaf;
  final bool showCommunityMute =
      target.guildId != null && guildCapabilities.showCommunityMute;
  final bool showCommunityDeafen =
      target.guildId != null && guildCapabilities.showCommunityDeafen;
  final bool showModeratorDisconnect =
      target.guildId != null && guildCapabilities.showDisconnectFromVoice;
  final bool showSelfMute = isCurrentUser && isViewerInVoice;
  final bool showSelfDeafen = isCurrentUser && isViewerInVoice;
  final bool showSelfDisconnect = isCurrentUser && isViewerInVoice;
  final bool isOwnDevice = _isOwnCurrentDeviceTile(
    isCurrentUser: isCurrentUser,
    participantConnectionId: voice.connectionId,
    localConnectionId: session.activeConnectionId,
  );
  final bool isOwnScreenShare = target.isScreenShareTile && isOwnDevice;
  final bool isWatching =
      target.isScreenShareTile &&
      ref.watch(
        voiceScreenShareWatchTileProvider.select(
          (Set<String> tileIds) => tileIds.contains(target.tileId),
        ),
      );
  final String? streamKey = buildViewerStreamKey(
    voice: voice,
    isScreenShareTile: target.isScreenShareTile,
  );
  final bool hasScreenShareAudio =
      streamKey != null &&
      _hasScreenShareAudio(
        media: session.media,
        target: target,
        voice: voice,
        currentUserId: currentUserId,
        localConnectionId: session.activeConnectionId,
      );
  final bool showStreamControls =
      target.isScreenShareTile &&
      !isOwnScreenShare &&
      hasScreenShareAudio &&
      isViewerInVoice &&
      isWatching;
  final VoiceStreamAudioPrefsState streamAudioPrefs = ref.watch(
    voiceStreamAudioProvider,
  );
  final int streamVolumePercent = streamKey == null
      ? kDefaultVoiceVolumePercent
      : streamAudioPrefs.volumeFor(streamKey);
  final bool isStreamMuted =
      streamKey != null && streamAudioPrefs.isMuted(streamKey);
  final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
  final int volumePercent =
      settings.participantVolumes[userId] ?? kDefaultVoiceVolumePercent;
  final bool isLocallyMuted = settings.participantLocalMutes[userId] ?? false;
  final bool isBlocked = ref.watch(
    blockedUserIdsProvider.select((Set<String> ids) => ids.contains(userId)),
  );
  final bool isHeard =
      isViewerInVoice &&
      !target.isScreenShareTile &&
      !isOwnDevice &&
      !isBlocked;
  final bool showVolume = isHeard && !isCurrentUser;
  final bool showConnectionVolume =
      isHeard && settings.showConnectionVolumeControls;
  final int connectionVolumePercent =
      ref.watch(
        connectionVolumesProvider.select(
          (Map<String, int> volumes) => volumes[voice.connectionId],
        ),
      ) ??
      kDefaultVoiceVolumePercent;
  final bool showDisplayPreferences = isCurrentUser && isViewerInVoice;
  final bool prioritizeSpeakingParticipants =
      settings.prioritizeSpeakingParticipants;
  return VoiceParticipantMenuCapabilities(
    isCurrentUser: isCurrentUser,
    canFocus: canFocus,
    isFocused: isFocused,
    showSelfMute: showSelfMute,
    showSelfDeafen: showSelfDeafen,
    showCommunityMute: showCommunityMute,
    showCommunityDeafen: showCommunityDeafen,
    showDisconnect: showSelfDisconnect || showModeratorDisconnect,
    isSelfMuted: selfAudio.selfMute,
    isSelfDeafened: selfAudio.selfDeaf,
    isCommunityMuted: isCommunityMuted,
    isCommunityDeafened: isCommunityDeafened,
    isScreenShareTile: target.isScreenShareTile,
    isOwnScreenShare: isOwnScreenShare,
    isWatching: isWatching,
    showVolume: showVolume,
    volumePercent: volumePercent,
    maxVolumePercent: ref.watch(remoteVolumeMaxProvider),
    showBalance: showVolume && session.engine != null,
    balancePercent: settings.participantBalances[userId] ?? 0,
    showConnectionVolume: showConnectionVolume,
    connectionVolumePercent: connectionVolumePercent,
    isLocallyMuted: isLocallyMuted,
    showStreamControls: showStreamControls,
    streamVolumePercent: streamVolumePercent,
    isStreamMuted: isStreamMuted,
    showDisplayPreferences: showDisplayPreferences,
    prioritizeSpeakingParticipants: prioritizeSpeakingParticipants,
    streamKey: streamKey,
  );
}

VoiceParticipantMenuTarget voiceParticipantMenuTargetWithVoice({
  required VoiceParticipantMenuTarget target,
  required VoiceState voice,
}) {
  return VoiceParticipantMenuTarget(
    participant: VoiceChannelParticipantData(
      userId: target.participant.userId,
      voice: voice,
      user: target.participant.user,
    ),
    tileId: target.tileId,
    channelId: target.channelId,
    tileSource: target.tileSource,
    guildId: target.guildId,
    surface: target.surface,
  );
}

bool _hasScreenShareAudio({
  required VoiceMediaRoom? media,
  required VoiceParticipantMenuTarget target,
  required VoiceState voice,
  required String? currentUserId,
  required String? localConnectionId,
}) {
  final VoiceMediaParticipant? participant = resolveVoiceParticipant(
    media: media,
    voice: voice,
    userId: target.participant.userId,
    currentUserId: currentUserId,
    localConnectionId: localConnectionId,
  );
  return participant != null && participant.hasScreenShareAudio;
}

bool _isOwnCurrentDeviceTile({
  required bool isCurrentUser,
  required String? participantConnectionId,
  required String? localConnectionId,
}) {
  return isCurrentUser &&
      localConnectionId != null &&
      participantConnectionId == localConnectionId;
}
