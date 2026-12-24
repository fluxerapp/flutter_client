import 'dart:async';
import 'dart:io';

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/system_permissions/media_permission_error.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_video_disabled_provider.dart';
import 'package:fluxer_app/features/voice/providers/noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/services/linux_screen_audio_router.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_voice_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/media_teardown.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/android_screen_share_background.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_capability.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class SessionTeardown {
  SessionTeardown(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  void playSelfJoinChime() {
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: FluxerSfxClip.userJoin,
      ),
    );
  }

  Future<void> leaveVoice({bool endCall = true}) async {
    if (endCall) {
      _ctx.endCallRequested = true;
    }
    if (_ctx.leaveVoiceInFlight != null) {
      await _ctx.leaveVoiceInFlight;
      await _finishRequestedEndCall();
      return;
    }
    final Completer<void> leaveCompleter = Completer<void>();
    _ctx.leaveVoiceInFlight = leaveCompleter.future;
    VoiceSettingsApplicator.clearPendingIosBroadcast();
    try {
      await _leaveVoiceImpl();
    } on Object catch (error, stackTrace) {
      if (isTransientNetworkError(error)) {
        talker.debug('[Voice] leaveVoice: $error', error, stackTrace);
      } else {
        talker.warning('[Voice] leaveVoice: $error', error, stackTrace);
      }
    } finally {
      try {
        await _finishRequestedEndCall();
      } finally {
        if (!leaveCompleter.isCompleted) {
          leaveCompleter.complete();
        }
        _ctx.leaveVoiceInFlight = null;
      }
    }
  }

  Future<bool> leaveInterruptedGatewayVoice(String channelId) async {
    if (channelId.isEmpty) {
      return false;
    }
    if (state.isInVoice && state.channelId == channelId) {
      await leaveVoice(endCall: false);
      return true;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null) {
      return false;
    }
    VoiceState? selfOnServer;
    for (final VoiceState voiceState
        in ref.read(voiceStatesMapProvider(readAccountUserId(ref))).values) {
      if (voiceState.userId == userId && voiceState.channelId == channelId) {
        selfOnServer = voiceState;
        break;
      }
    }
    if (selfOnServer == null) {
      return false;
    }
    final String? connectionId = selfOnServer.connectionId;
    final String? guildId = selfOnServer.guildId;
    if (connectionId != null && guildId != null) {
      sendVoiceDisconnectState(guildId: guildId, connectionId: connectionId);
    } else {
      sendVoiceLeaveChannelState(guildId: guildId);
    }
    return true;
  }

  Future<void> _finishRequestedEndCall() async {
    if (!_ctx.endCallRequested) {
      return;
    }
    _ctx.endCallRequested = false;
    final String? channelId = _ctx.leaveChannelId;
    if (channelId == null) {
      return;
    }
    try {
      final FluxerClient client = ref.read(fluxerClientProvider);
      await client.channels.endCall(channelId: channelId);
    } on Object catch (e) {
      talker.warning('[Voice] endCall: $e');
    }
  }

  Future<void> _leaveVoiceImpl() async {
    _ctx.joinTiming = null;
    _ctx.intentionalLiveKitTeardown = true;
    _ctx.leaveChannelId = state.channelId;
    final String? channelId = state.channelId;
    final String? guildId = state.guildId;
    final String? connectionId = state.activeConnectionId;
    _ctx.connectGeneration++;
    _ctx.expectedGuildId = null;
    _ctx.expectedChannelId = null;
    _ctx.recovery.transportRecoveryGeneration = null;
    _ctx.recovery.completeTransportRecoveryAttempt(success: false);
    _ctx.localAudio.micPublishFailureRetryTimer?.cancel();
    _ctx.localAudio.micPublishFailureRetryTimer = null;
    _ctx.localAudio.micPublishFailureRetryCount = 0;
    _ctx.events.postReadyReassertTimer?.cancel();
    _ctx.events.postReadyReassertTimer = null;
    _abortInFlightLiveKitConnects();
    logVoiceLifecycle(
      'leave_voice',
      connectGeneration: _ctx.connectGeneration,
      channelId: state.channelId,
      connectionId: state.activeConnectionId,
      reason: _ctx.endCallRequested ? 'end_call' : 'leave_only',
    );
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    _ctx.hotSwap.cancelRegionHotSwapTimeout();
    _ctx.recovery.cancelDeferredServerDisconnect();
    _ctx.startWithVideoAfterConnect = false;
    if (!ref.read(stageStartDraftStateProvider).silencesVoice) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.voiceDisconnect,
        ),
      );
    }
    ref.read(voiceScreenShareWatchTileProvider.notifier).setActiveTileId(null);
    ref.read(voiceScreenShareFullscreenProvider.notifier).reset();
    ref.read(activeScreenShareSourceProvider.notifier).set(null);
    unawaited(ref.read(voiceDesktopFullscreenProvider.notifier).exit());
    ref.read(voiceCallLayoutProvider.notifier).reset();
    ref.read(voiceCallDisplayPreferencesProvider.notifier).reset();
    ref.read(voiceLocalVideoDisabledProvider.notifier).clear();
    ref.read(voicePrioritySpeakerProvider.notifier).resetPrioritySpeakerState();
    _ctx.channelPermissions = null;
    _ctx.localAudio.lastSelfAudioKey = null;
    _ctx.localAudio.lastCanPublishAudio = null;
    _ctx.recovery.clearE2eeSyncCache();
    await disableAndroidScreenShareBackground();
    if (Platform.isLinux) {
      await LinuxScreenAudioRouter.instance.stop();
    }
    _ctx.pendingRingAfterConnect = false;
    _ctx.pendingRingSilently = false;
    _ctx.outboundRingRecipients = null;
    _ctx.e2ee.lastLoggedE2eeChannelStatus = null;
    _ctx.connection.resetPendingSelfAudioFlags();
    while (_ctx.hotSwap.regionHotSwapInFlight != null) {
      await _ctx.hotSwap.regionHotSwapInFlight;
    }
    while (_ctx.connectLiveKitInFlight != null) {
      await _ctx.connectLiveKitInFlight;
    }
    await _ctx.hotSwap.abortRegionHotSwap();
    if (channelId != null) {
      _ctx.livekit.clearOutgoingCallInitiator(channelId);
    }
    if (connectionId != null && guildId != null) {
      sendVoiceDisconnectState(guildId: guildId, connectionId: connectionId);
    } else if (channelId != null) {
      sendVoiceLeaveChannelState(guildId: guildId);
    }
    await disconnectRoomOnly(
      guildId: guildId,
      connectionId: connectionId,
      skipGatewayDisconnect: true,
    );
    _ctx.screenShare.lastReportedSelfStream = null;
    _ctx.screenShare.selfStreamReconcileDirty = false;
    _ctx.handledRoomConnectedAttempt = null;
    state = const VoiceSessionState();
    ref.read(voiceSettingsProvider.notifier).clearOutputRouteOverride();
    unawaited(ref.read(voiceNoiseFilterProvider.notifier).releaseCapture());
  }

  void _abortInFlightLiveKitConnects() {
    final Room? pending = _ctx.hotSwap.regionHotSwapPendingRoom;
    if (pending != null) {
      _ctx.hotSwap.cancelRegionHotSwapTimeout();
      _ctx.hotSwap.regionHotSwapPendingRoom = null;
      unawaited(disconnectAndDisposeRoom(pending, reason: 'leave_abort'));
    }
    final Room? connecting = _ctx.managedLiveKitRoom ?? state.liveKitRoom;
    if (_ctx.connectLiveKitInFlight != null &&
        connecting != null &&
        connecting.connectionState != ConnectionState.connected) {
      _ctx.connection.runVoiceAsync(
        connecting.disconnect,
        label: 'abort in-flight LiveKit connect',
      );
    }
  }

  void teardownOnDispose() {
    _ctx.recovery.transportRecoveryGeneration = null;
    _ctx.recovery.completeTransportRecoveryAttempt(success: false);
    _ctx.localAudio.micPublishFailureRetryTimer?.cancel();
    _ctx.localAudio.micPublishFailureRetryTimer = null;
    _ctx.events.postReadyReassertTimer?.cancel();
    _ctx.events.postReadyReassertTimer = null;
    _ctx.intentionalLiveKitTeardown = true;
    _ctx.connectGeneration++;
    logVoiceLifecycle(
      'session_provider_dispose',
      connectGeneration: _ctx.connectGeneration,
      channelId: _ctx.expectedChannelId,
      connectionId: _ctx.recovery.pendingServerDisconnectConnectionId,
      reason: 'teardown_on_dispose',
    );
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    _ctx.hotSwap.cancelRegionHotSwapTimeout();
    unawaited(_ctx.hotSwap.abortRegionHotSwap());
    _ctx.recovery.cancelDeferredServerDisconnect();
    unawaited(disableAndroidScreenShareBackground());
    _ctx.audioRoutes.detachMediaDeviceChangeListener();
    _ctx.media.detachLocalParticipantListener();
    _ctx.roomEvents.detachRoomEventsListener();
    _ctx.mesh.meshConversionTimer?.cancel();
    _ctx.mesh.meshConversionTimer = null;
    final VoiceMeshTransport? meshToClose = _ctx.managedMesh;
    _ctx.managedMesh = null;
    if (meshToClose != null) {
      unawaited(meshToClose.close());
    }
    final Room? roomToDisconnect = _ctx.managedLiveKitRoom;
    _ctx.managedLiveKitRoom = null;
    if (roomToDisconnect == null) {
      unawaited(releaseNativeVoiceAudioSession(kVoiceCallAudioOwner));
      return;
    }
    unawaited(
      disconnectAndDisposeRoom(roomToDisconnect).whenComplete(() {
        unawaited(releaseNativeVoiceAudioSession(kVoiceCallAudioOwner));
      }),
    );
  }

  Future<void> prepareVoiceMediaTeardownBeforeRoomDisconnect({
    bool replacing = false,
  }) async {
    if (state.isInVoice) {
      state = state.copyWith(
        isConnecting: replacing,
        isConnected: false,
        isReconnecting: false,
        clearRoom: true,
        clearE2eeKey: true,
      );
      await waitForVoiceMediaWidgetsToRelease();
    }
    await drainVoiceMediaHandoffs(ref);
  }

  Future<void> _enqueueLiveKitTeardown(Future<void> Function() action) {
    final Future<void> previous =
        _ctx.liveKitTeardownTail ?? Future<void>.value();
    final Future<void> next = previous.then((_) => action());
    _ctx.liveKitTeardownTail = next.catchError((Object _, StackTrace _) {});
    return next;
  }

  Future<void> disconnectAndDisposeRoom(
    Room room, {
    String? reason,
    bool releaseLocalCapture = true,
  }) {
    final Future<void>? existing = _ctx.roomTeardowns[room];
    if (existing != null) {
      return existing;
    }
    _ctx.roomsInTeardown.add(room);
    final Future<void> teardown = _enqueueLiveKitTeardown(
      () => _disconnectAndDisposeRoomImpl(
        room,
        reason: reason,
        releaseLocalCapture: releaseLocalCapture,
      ),
    );
    _ctx.roomTeardowns[room] = teardown;
    return teardown;
  }

  Future<void> _disconnectAndDisposeRoomImpl(
    Room room, {
    String? reason,
    bool releaseLocalCapture = true,
  }) async {
    logVoiceLifecycle(
      'livekit_room_teardown',
      connectGeneration: _ctx.connectGeneration,
      channelId: state.channelId,
      connectionId: state.activeConnectionId,
      reason: reason,
      connectionState: room.connectionState.name,
    );
    final String reasonSuffix = reason == null ? '' : ' after $reason';
    try {
      final LocalParticipant? localParticipant = room.localParticipant;
      if (localParticipant != null &&
          (releaseLocalCapture || screenSharePortalPicksSource)) {
        try {
          await localParticipant.setScreenShareEnabled(false);
        } on Object catch (error) {
          talker.debug(
            '[Voice] failed to disable screen share on disconnect: $error',
          );
        }
      }
      if (localParticipant != null && releaseLocalCapture) {
        try {
          await localParticipant.setCameraEnabled(false);
        } on Object catch (error) {
          talker.debug(
            '[Voice] failed to disable camera on disconnect: $error',
          );
        }
      }
      await room.disconnect();
    } on Object catch (e) {
      talker.warning('[Voice] failed to disconnect$reasonSuffix: $e');
    } finally {
      try {
        await room.dispose();
      } on Object catch (e) {
        talker.warning('[Voice] failed to dispose room$reasonSuffix: $e');
      }
      _ctx.roomsInTeardown.remove(room);
    }
  }

  Future<void> releaseAndroidRouteIfCurrent(int generation) async {
    if (generation != _ctx.connectGeneration) {
      return;
    }
    await releaseNativeVoiceAudioSession(kVoiceCallAudioOwner);
  }

  Future<void> acquireVoiceAudioSession() async {
    if (!Platform.isAndroid) {
      return;
    }
    await ensureAndroidAppOwnsVoiceAudioSession();
    await acquireNativeVoiceAudioSession(kVoiceCallAudioOwner);
  }

  Future<void> disconnectRoomOnly({
    String? guildId,
    String? connectionId,
    bool skipGatewayDisconnect = false,
    bool releaseAudioSession = true,
    bool replacing = false,
  }) async {
    final int generation = _ctx.connectGeneration;
    _ctx.audioRoutes.detachMediaDeviceChangeListener();
    _ctx.roomEvents.detachRoomEventsListener();
    _ctx.media.detachLocalParticipantListener();
    final VoiceSessionState sessionState = state;
    final VoiceMeshTransport? meshToClose = _ctx.managedMesh;
    final Room? roomToDisconnect =
        _ctx.managedLiveKitRoom ?? sessionState.liveKitRoom;
    _ctx.managedLiveKitRoom = null;
    _ctx.recovery.clearE2eeSyncCache();
    if (roomToDisconnect == null && meshToClose == null) {
      if (releaseAudioSession) {
        await releaseAndroidRouteIfCurrent(generation);
      }
      return;
    }
    if (roomToDisconnect != null && !_ctx.intentionalLiveKitTeardown) {
      final LocalParticipant? localParticipant =
          roomToDisconnect.localParticipant;
      if (localParticipant != null) {
        try {
          await localParticipant.setMicrophoneEnabled(false);
        } on Object catch (error) {
          talker.debug('[Voice] failed to disable mic on disconnect: $error');
        }
      }
    }
    if (!skipGatewayDisconnect) {
      sendVoiceDisconnectState(
        guildId: guildId ?? sessionState.guildId,
        connectionId: connectionId ?? sessionState.activeConnectionId,
      );
    }
    await prepareVoiceMediaTeardownBeforeRoomDisconnect(replacing: replacing);
    if (meshToClose != null) {
      await _ctx.mesh.closeMesh(meshToClose);
    }
    if (roomToDisconnect != null) {
      await disconnectAndDisposeRoom(roomToDisconnect);
    }
    if (releaseAudioSession) {
      await releaseAndroidRouteIfCurrent(generation);
    }
  }

  void sendVoiceDisconnectState({
    required String? guildId,
    required String? connectionId,
  }) {
    if (guildId == null || connectionId == null) {
      return;
    }
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: guildId,
            selfMute: true,
            selfDeaf: true,
            selfVideo: false,
            selfStream: false,
            connectionId: connectionId,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
  }

  void sendVoiceLeaveChannelState({required String? guildId}) {
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: guildId,
            selfMute: false,
            selfDeaf: false,
            selfVideo: false,
            selfStream: false,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
  }

  Future<bool> ensureSystemPermissionForVoice(
    SystemPermissionKind kind, {
    required String deniedErrorCode,
  }) async {
    final SystemPermissionOutcome outcome;
    try {
      outcome = await requestSystemPermission(kind);
    } on Object catch (error, stackTrace) {
      talker.warning('[Voice] int $kind failed: $error', error, stackTrace);
      return false;
    }
    if (outcome == SystemPermissionOutcome.granted) {
      if (state.errorMessage == deniedErrorCode) {
        state = state.copyWith(clearError: true);
      }
      return true;
    }
    if (outcome == SystemPermissionOutcome.requiresSettings) {
      await ensureSystemPermission(resolveSystemPermissionContext(null), kind);
      return false;
    }
    state = state.copyWith(errorMessage: deniedErrorCode);
    return false;
  }

  Future<bool> handleCaptureFailure(
    MediaPermissionBlockedKind kind,
    Object error,
  ) async =>
      isMediaPermissionDeniedError(error) &&
      await handleMediaPermissionBlocked(kind);

  void clearError() {
    if (state.errorMessage == null && !state.connectFailed) {
      return;
    }
    if (!state.isConnected) {
      _ctx.connectGeneration++;
      _ctx.expectedGuildId = null;
      _ctx.expectedChannelId = null;
      _ctx.pendingRingAfterConnect = false;
      _ctx.pendingRingSilently = false;
      _ctx.outboundRingRecipients = null;
      _ctx.connection.resetPendingSelfAudioFlags();
      final String? ch = state.channelId;
      if (ch != null) {
        _ctx.livekit.clearOutgoingCallInitiator(ch);
      }
      _ctx.watchdogs.cancelConnectWatchdog();
    }
    state = state.copyWith(
      clearError: true,
      isConnecting: false,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
      clearChannel: state.connectFailed,
    );
  }

  VoiceState? selfConnectionVoiceState() {
    return resolveSelfConnectionVoiceState(
      voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
      activeConnectionId: state.activeConnectionId,
      userId: ref.read(currentUserIdProvider),
      channelId: state.channelId,
    );
  }
}
