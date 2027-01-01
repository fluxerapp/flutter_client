import 'dart:async';

import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MeshLink {
  MeshLink(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? _conversionTimer;

  void cancelConversion() {
    _conversionTimer?.cancel();
    _conversionTimer = null;
  }

  Future<void> connectMesh({
    required VoiceServerP2pUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    final bool replaced = await _ctx.transports.replaceCurrent(
      connectionId: event.connectionId,
      channelId: resolvedChannelId,
      isCurrent: _ctx.transports.claim(attempt),
    );
    if (!replaced) {
      return;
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
    final bool attached = await _ctx.transports.attach(
      mesh,
      attempt: attempt,
      guildId: resolvedGuildId,
    );
    if (!attached) {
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
    _ctx.transports.onConnected(mesh, attempt: attempt);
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
      cancelConversion();
      if (change.added > 0 || change.removed > 0) {
        _ctx.transports.playSound(
          change.added > 0 ? FluxerSfxClip.userJoin : FluxerSfxClip.userLeave,
        );
      }
      return;
    }
    _conversionTimer ??= Timer(kMeshConversionTimeoutDuration, () {
      _conversionTimer = null;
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
}
