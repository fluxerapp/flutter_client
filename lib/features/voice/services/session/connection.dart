import 'dart:async';

import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/mature_content/utils/channel_gate_navigator.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/callkit_engine_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/join_permissions.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_join_guard.dart';
import 'package:fluxer_app/features/voice/utils/connection/join_timing.dart';
import 'package:fluxer_app/features/voice/utils/connection/server_update_decision.dart';
import 'package:fluxer_app/features/voice/utils/connection/transport_recovery.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/android_screen_share_background.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class VoiceConnection {
  VoiceConnection(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  void runVoiceAsync(Future<void> Function() body, {String? label}) {
    unawaited(() async {
      try {
        await body();
      } on Object catch (error, stackTrace) {
        final String tag = label ?? 'async voice work';
        final String message = '[Voice] $tag: $error';
        if (isTransientNetworkError(error)) {
          talker.debug(message, error, stackTrace);
        } else {
          talker.warning(message, error, stackTrace);
        }
      }
    }());
  }

  bool isTransportConnected() {
    final VoiceTransport? transport = state.transport;
    if (transport != null) {
      return transport.isConnected;
    }
    final Room? room = state.liveKitRoom;
    return room != null && room.connectionState == ConnectionState.connected;
  }

  bool _isTransportLive() {
    if (isTransportConnected()) {
      return true;
    }
    if (state.transport?.isReconnecting ?? false) {
      return true;
    }
    final Room? room = state.liveKitRoom;
    return room != null && room.connectionState == ConnectionState.reconnecting;
  }

  bool _isRecoveringTransportFor(String channelId) {
    final int? recovery = _ctx.recovery.transportRecoveryGeneration;
    return recovery != null &&
        recovery == _ctx.connectGeneration &&
        state.channelId == channelId;
  }

  bool isIntentionalTeardown(Room room) {
    return _ctx.intentionalLiveKitTeardown ||
        _ctx.roomsInTeardown.contains(room);
  }

  bool hasTransport() => state.liveKitRoom != null || state.transport != null;

  bool shouldDeferWebRtcMediaWork(String operation) {
    if (!readVoiceWebRtcEngineSuppressed(ref)) {
      return false;
    }
    talker.debug(
      '[Voice] Deferred $operation: CallKit WebRTC engine suppressed.',
    );
    return true;
  }

  bool hasLiveConnectionToChannel(
    String channelId, {
    bool includeReconnecting = false,
  }) {
    return voiceSessionHasLiveConnection(
      state: state,
      channelId: channelId,
      hasLiveKitRoom: hasTransport(),
      isRoomConnected: includeReconnecting
          ? _isTransportLive()
          : isTransportConnected(),
    );
  }

  bool _shouldSkipDuplicateJoin(String channelId) {
    return shouldSkipVoiceChannelJoin(
      state: state,
      channelId: channelId,
      hasLiveKitRoom: hasTransport(),
      isRoomConnected: _isTransportLive(),
      expectedChannelId: _ctx.expectedChannelId,
      liveKitConnectInFlight: _ctx.connectLiveKitInFlight != null,
    );
  }

  Future<void> _clearStaleVoiceSessionIfNeeded(String channelId) async {
    if (_isRecoveringTransportFor(channelId)) {
      return;
    }
    if (!shouldClearStaleVoiceSession(
      state: state,
      channelId: channelId,
      hasLiveKitRoom: hasTransport(),
      isRoomConnected: _isTransportLive(),
      expectedChannelId: _ctx.expectedChannelId,
      liveKitConnectInFlight: _ctx.connectLiveKitInFlight != null,
    )) {
      return;
    }
    talker.warning(
      '[Voice] Clearing stale voice session before reconnect '
      '(channelId=$channelId, isConnected=${state.isConnected}, '
      'isConnecting=${state.isConnecting}, '
      'room=${state.liveKitRoom?.connectionState.name ?? 'null'}).',
    );
    await _ctx.teardown.leaveVoice(endCall: false);
  }

  Future<void> handleLiveKitConnectFailure({
    required int generation,
    required String errorMessage,
    required String reason,
    String? failedChannelId,
    VoiceConnectFailure? failure,
  }) async {
    if (generation != _ctx.connectGeneration) {
      return;
    }
    if (_ctx.recovery.transportRecoveryGeneration == generation) {
      await _ctx.recovery.resetRecoveryConnectAttempt(reason: reason);
      return;
    }
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    _ctx.watchdogs.cancelConnectWatchdog();
    final int failedGeneration = ++_ctx.connectGeneration;
    _ctx.expectedGuildId = null;
    _ctx.expectedChannelId = null;
    _ctx.pendingRingAfterConnect = false;
    _ctx.pendingRingSilently = false;
    _ctx.outboundRingRecipients = null;
    resetPendingSelfAudioFlags();
    final String? channelId = failedChannelId ?? state.channelId;
    final String? guildId = state.guildId;
    final String? connectionId = state.activeConnectionId;
    if (channelId != null) {
      _ctx.livekit.clearOutgoingCallInitiator(channelId);
    }
    _ctx.audioRoutes.detachMediaDeviceChangeListener();
    _ctx.roomEvents.detachRoomEventsListener();
    _ctx.media.detachLocalParticipantListener();
    final Room? roomToDisconnect = _ctx.managedLiveKitRoom ?? state.liveKitRoom;
    _ctx.managedLiveKitRoom = null;
    final VoiceTransport? transport = _ctx.managedTransport;
    if (transport != null || roomToDisconnect != null) {
      _ctx.teardown.sendVoiceDisconnectState(
        guildId: guildId,
        connectionId: connectionId,
      );
      if (transport != null) {
        await _ctx.transports.close(transport);
      }
      if (roomToDisconnect != null) {
        await _ctx.teardown.prepareVoiceMediaTeardownBeforeRoomDisconnect();
        await _ctx.teardown.disconnectAndDisposeRoom(
          roomToDisconnect,
          reason: reason,
        );
      }
      await _ctx.teardown.releaseAndroidRouteIfCurrent(failedGeneration);
      if (!ref.mounted || failedGeneration != _ctx.connectGeneration) {
        return;
      }
    }
    state = state.copyWith(
      isConnecting: false,
      isConnected: false,
      isReconnecting: false,
      errorMessage: errorMessage,
      clearRoom: true,
      clearActiveConnectionId: true,
      clearE2eeKey: true,
      connectFailed: true,
      connectFailedTarget: channelId == null
          ? null
          : VoiceConnectFailedTarget(
              channelId: channelId,
              guildId: guildId,
              failure: failure,
            ),
      guildId: guildId,
      channelId: channelId,
    );
  }

  VoiceConnectFailure? failureOnEngine(VoiceConnectFailure failure) =>
      ref.read(expectsEngineProvider) ? failure : null;

  void resetPendingSelfAudioFlags() {
    final local = ref.read(localVoiceStateProvider);
    _ctx.pendingSelfMute = local.selfMute;
    _ctx.pendingSelfDeaf = local.selfDeaf;
  }

  void syncPendingSelfAudioFlags({
    required bool selfMute,
    required bool selfDeaf,
  }) {
    _ctx.pendingSelfMute = selfMute;
    _ctx.pendingSelfDeaf = selfDeaf;
  }

  EffectiveAudioState effectiveAudioStateForSelfConnection() {
    return effectiveAudioStateFromVoiceState(
      voiceState: _ctx.teardown.selfConnectionVoiceState(),
      fallbackSelfMute: _ctx.pendingSelfMute,
      fallbackSelfDeaf: _ctx.pendingSelfDeaf,
    );
  }

  Future<void> reconcileRemoteAudioForSelfConnection({
    required String reason,
  }) async {
    final EffectiveAudioState audio = effectiveAudioStateForSelfConnection();
    await _ctx.remoteAudio.reconcileRemoteAudioSubscriptions(
      deaf: audio.effectiveDeaf,
      reason: reason,
    );
  }

  void reportJoinError(String errorMessage) {
    final String? channelId = state.channelId ?? _ctx.expectedChannelId;
    final String? guildId = state.guildId ?? _ctx.expectedGuildId;
    state = state.copyWith(
      errorMessage: errorMessage,
      isConnecting: false,
      isConnected: false,
      connectFailed: channelId != null,
      connectFailedTarget: channelId == null
          ? null
          : VoiceConnectFailedTarget(channelId: channelId, guildId: guildId),
    );
  }

  Future<void> retryFailedVoiceConnection() async {
    final VoiceConnectFailedTarget? target = state.connectFailedTarget;
    if (target == null) {
      return;
    }
    state = state.copyWith(
      clearError: true,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
    );
    await connectToVoiceChannel(
      guildId: target.guildId,
      channelId: target.channelId,
      forceJoin: true,
      skipChannelGate: true,
      p2p: ref.read(directConsentProvider).isAgreed(target.channelId),
    );
  }

  void dismissFailedVoiceConnection() {
    if (!state.connectFailed) {
      return;
    }
    state = state.copyWith(
      clearError: true,
      clearChannel: !state.isInVoice,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
    );
  }

  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) async {
    _ctx.startWithVideoAfterConnect = false;
    talker.info(
      '[Voice] Join requested (guildId=$guildId, channelId=$channelId, '
      'startOutgoingCall=$startOutgoingCall, forceJoin=$forceJoin, '
      'p2p=$p2p).',
    );
    final Future<void>? leaving = _ctx.leaveVoiceInFlight;
    if (leaving != null) {
      await leaving;
      if (!ref.mounted) {
        return false;
      }
    }
    if (forceJoin) {
      await _clearStaleVoiceSessionIfNeeded(channelId);
      if (hasLiveConnectionToChannel(channelId, includeReconnecting: true) ||
          _isRecoveringTransportFor(channelId)) {
        talker.info(
          '[Voice] Force join skipped: already live on channelId=$channelId.',
        );
        return true;
      }
      if (voiceSessionIsJoinInFlight(
        state: state,
        channelId: channelId,
        expectedChannelId: _ctx.expectedChannelId,
        liveKitConnectInFlight: _ctx.connectLiveKitInFlight != null,
      )) {
        talker.warning(
          '[Voice] Force join: clearing in-flight session for '
          'channelId=$channelId.',
        );
        await _ctx.teardown.leaveVoice(endCall: false);
      }
    } else if (_shouldSkipDuplicateJoin(channelId)) {
      if (hasLiveConnectionToChannel(channelId, includeReconnecting: true)) {
        talker.info(
          '[Voice] Join skipped: already connected to channelId=$channelId.',
        );
      } else {
        talker.info(
          '[Voice] Join skipped: join already in progress for '
          'channelId=$channelId.',
        );
      }
      return false;
    }
    if (!forceJoin) {
      await _clearStaleVoiceSessionIfNeeded(channelId);
    }
    final bool isGuildVoiceJoin = guildId != null && guildId.isNotEmpty;
    final VoiceJoinEligibility eligibility = readCachedVoiceJoinEligibility(
      ref,
      guildId: guildId,
      channelId: channelId,
    );
    if (!eligibility.canJoin) {
      talker.warning(
        '[Voice] Join aborted: not eligible to join '
        '(channelId=$channelId, guildId=$guildId).',
      );
      state = state.copyWith(
        errorMessage: switch (eligibility.blockReason) {
          VoiceJoinBlockReason.timedOut => kVoiceSessionErrorTimedOut,
          VoiceJoinBlockReason.unclaimed =>
            isGuildVoiceJoin
                ? kVoiceSessionErrorUnclaimed
                : kVoiceSessionErrorUnclaimedDirectCall,
          VoiceJoinBlockReason.userLimit => kVoiceSessionErrorUserLimit,
          VoiceJoinBlockReason.noPermission =>
            kVoiceSessionErrorNoConnectPermission,
          null =>
            isGuildVoiceJoin
                ? kVoiceSessionErrorNoConnectPermission
                : kVoiceSessionErrorDirectCallNotEligible,
        },
      );
      return false;
    }
    if (!skipChannelGate &&
        await isChannelGateBlocking(
          container: ref.container,
          channelId: channelId,
        )) {
      talker.info(
        '[Voice] Join aborted: content warning gate required '
        '(channelId=$channelId).',
      );
      return false;
    }
    final DateTime now = DateTime.now();
    if (!forceJoin &&
        _ctx.lastConnectRequestAt != null &&
        now.difference(_ctx.lastConnectRequestAt!) <
            const Duration(seconds: 1)) {
      talker.warning(
        '[Voice] Connect request throttled (< 1s since last attempt).',
      );
      return false;
    }
    final GatewayConnection gateway = ref.read(gatewayConnectionProvider);
    if (gateway.state != GatewayState.connected) {
      talker.warning(
        '[Voice] Cannot join voice: gateway state is '
        '${gateway.state.name} (${GatewayState.connected.name} '
        'required). Voice join opcode was not sent — no '
        '`VOICE_SERVER_UPDATE` will follow.',
      );
      state = state.copyWith(
        errorMessage: kVoiceSessionErrorGatewayReconnecting,
      );
      return false;
    }
    if (_ctx.preJoinPermissionsInFlight) {
      talker.info(
        '[Voice] Join skipped: pre-join permissions in progress '
        '(channelId=$channelId).',
      );
      return false;
    }
    _ctx.preJoinPermissionsInFlight = true;
    bool joinMicrophoneGranted = false;
    bool joinCameraGranted = false;
    try {
      joinMicrophoneGranted = await requestVoiceJoinMediaPermissionGranted(
        SystemPermissionKind.microphone,
      );
      if (joinMicrophoneGranted) {
        await requestVoiceBluetoothPermissionOnce();
      }
      if (initialSelfVideo) {
        joinCameraGranted = await requestVoiceJoinMediaPermissionGranted(
          SystemPermissionKind.camera,
        );
      }
    } finally {
      _ctx.preJoinPermissionsInFlight = false;
    }
    if (!ref.mounted) {
      return false;
    }
    if (gateway.state != GatewayState.connected) {
      talker.warning('[Voice] Join aborted: gateway dropped before the join.');
      state = state.copyWith(
        errorMessage: kVoiceSessionErrorGatewayReconnecting,
      );
      return false;
    }
    _ctx.lastConnectRequestAt = now;
    _ctx.startWithVideoAfterConnect = joinCameraGranted;
    final local = ref.read(localVoiceStateProvider);
    bool resolvedSelfMute = initialSelfDeaf || initialSelfMute;
    bool resolvedSelfDeaf = initialSelfDeaf;
    if (!initialSelfMute && !initialSelfDeaf) {
      resolvedSelfMute = local.selfDeaf || local.selfMute;
      resolvedSelfDeaf = local.selfDeaf;
    }
    if (guildId != null) {
      final int? permissionBits = ref
          .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
          .getChannelBits(channelId);
      if (permissionBits != null &&
          !hasPermission(permissionBits, PermissionBits.speak)) {
        resolvedSelfMute = true;
      }
    }
    if (!joinMicrophoneGranted) {
      if (!resolvedSelfMute) {
        unawaited(
          handleMediaPermissionBlocked(MediaPermissionBlockedKind.microphone),
        );
      }
      resolvedSelfMute = true;
    }
    if (initialSelfVideo && !joinCameraGranted) {
      unawaited(
        handleMediaPermissionBlocked(MediaPermissionBlockedKind.camera),
      );
    }
    _ctx.pendingSelfMute = resolvedSelfMute;
    _ctx.pendingSelfDeaf = resolvedSelfDeaf;
    _ctx.mutedBeforeDeafen = false;
    _ctx.connectGeneration++;
    logVoiceLifecycle(
      'connect_requested',
      connectGeneration: _ctx.connectGeneration,
      channelId: channelId,
      reason: forceJoin ? 'force_join' : 'join',
    );
    _ctx.voiceMovePreviousChannelId =
        state.isConnected &&
            state.channelId != null &&
            state.channelId != channelId
        ? state.channelId
        : null;
    _ctx.expectedGuildId = normalizeVoiceGuildId(guildId);
    _ctx.expectedChannelId = channelId;
    _ctx.pendingRingAfterConnect = startOutgoingCall;
    _ctx.pendingRingSilently = startOutgoingCall && ringSilently;
    if (startOutgoingCall && !ringSilently) {
      _ctx.outboundRingRecipients =
          outboundRingRecipients == null || outboundRingRecipients.isEmpty
          ? null
          : List<String>.from(outboundRingRecipients);
    } else {
      _ctx.outboundRingRecipients = null;
    }
    if (startOutgoingCall) {
      ref
          .read(
            outgoingVoiceCallInitiatorProvider(readAccountUserId(ref)).notifier,
          )
          .markInitiated(
            channelId: channelId,
            outboundRingRecipients: outboundRingRecipients ?? const [],
          );
    }
    state = state.copyWith(
      isConnecting: true,
      isConnected: false,
      clearError: true,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
      guildId: _ctx.expectedGuildId,
      channelId: channelId,
    );
    _ctx.joinTiming = VoiceJoinTiming(channelId: channelId);
    _ctx.joinTiming?.mark('opcode');
    final bool selfMute = resolvedSelfMute;
    final bool selfDeaf = resolvedSelfDeaf;
    ref
        .read(directConsentProvider.notifier)
        .joinChannel(channelId, agreed: p2p);
    final bool joinSent = gateway.updateVoiceState(
      GatewayVoiceStateUpdate(
        guildId: _ctx.expectedGuildId,
        channelId: channelId,
        selfMute: selfMute,
        selfDeaf: selfDeaf,
        selfVideo: false,
        selfStream: false,
        isMobile: isFluxerNativeMobileOs,
        p2p: p2p ? true : null,
        p2pSequence: p2p ? ref.read(directConsentProvider).sequence : null,
      ),
    );
    talker.info(
      '[Voice] Voice join opcode sent (channelId=$channelId, '
      'guildId=${_ctx.expectedGuildId}, generation=${_ctx.connectGeneration}).',
    );
    if (!joinSent) {
      talker.warning(
        '[Voice] Voice join opcode dropped (gateway disconnected between '
        'check and send, state=${gateway.state}).',
      );
      _ctx.connectGeneration--;
      _ctx.expectedGuildId = null;
      _ctx.expectedChannelId = null;
      _ctx.pendingRingAfterConnect = false;
      _ctx.pendingRingSilently = false;
      _ctx.outboundRingRecipients = null;
      _ctx.startWithVideoAfterConnect = false;
      _ctx.voiceMovePreviousChannelId = null;
      _ctx.livekit.clearOutgoingCallInitiator(channelId);
      state = state.copyWith(
        isConnecting: false,
        isConnected: false,
        errorMessage: kVoiceSessionErrorGatewayReconnecting,
        clearChannel: true,
        clearActiveConnectionId: true,
        clearRoom: true,
      );
      return false;
    }
    _ctx.watchdogs.armConnectWatchdog(_ctx.connectGeneration);
    prefetchVoiceParticipantsForChannel(
      ref,
      guildId: _ctx.expectedGuildId,
      channelId: channelId,
    );
    return true;
  }

  String? _acceptedVoiceServerChannelId({
    required String? guildId,
    required String? channelId,
  }) {
    final String? expectedChannelId = _ctx.expectedChannelId;
    if (expectedChannelId == null) {
      talker.warning(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: no expected channel '
        '(event guildId=$guildId channelId=$channelId).',
      );
      return null;
    }
    final String resolvedChannelId = channelId ?? expectedChannelId;
    if (resolvedChannelId != expectedChannelId) {
      talker.warning(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: channelId mismatch '
        '(expected=$expectedChannelId, '
        'resolved=$resolvedChannelId, '
        'event.channelId=$channelId).',
      );
      return null;
    }
    final String? expectedGuildNorm = normalizeVoiceGuildId(
      _ctx.expectedGuildId,
    );
    final String? incomingGuildNorm = normalizeVoiceGuildId(guildId);
    final bool guildMatches =
        expectedGuildNorm == incomingGuildNorm ||
        expectedGuildNorm == null ||
        incomingGuildNorm == null;
    if (!guildMatches) {
      talker.warning(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: guildId mismatch '
        '(expected=${_ctx.expectedGuildId}, event=$guildId, '
        'channel expected=$expectedChannelId, '
        'event channel=$channelId).',
      );
      return null;
    }
    if (expectedGuildNorm == null && incomingGuildNorm != null) {
      talker.info(
        '[Voice] Accepting VOICE_SERVER_UPDATE guild from server for '
        'null-guild join (channelId=$resolvedChannelId, '
        'guildId=$incomingGuildNorm).',
      );
    } else if (expectedGuildNorm != null && incomingGuildNorm == null) {
      talker.debug(
        '[Voice] Accepting VOICE_SERVER_UPDATE with omitted guild_id; '
        'using expected guildId=$expectedGuildNorm '
        '(channelId=$resolvedChannelId).',
      );
    }
    return resolvedChannelId;
  }

  void _adoptServerVoiceMove({
    required String? guildId,
    required String? channelId,
  }) {
    if (channelId == null ||
        !isServerInitiatedVoiceMove(
          state: state,
          expectedGuildId: normalizeVoiceGuildId(_ctx.expectedGuildId),
          expectedChannelId: _ctx.expectedChannelId,
          incomingGuildId: normalizeVoiceGuildId(guildId),
          incomingChannelId: channelId,
        )) {
      return;
    }
    talker.info(
      '[Voice] VOICE_SERVER_UPDATE: server moved this connection '
      '(from=${state.channelId}, to=$channelId).',
    );
    _ctx.connectGeneration++;
    _ctx.voiceMovePreviousChannelId = state.channelId;
    _ctx.expectedChannelId = channelId;
    state = voiceSessionStateAfterServerMove(
      state: state,
      channelId: channelId,
    );
    prefetchVoiceParticipantsForChannel(
      ref,
      guildId: _ctx.expectedGuildId,
      channelId: channelId,
    );
  }

  void _onServerDetailsMissing(String channelId) {
    if (_isRecoveringTransportFor(channelId)) {
      _ctx.recovery.completeTransportRecoveryAttempt(success: false);
      return;
    }
    runVoiceAsync(
      () => handleLiveKitConnectFailure(
        generation: _ctx.connectGeneration,
        errorMessage: kVoiceSessionErrorTransportFailed,
        reason: 'missing_server_details',
        failure: failureOnEngine(VoiceConnectFailure.engineUnavailable),
        failedChannelId: channelId,
      ),
      label: 'voice server update missing details',
    );
  }

  void handleVoiceServerUpdate(VoiceServerUpdateEvent event) {
    if (event.token.isNotEmpty && event.endpoint.isNotEmpty) {
      _adoptServerVoiceMove(guildId: event.guildId, channelId: event.channelId);
    }
    final String? resolvedChannelId = _acceptedVoiceServerChannelId(
      guildId: event.guildId,
      channelId: event.channelId,
    );
    if (resolvedChannelId == null) {
      return;
    }
    if (event.token.isEmpty || event.endpoint.isEmpty) {
      talker.warning(
        '[Voice] VOICE_SERVER_UPDATE missing token or endpoint '
        '(guildId=${event.guildId}, channelId=$resolvedChannelId).',
      );
      if ((state.isConnected && _isTransportLive()) ||
          _ctx.connectLiveKitInFlight != null ||
          _ctx.hotSwap.regionHotSwapInFlight != null) {
        return;
      }
      _onServerDetailsMissing(resolvedChannelId);
      return;
    }
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null &&
        mesh.connectionId == event.connectionId &&
        mesh.channelId == resolvedChannelId) {
      talker.info(
        '[Voice] VOICE_SERVER_UPDATE: P2P call switched to a standard call '
        '(channelId=$resolvedChannelId).',
      );
      _ctx.startWithVideoAfterConnect =
          _ctx.teardown.selfConnectionVoiceState()?.selfVideo ?? false;
      _ctx.connectGeneration++;
      _ctx.media.detachLocalParticipantListener();
      if (mesh.hasScreenShare) {
        unawaited(disableAndroidScreenShareBackground());
      }
      unawaited(_ctx.transports.close(mesh));
      unawaited(
        _ctx.screenShare.reconcileSelfStreamState(reason: 'p2p_conversion'),
      );
    }
    if (isVoiceServerRegionChange(
      state: state,
      resolvedChannelId: resolvedChannelId,
      hasLiveKitRoom: hasTransport(),
      isRoomConnected: isTransportConnected(),
      incomingEndpoint: event.endpoint,
      incomingToken: event.token,
      incomingChannelId: event.channelId,
      currentRoom: _ctx.voiceServerRoom,
      incomingRoom: event.room,
    )) {
      if (state.liveKitRoom == null) {
        talker.warning(
          '[Voice] Region change requested but no LiveKit room is active.',
        );
        return;
      }
      talker.info(
        '[Voice] VOICE_SERVER_UPDATE: region change '
        '(channelId=$resolvedChannelId, '
        'previous=${state.voiceServerEndpoint}, new=${event.endpoint}).',
      );
      _ctx.recovery.cancelDeferredServerDisconnect();
      final int attempt = _ctx.connectGeneration;
      unawaited(
        _ctx.hotSwap.regionHotSwapLiveKit(
          event: event,
          resolvedChannelId: resolvedChannelId,
          attempt: attempt,
        ),
      );
      return;
    }
    if (shouldDeferVoiceServerUpdateWhileReconnecting(
      sessionChannelId: state.channelId,
      resolvedChannelId: resolvedChannelId,
      roomReconnecting:
          state.liveKitRoom?.connectionState == ConnectionState.reconnecting,
      activeConnectionId: state.activeConnectionId,
      activeEndpoint: state.voiceServerEndpoint,
      incomingConnectionId: event.connectionId,
      incomingEndpoint: event.endpoint,
    )) {
      talker.info(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: LiveKit is reconnecting to the '
        'same server (channelId=$resolvedChannelId).',
      );
      return;
    }
    if (shouldIgnoreVoiceServerUpdateForStableSession(
      state: state,
      resolvedChannelId: resolvedChannelId,
      hasLiveKitRoom: hasTransport(),
      isRoomConnected: isTransportConnected(),
      incomingEndpoint: event.endpoint,
      incomingToken: event.token,
      incomingChannelId: event.channelId,
      currentRoom: _ctx.voiceServerRoom,
      incomingRoom: event.room,
    )) {
      talker.info(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: already connected to '
        'channelId=$resolvedChannelId.',
      );
      return;
    }
    if (isDuplicateVoiceServerUpdateInFlight(
      state: state,
      connectionId: event.connectionId,
      endpoint: event.endpoint,
    )) {
      talker.debug('[Voice] Ignoring duplicate VOICE_SERVER_UPDATE in-flight.');
      return;
    }
    _ctx.recovery.cancelDeferredServerDisconnect();
    final bool hasE2eeKey = event.e2eeKey != null && event.e2eeKey!.isNotEmpty;
    talker.info(
      '[Voice] VOICE_SERVER_UPDATE accepted; starting LiveKit '
      '(channelId=$resolvedChannelId, connectionId=${event.connectionId}, '
      'e2eeKey=$hasE2eeKey).',
    );
    _ctx.joinTiming?.mark('voice_server_update');
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    final int attempt = _ctx.connectGeneration;
    _ctx.transports.claim(attempt);
    unawaited(
      _ctx.livekit.connectLiveKit(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      ),
    );
  }

  void handleVoiceServerP2pUpdate(VoiceServerP2pUpdateEvent event) {
    final String? resolvedChannelId = _acceptedVoiceServerChannelId(
      guildId: event.guildId,
      channelId: event.channelId,
    );
    if (resolvedChannelId == null) {
      return;
    }
    final VoiceMeshTransport? current = state.mesh;
    if (current != null &&
        current.connectionId == event.connectionId &&
        current.channelId == resolvedChannelId) {
      talker.debug('[Voice] Ignoring duplicate P2P VOICE_SERVER_UPDATE.');
      return;
    }
    talker.info(
      '[Voice] P2P VOICE_SERVER_UPDATE accepted '
      '(channelId=$resolvedChannelId, connectionId=${event.connectionId}).',
    );
    _ctx.recovery.cancelDeferredServerDisconnect();
    _ctx.joinTiming?.mark('voice_server_update');
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    unawaited(
      _ctx.mesh.connectMesh(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: _ctx.connectGeneration,
      ),
    );
  }

  void handleVoiceServerFluxerUpdate(VoiceServerFluxerUpdateEvent event) {
    final String? endpoint = event.endpoint;
    final bool usable =
        event.token.isNotEmpty && endpoint != null && endpoint.isNotEmpty;
    if (usable) {
      _adoptServerVoiceMove(guildId: event.guildId, channelId: event.channelId);
    }
    final String? resolvedChannelId = _acceptedVoiceServerChannelId(
      guildId: event.guildId,
      channelId: event.channelId,
    );
    if (resolvedChannelId == null) {
      return;
    }
    if (!usable) {
      talker.warning('[Voice][Engine] Grant without a token or endpoint.');
      if (_ctx.engine.isConnecting || state.transport != null) {
        return;
      }
      _onServerDetailsMissing(resolvedChannelId);
      return;
    }
    if (_ctx.engine.holdsGrant(event.token)) {
      return;
    }
    talker.info(
      '[Voice][Engine] Grant accepted (channelId=$resolvedChannelId, '
      'connectionId=${event.connectionId}, region=${event.regionId}).',
    );
    _ctx.recovery.cancelDeferredServerDisconnect();
    if (_ctx.engine.renewGrant(
      event,
      endpoint: endpoint,
      channelId: resolvedChannelId,
    )) {
      return;
    }
    _ctx.joinTiming?.mark('voice_server_update');
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.watchdogs.armLiveKitConnectWatchdog(_ctx.connectGeneration);
    runVoiceAsync(
      () => _ctx.engine.connect(
        event: event,
        endpoint: endpoint,
        resolvedChannelId: resolvedChannelId,
        attempt: _ctx.connectGeneration,
      ),
      label: 'connect the voice engine',
    );
  }
}
