import 'dart:async';

import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/connection/media_teardown.dart';
import 'package:fluxer_app/features/voice/utils/connection/transport_recovery.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class TransportRecovery {
  TransportRecovery(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? _deferredServerDisconnectTimer;

  String? pendingServerDisconnectConnectionId;

  int? transportRecoveryGeneration;

  Completer<bool>? _transportRecoveryAttempt;

  void cancelDeferredServerDisconnect() {
    _deferredServerDisconnectTimer?.cancel();
    _deferredServerDisconnectTimer = null;
    pendingServerDisconnectConnectionId = null;
  }

  void scheduleDeferredServerDisconnect(String connectionId) {
    cancelDeferredServerDisconnect();
    if (!state.isConnected && !state.isConnecting) {
      return;
    }
    pendingServerDisconnectConnectionId = connectionId;
    _deferredServerDisconnectTimer = Timer(
      kDeferredServerDisconnectDuration,
      () {
        if (pendingServerDisconnectConnectionId != connectionId) {
          return;
        }
        if (state.activeConnectionId != connectionId) {
          return;
        }
        if (!state.isConnected) {
          return;
        }
        talker.info(
          '[Voice] Deferred server disconnect executing '
          '(connectionId=$connectionId).',
        );
        unawaited(_ctx.teardown.leaveVoice(endCall: false));
      },
    );
  }

  void onLiveKitTransportLost({required Room room, DisconnectReason? reason}) {
    final String? channelId = state.channelId;
    final bool recover =
        voiceTransportLossAction(
              reason,
              gatewayConnected:
                  ref.read(gatewayConnectionProvider).state ==
                  GatewayState.connected,
            ) ==
            VoiceTransportLossAction.recover &&
        identical(state.liveKitRoom, room) &&
        state.isConnected &&
        channelId != null &&
        channelId.isNotEmpty;
    if (!recover) {
      _ctx.connection.runVoiceAsync(
        () => _ctx.teardown.leaveVoice(endCall: false),
        label: 'leave after disconnect',
      );
      return;
    }
    recoverTransport(channelId: channelId, reason: reason);
  }

  void recoverTransport({required String channelId, DisconnectReason? reason}) {
    _ctx.connection.runVoiceAsync(
      () => _recoverLiveKitTransport(channelId: channelId, reason: reason),
      label: 'recover voice transport',
    );
  }

  void rejoinUnderCurrentSession() {
    final String? channelId = state.channelId;
    if (!state.isConnected ||
        state.mesh != null ||
        channelId == null ||
        channelId.isEmpty) {
      return;
    }
    talker.info(
      '[Voice] Rejoining voice under the new gateway session '
      '(channelId=$channelId).',
    );
    _ctx.connection.runVoiceAsync(
      () => _recoverLiveKitTransport(
        channelId: channelId,
        releaseConnectionId: state.activeConnectionId,
      ),
      label: 'rejoin voice under new session',
    );
  }

  Future<bool> waitForGateway() async {
    final GatewayConnection gateway = ref.read(gatewayConnectionProvider);
    if (gateway.state == GatewayState.connected) {
      return true;
    }
    final bool connected = await gateway.stateChanges
        .map((GatewayState state) => state == GatewayState.connected)
        .firstWhere((bool connected) => connected, orElse: () => false)
        .timeout(kVoiceTransportRecoveryGatewayWait, onTimeout: () => false);
    if (connected) {
      await Future<void>.delayed(kVoiceTransportRecoveryDelays.first);
    }
    return connected;
  }

  void completeTransportRecoveryAttempt({required bool success}) {
    final Completer<bool>? pending = _transportRecoveryAttempt;
    _transportRecoveryAttempt = null;
    if (pending != null && !pending.isCompleted) {
      pending.complete(success);
    }
  }

  void clearE2eeSyncCache() {
    _ctx.e2ee.lastSyncedE2eeRoom = null;
    _ctx.e2ee.lastSyncedE2eeEnabled = null;
  }

  Future<void> resetRecoveryConnectAttempt({required String reason}) async {
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    _ctx.audioRoutes.detachMediaDeviceChangeListener();
    _ctx.roomEvents.detachRoomEventsListener();
    _ctx.media.detachLocalParticipantListener();
    final Room? room = _ctx.managedLiveKitRoom ?? state.liveKitRoom;
    _ctx.managedLiveKitRoom = null;
    final VoiceTransport? transport = _ctx.managedTransport;
    _ctx.managedTransport = null;
    clearE2eeSyncCache();
    if (room != null || transport != null) {
      _ctx.screenShare.resetForReplacedTransport();
    }
    state = state.copyWith(
      isConnecting: true,
      isConnected: false,
      isReconnecting: true,
      clearRoom: true,
      clearE2eeKey: true,
      clearActiveConnectionId: true,
    );
    completeTransportRecoveryAttempt(success: false);
    if (room != null || transport != null) {
      await waitForVoiceMediaWidgetsToRelease();
      await drainVoiceMediaHandoffs(ref);
    }
    await transport?.close();
    if (room != null) {
      await _ctx.teardown.disconnectAndDisposeRoom(room, reason: reason);
    }
  }

  Future<void> _recoverLiveKitTransport({
    required String channelId,
    DisconnectReason? reason,
    String? releaseConnectionId,
  }) async {
    final String? guildId = normalizeVoiceGuildId(state.guildId);
    final VoiceState? self = _ctx.teardown.selfConnectionVoiceState();
    final bool selfMute = self?.selfMute ?? _ctx.pendingSelfMute;
    final bool selfDeaf = self?.selfDeaf ?? _ctx.pendingSelfDeaf;
    final int recovery = ++_ctx.connectGeneration;
    transportRecoveryGeneration = recovery;
    logVoiceLifecycle(
      'transport_recovery_start',
      connectGeneration: recovery,
      channelId: channelId,
      connectionId: state.activeConnectionId,
      reason: reason?.name ?? 'unknown',
    );
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    cancelDeferredServerDisconnect();
    _ctx.startWithVideoAfterConnect =
        self?.selfVideo ??
        state.liveKitRoom?.localParticipant?.isCameraEnabled() ??
        state.transport?.isCameraOn ??
        false;
    _ctx.connection.syncPendingSelfAudioFlags(
      selfMute: selfMute,
      selfDeaf: selfDeaf,
    );
    _ctx.expectedGuildId = guildId;
    _ctx.expectedChannelId = channelId;
    await resetRecoveryConnectAttempt(reason: 'transport_lost');
    if (releaseConnectionId != null && guildId != null) {
      _ctx.teardown.sendVoiceDisconnectState(
        guildId: guildId,
        connectionId: releaseConnectionId,
      );
    }
    bool isCurrent() =>
        ref.mounted &&
        _ctx.connectGeneration == recovery &&
        transportRecoveryGeneration == recovery;
    for (final Duration delay in kVoiceTransportRecoveryDelays) {
      await Future<void>.delayed(delay);
      if (!isCurrent()) {
        return;
      }
      final bool gatewayReady = await waitForGateway();
      if (!isCurrent()) {
        return;
      }
      if (!gatewayReady) {
        break;
      }
      final GatewayConnection gateway = ref.read(gatewayConnectionProvider);
      final Completer<bool> attempt = Completer<bool>();
      _transportRecoveryAttempt = attempt;
      _ctx.expectedGuildId = guildId;
      _ctx.expectedChannelId = channelId;
      final DirectConsentState consent = ref.read(directConsentProvider);
      final bool p2p = consent.isAgreed(channelId);
      final bool sent = gateway.updateVoiceState(
        GatewayVoiceStateUpdate(
          guildId: guildId,
          channelId: channelId,
          selfMute: _ctx.pendingSelfMute,
          selfDeaf: _ctx.pendingSelfDeaf,
          selfVideo: false,
          selfStream: false,
          isMobile: isFluxerNativeMobileOs,
          p2p: p2p ? true : null,
          p2pSequence: p2p ? consent.sequence : null,
        ),
      );
      if (!sent) {
        completeTransportRecoveryAttempt(success: false);
        continue;
      }
      talker.info(
        '[Voice] Rejoining voice after transport loss '
        '(channelId=$channelId, generation=$recovery).',
      );
      bool recovered = await attempt.future.timeout(
        kVoiceTransportRecoveryAttemptTimeout,
        onTimeout: () => false,
      );
      if (!recovered &&
          isCurrent() &&
          (_ctx.connectLiveKitInFlight != null || state.transport != null) &&
          !attempt.isCompleted) {
        recovered = await attempt.future.timeout(
          kLiveKitConnectWatchdogDuration,
          onTimeout: () => false,
        );
      }
      if (recovered) {
        return;
      }
      if (!isCurrent()) {
        return;
      }
      if (_ctx.connectLiveKitInFlight != null ||
          _ctx.connection.hasTransport()) {
        await resetRecoveryConnectAttempt(reason: 'transport_recovery_retry');
      }
    }
    if (!isCurrent()) {
      return;
    }
    transportRecoveryGeneration = null;
    talker.warning(
      '[Voice] Voice transport recovery gave up (channelId=$channelId).',
    );
    final VoiceConnectFailure? failure = _ctx.connection.failureOnEngine(
      VoiceConnectFailure.transportLost,
    );
    await _ctx.teardown.leaveVoice(endCall: false);
    state = state.copyWith(
      errorMessage: kVoiceSessionErrorTransportFailed,
      connectFailed: failure == null ? null : true,
      connectFailedTarget: failure == null
          ? null
          : VoiceConnectFailedTarget(
              channelId: channelId,
              guildId: guildId,
              failure: failure,
            ),
    );
  }
}
