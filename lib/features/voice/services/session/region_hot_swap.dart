import 'dart:async';
import 'dart:io';

import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/abortable_connect.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/android_screen_share_background.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_presets.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class RegionHotSwap {
  RegionHotSwap(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Future<void>? regionHotSwapInFlight;

  Room? regionHotSwapPendingRoom;

  Timer? _regionHotSwapTimeoutTimer;

  void cancelRegionHotSwapTimeout() {
    _regionHotSwapTimeoutTimer?.cancel();
    _regionHotSwapTimeoutTimer = null;
  }

  Future<void> abortRegionHotSwap({Room? pendingRoom}) async {
    cancelRegionHotSwapTimeout();
    final Room? room = pendingRoom ?? regionHotSwapPendingRoom;
    regionHotSwapPendingRoom = null;
    if (room == null) {
      return;
    }
    await _ctx.teardown.disconnectAndDisposeRoom(
      room,
      reason: 'region_hotswap_abort',
    );
  }

  void _releasePendingRoom(Room room) {
    if (!identical(regionHotSwapPendingRoom, room)) {
      return;
    }
    cancelRegionHotSwapTimeout();
    regionHotSwapPendingRoom = null;
  }

  Future<void> regionHotSwapLiveKit({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    while (regionHotSwapInFlight != null) {
      await regionHotSwapInFlight;
      if (attempt != _ctx.connectGeneration) {
        return;
      }
    }
    final Completer<void> inFlightCompleter = Completer<void>();
    regionHotSwapInFlight = inFlightCompleter.future;
    try {
      await _regionHotSwapLiveKitImpl(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      );
    } finally {
      if (!inFlightCompleter.isCompleted) {
        inFlightCompleter.complete();
      }
      regionHotSwapInFlight = null;
    }
  }

  Future<void> _regionHotSwapLiveKitImpl({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    final Room? existingRoom = state.liveKitRoom;
    if (attempt != _ctx.connectGeneration || existingRoom == null) {
      return;
    }
    if (state.voiceServerEndpoint == event.endpoint &&
        _ctx.voiceServerRoom == event.room &&
        existingRoom.connectionState == ConnectionState.connected) {
      return;
    }
    final Future<void> aborted = _ctx.connectAbort.future;
    logVoiceLifecycle(
      'region_hotswap_start',
      connectGeneration: attempt,
      channelId: resolvedChannelId,
      connectionId: event.connectionId,
    );
    await abortRegionHotSwap();
    final String? e2eeKey = _e2eeKeyForRegionHotSwap(event.e2eeKey);
    final RoomOptions roomOptions;
    try {
      roomOptions = await _ctx.livekit.roomOptionsForVoice(
        resolvedChannelId: resolvedChannelId,
        e2eeKey: e2eeKey,
        guildId: normalizeVoiceGuildId(event.guildId) ?? state.guildId,
      );
    } on Object catch (e, st) {
      talker.error('[Voice][E2EE] Region change key setup failed: $e', e, st);
      if (attempt == _ctx.connectGeneration) {
        state = state.copyWith(isReconnecting: false);
      }
      return;
    }
    final Room newRoom = Room(roomOptions: roomOptions);
    regionHotSwapPendingRoom = newRoom;
    state = state.copyWith(isReconnecting: true, clearError: true);
    cancelRegionHotSwapTimeout();
    _regionHotSwapTimeoutTimer = Timer(kRegionHotSwapTimeoutDuration, () {
      if (!identical(regionHotSwapPendingRoom, newRoom) ||
          identical(state.liveKitRoom, newRoom)) {
        return;
      }
      talker.warning('[Voice] LiveKit region change timed out.');
      unawaited(abortRegionHotSwap(pendingRoom: newRoom));
      if (attempt == _ctx.connectGeneration) {
        state = state.copyWith(isReconnecting: false);
      }
    });
    bool committed = false;
    try {
      await connectUnlessAborted(
        connect: () => newRoom.connect(
          event.endpoint,
          event.token,
          connectOptions: ConnectOptions(
            autoSubscribe: false,
            timeouts: e2eeKey != null
                ? kE2eeConnectTimeouts
                : Timeouts.defaultTimeouts,
          ),
        ),
        aborted: aborted,
        onLateConnect: newRoom.disconnect,
      );
      if (attempt != _ctx.connectGeneration ||
          !identical(regionHotSwapPendingRoom, newRoom)) {
        _releasePendingRoom(newRoom);
        await _ctx.teardown.disconnectAndDisposeRoom(
          newRoom,
          reason: 'region_hotswap_superseded',
        );
        return;
      }
      cancelRegionHotSwapTimeout();
      if (e2eeKey != null) {
        await newRoom.setE2EEEnabled(true);
        _ctx.e2ee.logVoiceE2eeSnapshot(
          'region change connected with E2EE',
          room: newRoom,
          channelId: resolvedChannelId,
          guildId: state.guildId,
        );
      }
      if (attempt != _ctx.connectGeneration ||
          !identical(regionHotSwapPendingRoom, newRoom)) {
        _releasePendingRoom(newRoom);
        await _ctx.teardown.disconnectAndDisposeRoom(
          newRoom,
          reason: 'region_hotswap_cancelled',
        );
        return;
      }
      regionHotSwapPendingRoom = null;
      _ctx.roomEvents.detachRoomEventsListener();
      _ctx.media.detachLocalParticipantListener();
      _ctx.managedLiveKitRoom = newRoom;
      committed = true;
      final String? resolvedGuildId =
          normalizeVoiceGuildId(event.guildId) ?? state.guildId;
      _ctx.voiceServerRoom = event.room;
      _ctx.activeConnectionGuildId = resolvedGuildId;
      state = state.copyWith(
        voiceServerEndpoint: event.endpoint,
        activeConnectionId: event.connectionId,
        liveKitRoom: newRoom,
        e2eeKey: e2eeKey,
      );
      _ctx.roomEvents.bindVoiceRoomEvents(
        room: newRoom,
        attempt: attempt,
        resolvedChannelId: resolvedChannelId,
        resolvedGuildId: resolvedGuildId,
        connectionId: event.connectionId,
      );
      await _ctx.livekit.disconnectRegionHotSwapPreviousRoom(existingRoom);
      if (attempt != _ctx.connectGeneration ||
          !identical(state.liveKitRoom, newRoom)) {
        return;
      }
      _ctx.connection.runVoiceAsync(
        () => _ctx.localAudio.applyVoiceOutputRouting(
          ref.read(voiceSettingsProvider),
        ),
        label: 'reapply output route after region change',
      );
      final bool shareDropped = await _restoreLocalMediaAfterRegionHotSwap(
        newRoom: newRoom,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      );
      if (attempt != _ctx.connectGeneration ||
          !identical(state.liveKitRoom, newRoom)) {
        return;
      }
      state = state.copyWith(isReconnecting: false);
      _ctx.media.attachLocalParticipantListener(newRoom.localParticipant);
      _ctx.connection.runVoiceAsync(
        () => _ctx.connection.reconcileRemoteAudioForSelfConnection(
          reason: 'region_endpoint_change',
        ),
        label: 'reconcile remote audio after region change',
      );
      unawaited(_ctx.remoteAudio.applyAllParticipantVolumes());
      unawaited(
        _ctx.localAudio.reconcileLocalAudioPublish(
          reason: 'region_endpoint_change',
          attempt: attempt,
        ),
      );
      if (shareDropped) {
        unawaited(
          _ctx.screenShare.reconcileSelfStreamState(
            reason: 'region_share_not_restored',
          ),
        );
      }
      talker.info(
        '[Voice] LiveKit region change complete (endpoint=${event.endpoint}).',
      );
    } on VoiceConnectAborted {
      await abortRegionHotSwap(pendingRoom: newRoom);
    } on Object catch (e, st) {
      talker.error('[Voice] LiveKit region change failed: $e', e, st);
      if (committed) {
        if (attempt == _ctx.connectGeneration &&
            identical(state.liveKitRoom, newRoom)) {
          state = state.copyWith(isReconnecting: false);
          _ctx.media.attachLocalParticipantListener(newRoom.localParticipant);
          unawaited(
            _ctx.localAudio.reconcileLocalAudioPublish(
              reason: 'region_change_recovered',
              attempt: attempt,
            ),
          );
        }
        return;
      }
      await abortRegionHotSwap(pendingRoom: newRoom);
      if (attempt == _ctx.connectGeneration) {
        state = state.copyWith(isReconnecting: false);
        final Room? current = state.liveKitRoom;
        if (current != null &&
            identical(current, existingRoom) &&
            current.connectionState == ConnectionState.disconnected) {
          _ctx.recovery.onLiveKitTransportLost(room: current);
        }
      }
    }
  }

  Future<bool> _restoreLocalMediaAfterRegionHotSwap({
    required Room newRoom,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    if (attempt != _ctx.connectGeneration) {
      return false;
    }
    final LocalParticipant? participant = newRoom.localParticipant;
    if (participant == null) {
      return false;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = voiceSettingsApplicator(
      channelId: resolvedChannelId,
    );
    final int channelBitrate = await _ctx.localAudio.bitrateForChannel(
      resolvedChannelId,
    );
    final EffectiveAudioState audio = _ctx.connection
        .effectiveAudioStateForSelfConnection();
    if (audio.micShouldPublish) {
      await applicator.setMicrophoneEnabled(
        room: newRoom,
        settings: settings,
        enabled: true,
        channelBitrate: channelBitrate,
      );
    }
    final VoiceState? voiceState = _ctx.teardown.selfConnectionVoiceState();
    if (voiceState?.selfVideo ?? false) {
      await applicator.enableCamera(
        participant: participant,
        options: _ctx.media.cameraCaptureOptions(),
      );
    }
    var shareDropped = false;
    if (voiceState?.selfStream ?? false) {
      if (Platform.isAndroid) {
        shareDropped = true;
        talker.warning(
          '[Voice] Dropping the screen share after a region change: Android '
          'needs new capture consent.',
        );
        await disableAndroidScreenShareBackground();
        ref.read(activeScreenShareSourceProvider.notifier).set(null);
        state = state.copyWith(
          errorMessage: kVoiceSessionErrorScreenShareToggle,
        );
      } else {
        await applicator.setScreenShareEnabled(
          participant: participant,
          room: newRoom,
          settings: settings,
          enabled: true,
          captureScreenAudio:
              screenShareCapturesSystemAudio && settings.shareScreenAudio,
          sourceId: ref.read(activeScreenShareSourceProvider)?.id,
        );
      }
    }
    return shareDropped;
  }

  String? _e2eeKeyForRegionHotSwap(String? incomingKey) {
    if (incomingKey != null && incomingKey.isNotEmpty) {
      return incomingKey;
    }
    final String? current = state.e2eeKey;
    if (current != null && current.isNotEmpty) {
      return current;
    }
    return null;
  }

  VoiceSettingsApplicator voiceSettingsApplicator({
    String? channelId,
    String? guildId,
  }) {
    final VoiceSettingsApplicator base = ref.read(
      voiceSettingsApplicatorProvider,
    );
    final String? resolvedChannelId =
        channelId ?? (state.isInVoice ? state.channelId : null);
    if (resolvedChannelId == null || resolvedChannelId.isEmpty) {
      return base;
    }
    final String? resolvedGuildId = normalizeVoiceGuildId(
      guildId ?? state.guildId,
    );
    final VoiceChannelMode mode = voiceChannelMode(
      voiceStatesForChannel(
        voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
        channelId: resolvedChannelId,
        guildId: resolvedGuildId,
      ),
    );
    return base.forChannelMode(mode);
  }
}
