import 'dart:async';
import 'dart:math';

import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/entrance_sound_playback.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_join_guard.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_voice_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/transport_recovery.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class GatewayEvents {
  GatewayEvents(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? queuedJoinRetryTimer;

  int _queuedJoinAttemptGeneration = -1;

  int _queuedJoinRetries = 0;

  Timer? postReadyReassertTimer;

  Timer? unavailableGuildTimer;

  String? _reassertedConnectionId;

  void schedulePostReadyVoiceReassert() {
    postReadyReassertTimer?.cancel();
    postReadyReassertTimer = null;
    state.mesh?.handleGatewayResumed();
    if (!state.isConnected) {
      return;
    }
    final int generation = _ctx.connectGeneration;
    postReadyReassertTimer = Timer(kPostReadyVoiceReassertDelay, () {
      postReadyReassertTimer = null;
      if (!ref.mounted ||
          generation != _ctx.connectGeneration ||
          !state.isConnected) {
        return;
      }
      _reassertSelfVoiceStateIfMissing();
    });
  }

  void _reassertSelfVoiceStateIfMissing() {
    final VoiceSessionState s = state;
    final String? connectionId = s.activeConnectionId;
    final String? channelId = s.channelId;
    if (connectionId == null || channelId == null || channelId.isEmpty) {
      return;
    }
    final Map<String, VoiceState> voiceStates = ref.read(
      voiceStatesMapProvider(readAccountUserId(ref)),
    );
    if (voiceStatesContainConnection(
      voiceStates: voiceStates,
      connectionId: connectionId,
    )) {
      if (voiceStateBelongsToOtherSession(
        voiceStateSessionId: _ctx.teardown
            .selfConnectionVoiceState()
            ?.sessionId,
        gatewaySessionId: ref.read(gatewayConnectionProvider).sessionId,
      )) {
        _ctx.recovery.rejoinUnderCurrentSession();
      }
      return;
    }
    _reassertedConnectionId = connectionId;
    talker.info(
      '[Voice] Own voice state missing after gateway READY; re-asserting '
      '(channelId=$channelId, connectionId=$connectionId).',
    );
    final bool selfVideo =
        s.liveKitRoom?.localParticipant?.isCameraEnabled() ??
        s.transport?.local.hasCamera ??
        false;
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: channelId,
            selfMute: _ctx.pendingSelfMute,
            selfDeaf: _ctx.pendingSelfDeaf,
            selfVideo: selfVideo,
            selfStream: _ctx.screenShare.lastReportedSelfStream ?? false,
            connectionId: connectionId,
            isMobile: isFluxerNativeMobileOs,
            p2p: s.mesh != null ? true : null,
          ),
        );
  }

  void handleSelfVoiceStateUpdate(VoiceState voiceState) {
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null || voiceState.userId != userId) {
      return;
    }
    final String? connectionId = state.activeConnectionId;
    if (connectionId == null) {
      return;
    }
    if (voiceState.connectionId != null &&
        voiceState.connectionId != connectionId) {
      return;
    }
    if (voiceState.channelId == null) {
      _ctx.recovery.scheduleDeferredServerDisconnect(connectionId);
      return;
    }
    _ctx.recovery.cancelDeferredServerDisconnect();
    _ctx.engine.onSelfVoiceState(voiceState);
    _ctx.connection.syncPendingSelfAudioFlags(
      selfMute: voiceState.selfMute,
      selfDeaf: voiceState.selfDeaf,
    );
    final EffectiveAudioState audio = effectiveAudioStateFromVoiceState(
      voiceState: voiceState,
      fallbackSelfMute: _ctx.pendingSelfMute,
      fallbackSelfDeaf: _ctx.pendingSelfDeaf,
    );
    final ({bool micShouldPublish, bool effectiveDeaf}) audioKey = (
      micShouldPublish: audio.micShouldPublish,
      effectiveDeaf: audio.effectiveDeaf,
    );
    final bool isStage = ref
        .read(stageChannelIndexProvider(readAccountUserId(ref)))
        .isStage(voiceState.channelId);
    if (isStage && state.isConnected) {
      _ctx.connection.runVoiceAsync(
        () => _ctx.permissions.enforceStreamPermission(
          reason: 'stage_voice_state',
        ),
        label: 'enforce stage stream permission',
      );
    }
    final bool canPublish = _ctx.permissions.canPublishAudioInChannel();
    final bool stagePublishChanged =
        isStage && canPublish != _ctx.localAudio.lastCanPublishAudio;
    if (audioKey == _ctx.localAudio.lastSelfAudioKey && !stagePublishChanged) {
      return;
    }
    _ctx.localAudio.lastSelfAudioKey = audioKey;
    if (isStage) {
      _ctx.localAudio.lastCanPublishAudio = canPublish;
    }
    if (state.isConnected || state.isConnecting) {
      _ctx.connection.runVoiceAsync(
        () => _ctx.remoteAudio.reconcileRemoteAudioSubscriptions(
          deaf: audio.effectiveDeaf,
          reason: 'voice_state_update',
        ),
        label: 'reconcile remote audio after voice state',
      );
    }
    if (state.isConnected) {
      unawaited(
        _ctx.localAudio.reconcileLocalAudioPublish(
          reason: 'voice_state_update',
        ),
      );
    }
  }

  bool handleGuildUnavailable(String guildId) {
    if (!voiceSessionIsInGuild(state: state, guildId: guildId)) {
      return false;
    }
    talker.info(
      '[Voice] Guild is unavailable, keeping the call for now '
      '(guildId=$guildId, channelId=${state.channelId}).',
    );
    unavailableGuildTimer?.cancel();
    unavailableGuildTimer = Timer(kUnavailableGuildVoiceGrace, () {
      unavailableGuildTimer = null;
      if (ref.mounted) {
        handleGuildDeleted(guildId);
      }
    });
    return true;
  }

  void handleGuildAvailable(String guildId) {
    if (!voiceSessionIsInGuild(state: state, guildId: guildId)) {
      return;
    }
    cancelUnavailableGuildTimer();
    schedulePostReadyVoiceReassert();
  }

  void cancelUnavailableGuildTimer() {
    unavailableGuildTimer?.cancel();
    unavailableGuildTimer = null;
  }

  void handleGuildDeleted(String guildId) {
    if (!voiceSessionIsInGuild(state: state, guildId: guildId)) {
      return;
    }
    talker.info(
      '[Voice] Leaving voice: guild is gone or unavailable '
      '(guildId=$guildId, channelId=${state.channelId}).',
    );
    unawaited(_ctx.teardown.leaveVoice(endCall: false));
  }

  void handleEntranceSoundPlay(EntranceSoundPlayEvent event) {
    if (!state.isConnected || state.channelId != event.channelId) {
      return;
    }
    if (_ctx.connection.effectiveAudioStateForSelfConnection().effectiveDeaf) {
      return;
    }
    final SoundPreferencesState prefs = ref.read(soundPreferencesProvider);
    if (prefs.allSoundsDisabled) {
      return;
    }
    final VoiceSettingsState voiceSettings = ref.read(voiceSettingsProvider);
    if (voiceSettings.entranceSoundMutes[event.userId] ?? false) {
      return;
    }
    final double volume = entranceSoundPlayerVolume(
      masterVolumePercent: prefs.masterVolume,
      outputVolumePercent: voiceSettings.outputVolume,
      listenerVolumePercent:
          voiceSettings.entranceSoundVolumes[event.userId] ??
          kDefaultVoiceVolumePercent,
    );
    if (volume <= 0) {
      return;
    }
    unawaited(
      ref
          .read(entranceSoundPlayerProvider)
          .play(url: event.url, volume: volume),
    );
  }

  void handleVoiceJoinQueued(VoiceJoinQueuedEvent event) {
    if (state.isConnected || !state.isConnecting) {
      return;
    }
    if (_ctx.expectedChannelId != event.channelId ||
        normalizeVoiceGuildId(event.guildId) != _ctx.expectedGuildId) {
      return;
    }
    final int generation = _ctx.connectGeneration;
    _queuedJoinRetries = _queuedJoinAttemptGeneration == generation
        ? _queuedJoinRetries + 1
        : 1;
    _queuedJoinAttemptGeneration = generation;
    _ctx.watchdogs.cancelConnectWatchdog();
    if (_queuedJoinRetries > kQueuedJoinMaxRetries) {
      talker.warning(
        '[Voice] Join stayed queued too long, giving up '
        '(channelId=${event.channelId}, retries=$_queuedJoinRetries).',
      );
      handleGatewayError(
        const GatewayErrorEvent(code: 'STAGE_FULL', message: ''),
      );
      return;
    }
    final int baseDelay = event.retryAfterMs.clamp(0, kQueuedJoinMaxRetryMs);
    final int jitter = Random().nextInt(
      max(kQueuedJoinMinJitterMs, baseDelay ~/ 2),
    );
    talker.info(
      '[Voice] Join queued, retrying in ${baseDelay + jitter}ms '
      '(channelId=${event.channelId}).',
    );
    final String channelId = event.channelId;
    queuedJoinRetryTimer = Timer(
      Duration(milliseconds: baseDelay + jitter),
      () {
        if (!ref.mounted ||
            _ctx.connectGeneration != generation ||
            state.isConnected ||
            !state.isConnecting ||
            _ctx.expectedChannelId != channelId) {
          return;
        }
        _ctx.watchdogs.armConnectWatchdog(generation);
        ref
            .read(gatewayConnectionProvider)
            .updateVoiceState(
              GatewayVoiceStateUpdate(
                guildId: _ctx.expectedGuildId,
                channelId: channelId,
                selfMute: _ctx.pendingSelfMute,
                selfDeaf: _ctx.pendingSelfDeaf,
                selfVideo: false,
                selfStream: false,
                isMobile: isFluxerNativeMobileOs,
              ),
            );
      },
    );
  }

  void handleGatewayError(GatewayErrorEvent event) {
    final bool asked =
        _ctx.engine.isAwaitingGrant ||
        (_reassertedConnectionId != null &&
            _reassertedConnectionId == state.activeConnectionId);
    if (event.code == GatewayErrorCodes.voiceConnectionNotFound &&
        state.isConnected &&
        asked) {
      _reassertedConnectionId = null;
      _ctx.recovery.rejoinUnderCurrentSession();
      return;
    }
    final String? errorMessage = resolveVoiceGatewayJoinError(
      event.code,
      fluxerVoice: event.fluxerVoice,
    );
    if (errorMessage == null) {
      return;
    }
    if (!state.isConnecting || state.isConnected) {
      return;
    }
    talker.warning('[Voice] Join rejected: ${event.code}');
    final String? channelId = state.channelId;
    final bool consentRequired =
        errorMessage == kVoiceSessionErrorP2pConsentRequired;
    final bool engineUnavailable =
        errorMessage == kVoiceSessionErrorEngineUnavailable;
    final bool canRetry = consentRequired || engineUnavailable;
    _ctx.watchdogs.cancelConnectWatchdog();
    _ctx.connectGeneration++;
    _ctx.expectedGuildId = null;
    _ctx.expectedChannelId = null;
    _ctx.pendingRingAfterConnect = false;
    _ctx.pendingRingSilently = false;
    _ctx.outboundRingRecipients = null;
    _ctx.connection.resetPendingSelfAudioFlags();
    _ctx.roomEvents.detachRoomEventsListener();
    _ctx.media.detachLocalParticipantListener();
    unawaited(_ctx.teardown.disconnectRoomOnly());
    state = state.copyWith(
      isConnecting: false,
      isConnected: false,
      isReconnecting: false,
      errorMessage: errorMessage,
      connectFailed: canRetry ? true : null,
      connectFailedTarget: canRetry && channelId != null
          ? VoiceConnectFailedTarget(
              channelId: channelId,
              guildId: state.guildId,
              failure: engineUnavailable
                  ? VoiceConnectFailure.engineUnavailable
                  : null,
            )
          : null,
      clearRoom: true,
      clearE2eeKey: true,
      clearChannel: true,
      clearActiveConnectionId: true,
    );
  }

  Future<void> handleChannelUpdated(String channelId) async {
    if (!state.isConnected || state.channelId != channelId) {
      return;
    }
    final int? previous = _ctx.lastChannelBitrate;
    final int next = await _ctx.localAudio.bitrateForChannel(channelId);
    if (!ref.mounted ||
        previous == next ||
        !state.isConnected ||
        state.channelId != channelId ||
        !_ctx.localAudio.shouldPublishMicrophone()) {
      return;
    }
    if (state.transport != null) {
      await _ctx.localAudio.setSessionMicrophoneEnabled(enabled: true);
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    await _ctx.hotSwap.voiceSettingsApplicator().applyMicrophonePublishSettings(
      room: room,
      channelBitrate: next,
    );
  }

  void handleChannelDeleted(String channelId) {
    if (!state.isInVoice || state.channelId != channelId) {
      return;
    }
    talker.info('[Voice] Leaving voice: channel was deleted ($channelId).');
    unawaited(_ctx.teardown.leaveVoice(endCall: false));
  }
}
