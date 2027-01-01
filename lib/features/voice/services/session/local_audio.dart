import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/transmit_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/device_selection.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/microphone_mute_tone.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/audio/publish_options.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class LocalAudio {
  LocalAudio(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  bool _ensuringMicrophone = false;

  Future<void>? _localAudioReconcileInFlight;

  ({String reason, int? attempt})? _localAudioReconcileRerun;

  ({bool micShouldPublish, bool effectiveDeaf})? lastSelfAudioKey;

  bool? lastCanPublishAudio;

  Timer? micPublishFailureRetryTimer;

  int micPublishFailureRetryCount = 0;

  bool shouldPublishMicrophone() {
    final EffectiveAudioState audio = _ctx.connection
        .effectiveAudioStateForSelfConnection();
    return audio.micShouldPublish &&
        _ctx.permissions.canPublishAudioInChannel();
  }

  Future<int> currentChannelBitrate() {
    return bitrateForChannel(state.channelId ?? _ctx.expectedChannelId);
  }

  Future<int> bitrateForChannel(String? channelId) async {
    final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
    final db.Channel? row = channelId == null || channelId.isEmpty
        ? null
        : await database.channelDao.getChannelById(channelId);
    final String? guildId = row?.guildId;
    final db.Server? server = guildId == null || guildId.isEmpty
        ? null
        : await database.guildDao.getServerById(guildId);
    final int bitrate = resolveVoiceChannelAudioBitrateBps(
      row?.bitrate,
      server == null
          ? null
          : (jsonDecode(server.featuresJson) as List<dynamic>).cast<String>(),
    );
    _ctx.lastChannelBitrate = bitrate;
    return bitrate;
  }

  bool _microphoneWanted = false;

  Future<void> setSessionMicrophoneEnabled({required bool enabled}) async {
    _microphoneWanted = enabled;
    if (_ctx.connection.shouldDeferWebRtcMediaWork('microphone_publish')) {
      return;
    }
    if (enabled) {
      await _prepareCapture();
      if (!ref.mounted || !_microphoneWanted) {
        return;
      }
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    final VoiceTransport? transport = state.transport;
    if (transport != null) {
      final int channelBitrate = await currentChannelBitrate();
      if (enabled != _microphoneWanted) {
        return;
      }
      refreshMicrophoneGate();
      await transport.setMicrophoneEnabled(
        enabled: enabled,
        options: applicator.buildAudioCaptureOptions(settings),
        engine: engineCapture(settings),
        inputGain: inputVoiceVolumePercentToGain(settings.inputVolume),
        maxBitrate: channelBitrate,
      );
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    await applicator.setMicrophoneEnabled(
      room: room,
      settings: settings,
      enabled: enabled,
      channelBitrate: await currentChannelBitrate(),
    );
    if (enabled) {
      refreshMicrophoneGate();
    }
  }

  Future<void> _prepareCapture() async {
    await silenceSystemMuteTone();
    if (ref.mounted) {
      await ref.read(voiceNoiseFilterProvider.notifier).prepareCapture();
    }
  }

  void refreshMicrophoneGate() =>
      applyMicrophoneGate(open: ref.read(voiceMicrophoneGateOpenProvider));

  void applyMicrophoneGate({required bool open}) {
    final VoiceTransport? transport = state.transport;
    if (transport != null) {
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      transport.setMicrophoneGate((
        open: open,
        pushToTalk: ref.read(voicePushToTalkActiveProvider),
        priority:
            ref.read(voicePrioritySpeakerProvider) &&
            _ctx.permissions.canPrioritySpeakInChannel(),
        activityThreshold: voiceActivityGateApplies(settings)
            ? settings.vadThreshold
            : null,
      ));
      state.engine?.setMutedSpeechDetection(
        enabled:
            settings.warnWhenTalkingMuted &&
            defaultTargetPlatform == TargetPlatform.android,
      );
      return;
    }
    final LocalTrackPublication? publication = state
        .liveKitRoom
        ?.localParticipant
        ?.getTrackPublicationBySource(TrackSource.microphone);
    final LocalTrack? track = publication?.track;
    if (track == null) {
      return;
    }
    track.mediaStreamTrack.enabled = open;
  }

  Future<void> refreshMicrophone({bool reopen = false}) async {
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    final VoiceTransport? transport = state.transport;
    if (transport != null) {
      await transport.refreshMicrophone(
        options: applicator.buildAudioCaptureOptions(settings),
        engine: engineCapture(settings),
        inputGain: inputVoiceVolumePercentToGain(settings.inputVolume),
        reopen: reopen,
      );
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    try {
      await applicator.refreshMicrophone(
        room: room,
        settings: settings,
        channelBitrate: await currentChannelBitrate(),
      );
    } on Object catch (error) {
      talker.warning('[Voice] Microphone restart failed: $error');
      if (ref.mounted) {
        await reconcileLocalAudioPublish(
          reason: 'microphone_restart_failed',
          attempt: _ctx.connectGeneration,
        );
      }
      return;
    }
    if (ref.mounted) {
      refreshMicrophoneGate();
    }
  }

  Future<void> applyVoiceOutputRouting(VoiceSettingsState settings) async {
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    await applicator.applySpeakerOutput(settings: settings);
    await applyAudioOutputDevice(settings.outputDeviceId);
    await state.transport?.selectStreamOutput(settings.streamOutputDeviceId);
  }

  Future<void> applyAudioOutputDevice(String outputDeviceId) async {
    await state.transport?.selectOutput(outputDeviceId);
    await voiceDeviceSelection.applyOutput(outputDeviceId);
  }

  Future<void> onVoiceSettingsChanged(
    VoiceSettingsState? previous,
    VoiceSettingsState next,
  ) async {
    if (!state.isInVoice) {
      return;
    }
    final ResolvedVoiceProcessing? previousProcessing = previous == null
        ? null
        : _ctx.hotSwap.voiceSettingsApplicator().resolveProcessing(previous);
    final bool processingChanged =
        previous == null ||
        previous.voiceProcessingMode != next.voiceProcessingMode ||
        previous.noiseSuppressionBackend != next.noiseSuppressionBackend;
    if (processingChanged) {
      await _prepareCapture();
      if (!ref.mounted || !state.isInVoice) {
        return;
      }
    }
    final VoiceSettingsApplicator applicator = _ctx.hotSwap
        .voiceSettingsApplicator();
    final bool outputRoutingChanged =
        previous == null ||
        previous.outputDeviceId != next.outputDeviceId ||
        previous.streamOutputDeviceId != next.streamOutputDeviceId ||
        ((previous.outputRoute != next.outputRoute ||
                previous.outputRouteOverride != next.outputRouteOverride ||
                previous.outputDeviceOverride != next.outputDeviceOverride) &&
            !Platform.isIOS);
    if (outputRoutingChanged) {
      await applyVoiceOutputRouting(next);
    }
    final Room? room = state.liveKitRoom;
    final VoiceTransport? transport = state.transport;
    if ((room == null && transport == null) || !state.isConnected) {
      return;
    }
    final bool audioChanged =
        previous == null ||
        previousProcessing == null ||
        voiceCaptureRestartRequired(
          previousSettings: previous,
          previous: previousProcessing,
          nextSettings: next,
          next: applicator.resolveProcessing(next),
        );
    final bool inputVolumeChanged =
        previous == null || previous.inputVolume != next.inputVolume;
    final bool cameraChanged =
        previous == null ||
        previous.videoDeviceId != next.videoDeviceId ||
        previous.cameraFacing != next.cameraFacing ||
        previous.cameraResolution != next.cameraResolution;
    final bool screenShareQualityChanged =
        previous != null &&
        (previous.streamingMode != next.streamingMode ||
            previous.screenshareResolution != next.screenshareResolution ||
            previous.videoFrameRate != next.videoFrameRate ||
            previous.screenShareBitrate != next.screenShareBitrate);
    if (transport != null) {
      await _ctx.transports.applySettingsChange(
        transport,
        next,
        audioChanged:
            audioChanged ||
            (state.engine != null &&
                engineCapture(previous) != engineCapture(next)),
        inputVolumeChanged: inputVolumeChanged,
        cameraChanged: cameraChanged,
        screenShareQualityChanged: screenShareQualityChanged,
      );
      refreshMicrophoneGate();
    } else if (room != null) {
      if (audioChanged) {
        if (shouldPublishMicrophone()) {
          await refreshMicrophone();
        }
      } else if (inputVolumeChanged) {
        final LocalParticipant? participant = room.localParticipant;
        if (participant != null) {
          await applicator.applyInputVolumeToMicrophone(
            participant: participant,
            inputVolumePercent: next.inputVolume,
          );
        }
      }
      if (cameraChanged) {
        final VoiceState? vs = _ctx.teardown.selfConnectionVoiceState();
        await applicator.refreshCamera(
          room: room,
          settings: next,
          cameraEnabled: vs?.selfVideo ?? false,
        );
      }
      final bool screenShareCodecChanged =
          previous == null ||
          previous.preferredScreenShareCodec !=
              next.preferredScreenShareCodec ||
          previous.screenShareAv1OptIn != next.screenShareAv1OptIn ||
          previous.screenShareHevcOptIn != next.screenShareHevcOptIn;
      final bool sharing = _ctx.screenShare.hasPublishedLocalScreenShareVideo(
        requireTrack: false,
      );
      if (screenShareCodecChanged && sharing && !Platform.isAndroid) {
        _ctx.screenShare.refreshingScreenShare = true;
        try {
          await applicator.refreshScreenShare(room: room, settings: next);
        } finally {
          _ctx.screenShare.refreshingScreenShare = false;
        }
      } else if (screenShareQualityChanged && sharing) {
        _ctx.screenShare.refreshingScreenShare = true;
        try {
          await applicator.applyLiveScreenShareSettings(
            room: room,
            settings: next,
          );
        } finally {
          _ctx.screenShare.refreshingScreenShare = false;
        }
      }
    }
    final bool participantVolumesChanged =
        previous == null ||
        previous.participantVolumes != next.participantVolumes;
    final bool participantLocalMutesChanged =
        previous == null ||
        previous.participantLocalMutes != next.participantLocalMutes;
    final bool participantBalancesChanged =
        previous == null ||
        previous.participantBalances != next.participantBalances;
    final bool outputVolumeChanged =
        previous == null || previous.outputVolume != next.outputVolume;
    if (participantVolumesChanged ||
        participantLocalMutesChanged ||
        participantBalancesChanged ||
        outputVolumeChanged) {
      await _ctx.remoteAudio.applyAllParticipantVolumes();
    }
  }

  Future<void> ensureLocalMicrophone({
    required String reason,
    required int attempt,
  }) async {
    if (!_ctx.media.isLatestRoomAttempt(attempt) || !state.isConnected) {
      return;
    }
    if (_ensuringMicrophone) {
      return;
    }
    _ensuringMicrophone = true;
    try {
      await reconcileLocalAudioPublish(reason: reason, attempt: attempt);
    } finally {
      _ensuringMicrophone = false;
    }
  }

  Future<void> reconcileLocalAudioPublish({
    required String reason,
    int? attempt,
  }) {
    final Future<void>? inFlight = _localAudioReconcileInFlight;
    if (inFlight != null) {
      _localAudioReconcileRerun = (reason: reason, attempt: attempt);
      return inFlight;
    }
    final Future<void> run = _runLocalAudioReconcileLoop(
      reason: reason,
      attempt: attempt,
    );
    _localAudioReconcileInFlight = run;
    return run.whenComplete(() {
      if (identical(_localAudioReconcileInFlight, run)) {
        _localAudioReconcileInFlight = null;
      }
    });
  }

  Future<void> _runLocalAudioReconcileLoop({
    required String reason,
    int? attempt,
  }) async {
    String nextReason = reason;
    int? nextAttempt = attempt;
    while (true) {
      _localAudioReconcileRerun = null;
      try {
        await _reconcileLocalAudioPublishOnce(
          reason: nextReason,
          attempt: nextAttempt,
        );
      } on Object catch (error, stackTrace) {
        if (isTransientNetworkError(error)) {
          talker.debug(
            '[Voice] Reconcile audio ($nextReason) failed: $error',
            error,
            stackTrace,
          );
        } else {
          talker.warning(
            '[Voice] Reconcile audio ($nextReason) failed: $error',
            error,
            stackTrace,
          );
        }
      }
      final ({String reason, int? attempt})? rerun = _localAudioReconcileRerun;
      _localAudioReconcileRerun = null;
      if (rerun == null || !ref.mounted) {
        return;
      }
      nextReason = rerun.reason;
      nextAttempt = rerun.attempt;
    }
  }

  void _clearMicPublishFailure() {
    micPublishFailureRetryTimer?.cancel();
    micPublishFailureRetryTimer = null;
    micPublishFailureRetryCount = 0;
    if (state.errorMessage == kVoiceSessionErrorMicPublish) {
      state = state.copyWith(clearError: true);
    }
  }

  void _scheduleMicPublishFailureRetry() {
    micPublishFailureRetryTimer?.cancel();
    final int generation = _ctx.connectGeneration;
    final Duration delay =
        kMicPublishFailureRetryDelays[micPublishFailureRetryCount.clamp(
          0,
          kMicPublishFailureRetryDelays.length - 1,
        )];
    micPublishFailureRetryCount++;
    micPublishFailureRetryTimer = Timer(delay, () {
      micPublishFailureRetryTimer = null;
      if (!ref.mounted || generation != _ctx.connectGeneration) {
        return;
      }
      unawaited(
        reconcileLocalAudioPublish(
          reason: 'mic_publish_retry',
          attempt: generation,
        ),
      );
    });
  }

  Future<void> _reconcileLocalAudioPublishOnce({
    required String reason,
    int? attempt,
  }) async {
    if (!state.isConnected || !_ctx.connection.isTransportConnected()) {
      return;
    }
    if (attempt != null && !_ctx.media.isLatestRoomAttempt(attempt)) {
      return;
    }
    if (!_ctx.permissions.canPublishAudioInChannel()) {
      _clearMicPublishFailure();
      await setSessionMicrophoneEnabled(enabled: false);
      final VoiceState? vs = _ctx.teardown.selfConnectionVoiceState();
      if (vs != null && !vs.selfMute) {
        await _ctx.media.applySelfVoiceState(
          selfMute: true,
          selfDeaf: vs.selfDeaf,
          selfVideo: vs.selfVideo,
        );
      }
      return;
    }
    final EffectiveAudioState audio = _ctx.connection
        .effectiveAudioStateForSelfConnection();
    talker.debug(
      '[Voice] Reconcile audio ($reason): micShouldPublish=${audio.micShouldPublish} '
      'effectiveMute=${audio.effectiveMute}',
    );
    if (!audio.micShouldPublish) {
      _clearMicPublishFailure();
      await setSessionMicrophoneEnabled(enabled: false);
      return;
    }
    Object? lastError;
    for (int i = 0; i <= kMicPublishRetryDelays.length; i++) {
      if (attempt != null && !_ctx.media.isLatestRoomAttempt(attempt)) {
        return;
      }
      try {
        await setSessionMicrophoneEnabled(enabled: true);
        _clearMicPublishFailure();
        return;
      } on Object catch (e) {
        lastError = e;
        if (!isTrackPublishFailure(e)) {
          unawaited(
            _ctx.teardown.handleCaptureFailure(
              MediaPermissionBlockedKind.microphone,
              e,
            ),
          );
          rethrow;
        }
        if (i < kMicPublishRetryDelays.length) {
          talker.warning(
            '[Voice] Mic publish retry ${i + 1} after failure: $e',
          );
          await Future<void>.delayed(kMicPublishRetryDelays[i]);
        }
      }
    }
    talker.warning(
      '[Voice] Microphone publish failed (retrying later): $lastError',
    );
    try {
      await setSessionMicrophoneEnabled(enabled: false);
    } on Object catch (error) {
      talker.debug('[Voice] Failed to release mic after publish error: $error');
    }
    state = state.copyWith(errorMessage: kVoiceSessionErrorMicPublish);
    _scheduleMicPublishFailureRetry();
  }

  bool isInStageChannel() => ref
      .read(stageChannelIndexProvider(readAccountUserId(ref)))
      .isStage(state.channelId);
}
