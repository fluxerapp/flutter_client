import 'dart:async';

import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_permissions_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_permissions.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/android_screen_share_background.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class PublishPermissions {
  PublishPermissions(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  bool canPublishAudioInChannel() {
    final String? channelId = state.channelId;
    final String? guildId = state.guildId;
    if (channelId == null) {
      return true;
    }
    if (guildId == null) {
      return true;
    }
    if (ref
        .read(stageChannelIndexProvider(readAccountUserId(ref)))
        .isStage(channelId)) {
      return isStageSpeakerState(_ctx.teardown.selfConnectionVoiceState());
    }
    final int? bits = _channelPermissionBits(channelId);
    if (bits == null) {
      return true;
    }
    return hasPermission(bits, PermissionBits.speak);
  }

  int? _channelPermissionBits(String channelId) => ref
      .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
      .getChannelBits(channelId);

  bool canStreamInChannel() {
    final String? channelId = state.channelId;
    final String? guildId = state.guildId;
    if (channelId == null || guildId == null) {
      return true;
    }
    final bool isStage = _ctx.localAudio.isInStageChannel();
    return resolveSelfCanStream(
      isStage: isStage,
      permissionBits: _channelPermissionBits(channelId),
      stageSpeaker:
          isStage &&
          isStageSpeakerState(_ctx.teardown.selfConnectionVoiceState()),
      stageVideoAllowed:
          !isStage || ref.read(stageVideoAllowedProvider(guildId, channelId)),
    );
  }

  bool _hasLocalScreenShareCapture() {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      return mesh.hasScreenShare;
    }
    return state.liveKitRoom?.localParticipant?.getTrackPublicationBySource(
          TrackSource.screenShareVideo,
        ) !=
        null;
  }

  bool _hasLocalCameraCapture() {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      return mesh.local.hasCamera;
    }
    return state.liveKitRoom?.localParticipant?.getTrackPublicationBySource(
          TrackSource.camera,
        ) !=
        null;
  }

  Future<void> enforceStreamPermission({required String reason}) async {
    final String? channelId = state.channelId;
    if (!state.isConnected ||
        channelId == null ||
        _channelPermissionBits(channelId) == null ||
        canStreamInChannel()) {
      return;
    }
    if (!_ctx.screenShare.togglingScreenShare &&
        _hasLocalScreenShareCapture()) {
      talker.info(
        '[Voice] Stopping screen share without permission ($reason).',
      );
      _ctx.screenShare.togglingScreenShare = true;
      try {
        await _ctx.screenShare.disableLocalScreenShare(
          room: state.liveKitRoom,
          participant: state.liveKitRoom?.localParticipant,
        );
        await disableAndroidScreenShareBackground();
        ref.read(activeScreenShareSourceProvider.notifier).set(null);
      } finally {
        _ctx.screenShare.togglingScreenShare = false;
      }
      await _ctx.screenShare.reconcileSelfStreamState(
        reason: 'stream_permission_lost',
      );
    }
    if (!_ctx.togglingVideo && _hasLocalCameraCapture()) {
      talker.info('[Voice] Stopping camera without permission ($reason).');
      _ctx.togglingVideo = true;
      try {
        await _ctx.livekit.setSessionCameraEnabled(enabled: false);
        final VoiceState? vs = _ctx.teardown.selfConnectionVoiceState();
        await _ctx.media.applySelfVoiceState(
          selfMute: vs?.selfMute ?? false,
          selfDeaf: vs?.selfDeaf ?? false,
          selfVideo: false,
        );
      } on Object catch (e) {
        talker.warning('[Voice] Stopping camera without permission failed: $e');
      } finally {
        _ctx.togglingVideo = false;
      }
    }
  }

  Future<void> onChannelPermissionsChanged() async {
    if (!state.isConnected || state.channelId == null) {
      return;
    }
    refreshChannelPermissionsSnapshot();
    await enforceStreamPermission(reason: 'permission_cache_changed');
    final bool canPublish = canPublishAudioInChannel();
    if (canPublish == _ctx.localAudio.lastCanPublishAudio) {
      return;
    }
    _ctx.localAudio.lastCanPublishAudio = canPublish;
    await _ctx.localAudio.reconcileLocalAudioPublish(
      reason: 'permission_cache_changed',
    );
  }

  void refreshChannelPermissionsSnapshot() {
    final String? channelId = state.channelId;
    if (channelId == null) {
      return;
    }
    final VoiceChannelPermissions? next = ref.read(
      voiceChannelPermissionsProvider(channelId),
    );
    if (next == null) {
      return;
    }
    final VoiceChannelPermissions? previous = _ctx.channelPermissions;
    _ctx.channelPermissions = next;
    if (previous != null &&
        previous.canPrioritySpeaker != next.canPrioritySpeaker) {
      talker.debug(
        '[Voice] canPrioritySpeaker changed: ${previous.canPrioritySpeaker} -> '
        '${next.canPrioritySpeaker} (channelId=$channelId)',
      );
    }
  }
}
