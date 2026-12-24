import 'dart:async';

import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/connection/media_teardown.dart';
import 'package:fluxer_app/features/voice/utils/connection/server_update_decision.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MeshLink {
  MeshLink(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? meshConversionTimer;

  Future<void> connectMesh({
    required VoiceServerP2pUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    while (_ctx.connectLiveKitInFlight != null) {
      await _ctx.connectLiveKitInFlight;
      if (attempt != _ctx.connectGeneration) {
        return;
      }
    }
    while (_ctx.hotSwap.regionHotSwapInFlight != null) {
      await _ctx.hotSwap.regionHotSwapInFlight;
      if (attempt != _ctx.connectGeneration) {
        return;
      }
    }
    final String? moveFromChannelId = _ctx.voiceMovePreviousChannelId;
    _ctx.voiceMovePreviousChannelId = null;
    await _ctx.teardown.disconnectRoomOnly(
      skipGatewayDisconnect: !shouldSendVoiceDisconnectForReplacedRoom(
        state: state,
        incomingConnectionId: event.connectionId,
      ),
      releaseAudioSession: false,
      replacing: true,
    );
    if (attempt != _ctx.connectGeneration) {
      return;
    }
    if (moveFromChannelId != null &&
        moveFromChannelId.isNotEmpty &&
        moveFromChannelId != resolvedChannelId) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.userMove,
        ),
      );
    }
    final String? resolvedGuildId =
        normalizeVoiceGuildId(event.guildId) ?? _ctx.expectedGuildId;
    final VoiceMeshTransport mesh = VoiceMeshTransport(
      connectionId: event.connectionId,
      userId: ref.read(currentUserIdProvider),
      guildId: resolvedGuildId,
      channelId: resolvedChannelId,
      iceServers: event.iceServers,
      sendSignal:
          ({
            required String? guildId,
            required String channelId,
            required String to,
            required Map<String, Object?> data,
          }) => ref
              .read(gatewayConnectionProvider)
              .sendVoiceSignal(
                guildId: guildId,
                channelId: channelId,
                to: to,
                data: data,
              ),
      onRemoteAudioTrack: (String userId) {
        unawaited(_ctx.remoteAudio.applyParticipantVolume(userId));
      },
    );
    _ctx.managedMesh = mesh;
    _ctx.activeConnectionGuildId = resolvedGuildId;
    _ctx.boundRoomAttemptId = attempt;
    _ctx.intentionalLiveKitTeardown = false;
    state = state.copyWith(
      isConnecting: true,
      isReconnecting: false,
      activeConnectionId: event.connectionId,
      mesh: mesh,
      channelId: resolvedChannelId,
      guildId: resolvedGuildId,
    );
    await _ctx.teardown.acquireVoiceAudioSession();
    if (attempt != _ctx.connectGeneration || !identical(state.mesh, mesh)) {
      return;
    }
    mesh.syncRoster(
      ref.read(voiceStatesMapProvider(readAccountUserId(ref))).values,
    );
    logVoiceLifecycle(
      'mesh_connected',
      connectGeneration: attempt,
      channelId: resolvedChannelId,
      connectionId: event.connectionId,
    );
    _ctx.livekit.onTransportConnected(
      attempt: attempt,
      resolvedChannelId: resolvedChannelId,
      resolvedGuildId: resolvedGuildId,
      connectionId: event.connectionId,
      localParticipant: mesh.local,
    );
    if (_ctx.startWithVideoAfterConnect) {
      _ctx.startWithVideoAfterConnect = false;
      unawaited(_ctx.livekit.enableCameraAfterConnect(attempt: attempt));
    }
  }

  Future<void> closeMesh(VoiceMeshTransport mesh) async {
    meshConversionTimer?.cancel();
    meshConversionTimer = null;
    if (identical(_ctx.managedMesh, mesh)) {
      _ctx.managedMesh = null;
    }
    if (identical(state.mesh, mesh)) {
      state = state.copyWith(clearRoom: true);
      await waitForVoiceMediaWidgetsToRelease();
      await drainVoiceMediaHandoffs(ref);
    }
    await mesh.close();
  }

  void syncMeshRoster(Map<String, VoiceState> voiceStates) {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh == null || !state.isConnected) {
      return;
    }
    final ({int added, int removed}) change = mesh.syncRoster(
      voiceStates.values,
    );
    final VoiceState? own = voiceStates[mesh.connectionId];
    if (own == null || own.channelId != mesh.channelId) {
      return;
    }
    if (own.p2p) {
      meshConversionTimer?.cancel();
      meshConversionTimer = null;
      if (change.added > 0 || change.removed > 0) {
        unawaited(
          playFluxerSoundEffect(
            prefs: ref.read(soundPreferencesProvider),
            sfx: ref.read(fluxerSfxProvider),
            clip: change.added > 0
                ? FluxerSfxClip.userJoin
                : FluxerSfxClip.userLeave,
          ),
        );
      }
      return;
    }
    meshConversionTimer ??= Timer(kMeshConversionTimeoutDuration, () {
      meshConversionTimer = null;
      if (!identical(state.mesh, mesh)) {
        return;
      }
      talker.warning(
        '[Voice] Standard call did not start '
        '${kMeshConversionTimeoutDuration.inSeconds}s after leaving P2P.',
      );
      unawaited(_leaveAfterFailedConversion());
    });
  }

  Future<void> _leaveAfterFailedConversion() async {
    await _ctx.teardown.leaveVoice(endCall: false);
    state = state.copyWith(errorMessage: kVoiceSessionErrorTransportFailed);
  }

  void handleVoiceSignal(VoiceSignalEvent event) {
    state.mesh?.handleSignal(event);
  }

  void handleGatewayResumed() {
    state.mesh?.handleGatewayResumed();
  }

  void switchToStandardCall() {
    final VoiceSessionState s = state;
    if (s.mesh == null || !s.isConnected || s.channelId == null) {
      return;
    }
    final VoiceState? current = _ctx.teardown.selfConnectionVoiceState();
    talker.info('[Voice] Switching P2P call to a standard call.');
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: s.channelId,
            selfMute: current?.selfMute ?? false,
            selfDeaf: current?.selfDeaf ?? false,
            selfVideo: current?.selfVideo ?? false,
            selfStream: current?.selfStream ?? false,
            connectionId: s.activeConnectionId,
            isMobile: isFluxerNativeMobileOs,
            p2p: false,
          ),
        );
  }

  Future<void> applyMeshSettingsChange(
    VoiceMeshTransport mesh,
    VoiceSettingsState next, {
    required bool audioChanged,
    required bool inputVolumeChanged,
    required bool cameraChanged,
    required bool screenShareQualityChanged,
  }) async {
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    final double inputGain = inputVoiceVolumePercentToGain(next.inputVolume);
    if (audioChanged) {
      await mesh.refreshMicrophone(
        options: applicator.buildAudioCaptureOptions(next),
        inputGain: inputGain,
      );
    } else if (inputVolumeChanged) {
      await mesh.applyInputGain(inputGain);
    }
    if (cameraChanged) {
      try {
        await mesh.applyCameraOptions(
          applicator.buildCameraCaptureOptions(next),
        );
      } finally {
        await _ctx.media.reportLostMeshCamera();
      }
    }
    if (screenShareQualityChanged) {
      await mesh.applyScreenShareTarget(
        options: applicator.buildScreenShareCaptureOptions(next),
        target: (VideoDimensions? source) =>
            applicator.screenShareTarget(next, source: source),
      );
    }
  }
}
