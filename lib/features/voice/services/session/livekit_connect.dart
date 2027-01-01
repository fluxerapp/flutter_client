import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/connection/abortable_connect.dart';
import 'package:fluxer_app/features/voice/utils/connection/server_update_decision.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class LiveKitConnect {
  LiveKitConnect(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Future<void> connectLiveKit({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    while (_ctx.connectLiveKitInFlight != null) {
      await _ctx.connectLiveKitInFlight;
      if (attempt != _ctx.connectGeneration) {
        return;
      }
    }
    final Completer<void> inFlightCompleter = Completer<void>();
    _ctx.connectLiveKitInFlight = inFlightCompleter.future;
    try {
      await _connectLiveKitImpl(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      );
    } finally {
      if (!inFlightCompleter.isCompleted) {
        inFlightCompleter.complete();
      }
      _ctx.connectLiveKitInFlight = null;
    }
  }

  Future<void> _connectLiveKitImpl({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    final Future<void> aborted = _ctx.connectAbort.future;
    while (_ctx.hotSwap.regionHotSwapInFlight != null) {
      await _ctx.hotSwap.regionHotSwapInFlight;
      if (attempt != _ctx.connectGeneration) {
        return;
      }
    }
    final String? moveFromChannelId = _ctx.voiceMovePreviousChannelId;
    _ctx.voiceMovePreviousChannelId = null;
    if (_ctx.connection.hasLiveConnectionToChannel(resolvedChannelId)) {
      talker.info(
        '[Voice] Skipping LiveKit reconnect: already connected to '
        'channelId=$resolvedChannelId.',
      );
      return;
    }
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
    _ctx.handledRoomConnectedAttempt = null;
    _ctx.intentionalLiveKitTeardown = false;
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
    final String? e2eeKey = event.e2eeKey;
    final bool useE2ee = e2eeKey != null && e2eeKey.isNotEmpty;
    final RoomOptions roomOptions;
    try {
      roomOptions = await roomOptionsForVoice(
        resolvedChannelId: resolvedChannelId,
        e2eeKey: e2eeKey,
        guildId: normalizeVoiceGuildId(event.guildId) ?? _ctx.expectedGuildId,
      );
    } on Object catch (e) {
      talker.error('[Voice][E2EE] Key provider setup failed: $e');
      if (attempt == _ctx.connectGeneration) {
        _ctx.watchdogs.cancelConnectWatchdog();
        state = state.copyWith(
          isConnecting: false,
          errorMessage: kVoiceSessionErrorTransportFailed,
        );
      }
      return;
    }
    final Room room = Room(roomOptions: roomOptions);
    _ctx.managedLiveKitRoom = room;
    if (attempt != _ctx.connectGeneration) {
      talker.warning(
        '[Voice] LiveKit connect superseded after room creation '
        '(attempt=$attempt, generation=${_ctx.connectGeneration}).',
      );
      _ctx.managedLiveKitRoom = null;
      await _ctx.teardown.disconnectAndDisposeRoom(
        room,
        reason: 'superseded_after_create',
      );
      if (identical(state.liveKitRoom, room)) {
        state = state.copyWith(clearRoom: true);
      }
      return;
    }
    final String? resolvedGuildId =
        normalizeVoiceGuildId(event.guildId) ?? _ctx.expectedGuildId;
    _ctx.voiceServerRoom = event.room;
    _ctx.activeConnectionGuildId = resolvedGuildId;
    state = state.copyWith(
      isConnecting: true,
      isReconnecting: false,
      voiceServerEndpoint: event.endpoint,
      activeConnectionId: event.connectionId,
      liveKitRoom: room,
      e2eeKey: e2eeKey,
      channelId: resolvedChannelId,
      guildId: resolvedGuildId,
    );
    _ctx.roomEvents.bindVoiceRoomEvents(
      room: room,
      attempt: attempt,
      resolvedChannelId: resolvedChannelId,
      resolvedGuildId: resolvedGuildId,
      connectionId: event.connectionId,
    );
    final ConnectOptions connectOptions = ConnectOptions(
      autoSubscribe: false,
      timeouts: useE2ee ? kE2eeConnectTimeouts : Timeouts.defaultTimeouts,
    );
    _ctx.watchdogs.armLiveKitConnectWatchdog(attempt);
    try {
      await _ctx.teardown.acquireVoiceAudioSession();
      await connectUnlessAborted(
        connect: () => room.connect(
          event.endpoint,
          event.token,
          connectOptions: connectOptions,
        ),
        aborted: aborted,
        onLateConnect: room.disconnect,
      );
      _ctx.joinTiming?.mark('room.connect');
      if (useE2ee) {
        await room.setE2EEEnabled(true);
        _ctx.e2ee.logVoiceE2eeSnapshot(
          'LiveKit transport connected with E2EE',
          room: room,
          channelId: resolvedChannelId,
          guildId: resolvedGuildId,
        );
        talker.info(
          '[Voice][E2EE] Transport connected: end-to-end encryption is active.',
        );
      } else {
        talker.info(
          '[Voice][E2EE] Transport connected: plaintext voice '
          '(gateway did not send e2ee_key).',
        );
      }
      if (attempt != _ctx.connectGeneration) {
        talker.warning(
          '[Voice] LiveKit connect superseded after room.connect '
          '(attempt=$attempt, generation=${_ctx.connectGeneration}).',
        );
        _ctx.roomEvents.detachRoomEventsListener();
        _ctx.media.detachLocalParticipantListener();
        logVoiceLifecycle(
          'livekit_connect_superseded',
          connectGeneration: _ctx.connectGeneration,
          channelId: resolvedChannelId,
          connectionId: event.connectionId,
          reason: 'superseded_after_connect',
          connectionState: room.connectionState.name,
        );
        if (identical(_ctx.managedLiveKitRoom, room)) {
          _ctx.managedLiveKitRoom = null;
        }
        if (identical(state.liveKitRoom, room)) {
          state = state.copyWith(clearRoom: true);
        }
        unawaited(
          _ctx.teardown.disconnectAndDisposeRoom(
            room,
            reason: 'superseded_after_connect',
          ),
        );
        return;
      }
      if (room.connectionState == ConnectionState.connected) {
        _ctx.watchdogs.cancelLiveKitConnectWatchdog();
        await onLiveKitRoomConnected(
          room: room,
          attempt: attempt,
          resolvedChannelId: resolvedChannelId,
          resolvedGuildId: resolvedGuildId,
          connectionId: event.connectionId,
        );
      }
      if (_ctx.startWithVideoAfterConnect &&
          attempt == _ctx.connectGeneration) {
        _ctx.startWithVideoAfterConnect = false;
        unawaited(enableCameraAfterConnect(attempt: attempt));
      }
    } on VoiceConnectAborted {
      talker.info('[Voice] LiveKit connect aborted (attempt=$attempt).');
    } on Object catch (e) {
      talker.error('[Voice] LiveKit transport connect failed: $e');
      if (useE2ee) {
        talker.error(
          '[Voice][E2EE] Encrypted transport failed. '
          'Check logs above for key setup or LiveKit E2EE errors.',
        );
      }
      if (attempt == _ctx.connectGeneration) {
        if (_ctx.recovery.transportRecoveryGeneration != attempt) {
          _ctx.startWithVideoAfterConnect = false;
        }
        await _ctx.connection.handleLiveKitConnectFailure(
          generation: attempt,
          errorMessage: kVoiceSessionErrorTransportFailed,
          reason: 'livekit_connect',
        );
      }
    }
  }

  Future<RoomOptions> roomOptionsForVoice({
    required String resolvedChannelId,
    required String? e2eeKey,
    String? guildId,
  }) async {
    final bool useE2ee = e2eeKey != null && e2eeKey.isNotEmpty;
    BaseKeyProvider? keyProvider;
    if (useE2ee) {
      keyProvider = await BaseKeyProvider.create();
      await keyProvider.setSharedKey(e2eeKey);
      talker.info('[Voice][E2EE] Shared key configured on BaseKeyProvider.');
    }
    final VoiceSettingsState voiceSettings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator(
          channelId: resolvedChannelId,
          guildId: guildId,
        );
    final int channelBitrate = await _ctx.localAudio.bitrateForChannel(
      resolvedChannelId,
    );
    final RoomOptions baseRoomOptions = applicator.buildRoomOptions(
      voiceSettings,
      channelBitrate: channelBitrate,
    );
    return RoomOptions(
      dynacast: baseRoomOptions.dynacast,
      encryption: keyProvider != null
          ? E2EEOptions(keyProvider: keyProvider)
          : null,
      defaultAudioCaptureOptions: baseRoomOptions.defaultAudioCaptureOptions,
      defaultAudioPublishOptions: baseRoomOptions.defaultAudioPublishOptions,
      defaultCameraCaptureOptions: baseRoomOptions.defaultCameraCaptureOptions,
      defaultScreenShareCaptureOptions:
          baseRoomOptions.defaultScreenShareCaptureOptions,
    );
  }

  Future<void> disconnectRegionHotSwapPreviousRoom(Room previousRoom) async {
    await _ctx.teardown.disconnectAndDisposeRoom(
      previousRoom,
      reason: 'region_hotswap_previous',
      releaseLocalCapture: false,
    );
  }

  Future<void> _ringAfterConnect(
    String channelId, {
    required bool silently,
  }) async {
    final List<String>? explicitRecipients = silently
        ? null
        : _ctx.outboundRingRecipients;
    _ctx.outboundRingRecipients = null;
    try {
      final FluxerClient client = ref.read(fluxerClientProvider);
      final List<String>? bodyRecipients = silently
          ? <String>[]
          : (explicitRecipients != null && explicitRecipients.isNotEmpty
                ? explicitRecipients
                : null);
      await client.channels.ringCallRecipients(
        channelId: channelId,
        body: CallRingBodySchema(recipients: bodyRecipients),
      );
    } on Object catch (e) {
      talker.warning('[Voice] ringCallRecipients: $e');
      final String? code = ApiException.from(e).code;
      if (code == 'NEW_CONVERSATIONS_LIMITED' || code == 'ACCOUNT_LIMITED') {
        unawaited(showApiErrorFromRoot(ApiErrorAction.openDm, e));
        await _ctx.teardown.leaveVoice();
      }
    }
  }

  void clearOutgoingCallInitiator(String? channelId) {
    if (channelId == null) {
      return;
    }
    ref
        .read(
          outgoingVoiceCallInitiatorProvider(readAccountUserId(ref)).notifier,
        )
        .clearChannel(channelId);
  }

  Future<void> setSessionCameraEnabled({required bool enabled}) async {
    final VoiceTransport? transport = state.transport;
    if (transport != null) {
      await transport.setCamera(
        enabled ? _ctx.media.cameraCaptureOptions() : null,
      );
      return;
    }
    final LocalParticipant? participant = state.liveKitRoom?.localParticipant;
    if (participant == null) {
      return;
    }
    if (!enabled) {
      await participant.setCameraEnabled(false);
      return;
    }
    await _ctx.hotSwap.voiceSettingsApplicator().enableCamera(
      participant: participant,
      options: _ctx.media.cameraCaptureOptions(),
    );
  }

  Future<void> enableCameraAfterConnect({required int attempt}) async {
    if (_ctx.togglingVideo ||
        !_ctx.connection.hasTransport() ||
        !_ctx.permissions.canStreamInChannel()) {
      return;
    }
    final SystemPermissionOutcome cameraOutcome = await requestSystemPermission(
      SystemPermissionKind.camera,
    );
    if (cameraOutcome != SystemPermissionOutcome.granted ||
        attempt != _ctx.connectGeneration) {
      return;
    }
    _ctx.togglingVideo = true;
    try {
      try {
        await setSessionCameraEnabled(enabled: true);
      } on Object catch (e) {
        talker.error('[Voice] setCameraEnabled on connect: $e');
        unawaited(
          _ctx.teardown.handleCaptureFailure(
            MediaPermissionBlockedKind.camera,
            e,
          ),
        );
        return;
      }
      final VoiceTransport? transport = state.transport;
      if (attempt != _ctx.connectGeneration ||
          transport != null && !transport.isCameraOn) {
        return;
      }
      await _ctx.media.applySelfVoiceState(
        selfMute: _ctx.pendingSelfMute,
        selfDeaf: _ctx.pendingSelfDeaf,
        selfVideo: true,
      );
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.cameraOn,
        ),
      );
    } finally {
      _ctx.togglingVideo = false;
    }
  }

  Future<void> onLiveKitRoomConnected({
    required Room room,
    required int attempt,
    required String resolvedChannelId,
    required String? resolvedGuildId,
    required String connectionId,
  }) async {
    if (!_ctx.media.isLatestRoomAttempt(attempt)) {
      return;
    }
    if (_ctx.handledRoomConnectedAttempt == attempt) {
      unawaited(
        _ctx.localAudio.reconcileLocalAudioPublish(
          reason: 'room_connected_duplicate',
        ),
      );
      return;
    }
    _ctx.handledRoomConnectedAttempt = attempt;
    _ctx.intentionalLiveKitTeardown = false;
    logVoiceLifecycle(
      'livekit_room_connected',
      connectGeneration: attempt,
      channelId: resolvedChannelId,
      connectionId: connectionId,
      connectionState: room.connectionState.name,
    );
    onTransportConnected(
      attempt: attempt,
      resolvedChannelId: resolvedChannelId,
      resolvedGuildId: resolvedGuildId,
      connectionId: connectionId,
      localParticipant: room.localParticipant,
    );
  }

  void onTransportConnected({
    required int attempt,
    required String resolvedChannelId,
    required String? resolvedGuildId,
    required String connectionId,
    required Listenable? localParticipant,
  }) {
    if (_ctx.recovery.transportRecoveryGeneration != null) {
      logVoiceLifecycle(
        'transport_recovered',
        connectGeneration: attempt,
        channelId: resolvedChannelId,
        connectionId: connectionId,
      );
      _ctx.recovery.transportRecoveryGeneration = null;
    }
    _ctx.watchdogs.cancelLiveKitConnectWatchdog();
    _ctx.recovery.completeTransportRecoveryAttempt(success: true);
    _ctx.localAudio.lastSelfAudioKey = null;
    _ctx.localAudio.lastCanPublishAudio = null;
    _ctx.media.attachLocalParticipantListener(localParticipant);
    state = state.copyWith(
      isConnecting: false,
      isConnected: true,
      isReconnecting: false,
      channelId: resolvedChannelId,
      guildId: resolvedGuildId,
      activeConnectionId: connectionId,
      clearError: true,
    );
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (ref.read(stageStartDraftStateProvider).silencesVoice) {
        return;
      }
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.userJoin,
        ),
      );
    });
    if (_ctx.pendingRingAfterConnect) {
      unawaited(
        _ringAfterConnect(
          resolvedChannelId,
          silently: _ctx.pendingRingSilently,
        ),
      );
      _ctx.pendingRingAfterConnect = false;
      _ctx.pendingRingSilently = false;
    }
    _ctx.joinTiming?.mark('connected');
    unawaited(
      _ctx.connection.reconcileRemoteAudioForSelfConnection(
        reason: 'room_connected',
      ),
    );
    _ctx.audioRoutes.attachMediaDeviceChangeListener();
    _ctx.connection.runVoiceAsync(
      () => _startCallAudio(attempt),
      label: 'start call audio',
    );
  }

  Future<void> _startCallAudio(int attempt) async {
    await _ctx.localAudio.applyVoiceOutputRouting(
      ref.read(voiceSettingsProvider),
    );
    if (!ref.mounted ||
        !_ctx.media.isLatestRoomAttempt(attempt) ||
        !state.isConnected) {
      return;
    }
    await _ctx.localAudio.ensureLocalMicrophone(
      reason: 'room_connected',
      attempt: attempt,
    );
    if (Platform.isAndroid &&
        ref.mounted &&
        _ctx.media.isLatestRoomAttempt(attempt)) {
      await refreshNativeVoiceOutputRoute();
    }
  }
}
