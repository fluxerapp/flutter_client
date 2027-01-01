import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/callkit/microphone_service.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_platform.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class SelfMedia {
  SelfMedia(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Future<void> toggleSelfMute() async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      await ref.read(localVoiceStateProvider.notifier).toggleSelfMute();
      final bool muted = ref.read(localVoiceStateProvider).selfMute;
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: muted ? FluxerSfxClip.mute : FluxerSfxClip.unmute,
        ),
      );
      return;
    }
    final bool nextMute = !_ctx.pendingSelfMute;
    if (!nextMute) {
      final bool micGranted = await _ctx.teardown
          .ensureSystemPermissionForVoice(
            SystemPermissionKind.microphone,
            deniedErrorCode: kVoiceSessionErrorMicPermission,
          );
      if (!ref.mounted || !micGranted) {
        return;
      }
      unawaited(refreshAndroidMicrophoneService());
    }
    if (!nextMute && _ctx.pendingSelfDeaf) {
      final LocalVoiceState local = ref.read(localVoiceStateProvider.notifier);
      await local.setSelfDeaf(deafened: false);
      await local.setSelfMute(muted: false);
      _ctx.mutedBeforeDeafen = false;
      await applySelfVoiceState(
        selfMute: false,
        selfDeaf: false,
        selfVideo: _ctx.teardown.selfConnectionVoiceState()?.selfVideo ?? false,
      );
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.undeaf,
        ),
      );
      return;
    }
    await setSelfMute(isMuted: nextMute, playSound: true);
    await ref
        .read(localVoiceStateProvider.notifier)
        .setSelfMute(muted: nextMute);
  }

  Future<void> setSelfMute({
    required bool isMuted,
    bool playSound = false,
  }) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    if (_ctx.pendingSelfMute == isMuted) {
      return;
    }
    await applySelfVoiceState(
      selfMute: isMuted,
      selfDeaf: _ctx.pendingSelfDeaf,
      selfVideo: _ctx.teardown.selfConnectionVoiceState()?.selfVideo ?? false,
    );
    if (playSound) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: isMuted ? FluxerSfxClip.mute : FluxerSfxClip.unmute,
        ),
      );
    }
  }

  Future<void> toggleSelfDeafen() async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      final bool wasDeaf = ref.read(localVoiceStateProvider).selfDeaf;
      await ref.read(localVoiceStateProvider.notifier).toggleSelfDeaf();
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: wasDeaf ? FluxerSfxClip.undeaf : FluxerSfxClip.deaf,
        ),
      );
      return;
    }
    final VoiceState? vs = _ctx.teardown.selfConnectionVoiceState();
    final bool isDeaf = _ctx.pendingSelfDeaf;
    final LocalVoiceState localState = ref.read(
      localVoiceStateProvider.notifier,
    );
    if (!isDeaf) {
      _ctx.mutedBeforeDeafen = _ctx.pendingSelfMute;
    }
    await localState.setSelfDeaf(deafened: !isDeaf);
    final LocalVoiceStateData local = ref.read(localVoiceStateProvider);
    await applySelfVoiceState(
      selfMute: local.selfMute || _ctx.mutedBeforeDeafen,
      selfDeaf: local.selfDeaf,
      selfVideo: vs?.selfVideo ?? false,
    );
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: isDeaf ? FluxerSfxClip.undeaf : FluxerSfxClip.deaf,
      ),
    );
  }

  bool get _isCameraMissing {
    final VoiceTransport? transport = state.transport;
    return transport != null && !transport.isCameraOn;
  }

  Future<void> reportLostCamera() async {
    if (!_isCameraMissing ||
        !(_ctx.teardown.selfConnectionVoiceState()?.selfVideo ?? false)) {
      return;
    }
    await applySelfVoiceState(
      selfMute: _ctx.pendingSelfMute,
      selfDeaf: _ctx.pendingSelfDeaf,
      selfVideo: false,
    );
  }

  Future<void> toggleSelfVideo() async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null || !s.isConnected) {
      return;
    }
    if (_ctx.togglingVideo) {
      return;
    }
    final VoiceState? vs = _ctx.teardown.selfConnectionVoiceState();
    final bool nextVideo = !(vs?.selfVideo ?? false);
    if (!_ctx.connection.hasTransport()) {
      return;
    }
    if (nextVideo && !_ctx.permissions.canStreamInChannel()) {
      talker.warning(
        '[Voice] toggleSelfVideo blocked: no stream permission in channel.',
      );
      return;
    }
    if (nextVideo) {
      final bool camOk = await _ctx.teardown.ensureSystemPermissionForVoice(
        SystemPermissionKind.camera,
        deniedErrorCode: kVoiceSessionErrorCameraPermission,
      );
      if (!ref.mounted || !camOk) {
        return;
      }
    }
    _ctx.togglingVideo = true;
    try {
      try {
        await _ctx.livekit.setSessionCameraEnabled(enabled: nextVideo);
      } on Object catch (e) {
        talker.error('[Voice] setCameraEnabled: $e');
        unawaited(
          _ctx.teardown.handleCaptureFailure(
            MediaPermissionBlockedKind.camera,
            e,
          ),
        );
        return;
      }
      if (nextVideo && _isCameraMissing) {
        return;
      }
      await applySelfVoiceState(
        selfMute: _ctx.pendingSelfMute,
        selfDeaf: _ctx.pendingSelfDeaf,
        selfVideo: nextVideo,
      );
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: nextVideo ? FluxerSfxClip.cameraOn : FluxerSfxClip.cameraOff,
        ),
      );
    } finally {
      _ctx.togglingVideo = false;
    }
  }

  Future<void> stopSelfMedia({
    required String screenShareNotificationText,
  }) async {
    if (_ctx.teardown.selfConnectionVoiceState()?.selfVideo ?? false) {
      await toggleSelfVideo();
    }
    if (_ctx.screenShare.hasPublishedLocalScreenShareVideo(
      requireTrack: false,
    )) {
      await _ctx.screenShare.toggleSelfStream(
        screenShareNotificationText: screenShareNotificationText,
      );
    }
  }

  Future<void> flipCamera() async {
    if (!isMobileVoiceCameraPlatform()) {
      return;
    }
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null || !s.isConnected) {
      return;
    }
    final VoiceState? vs = _ctx.teardown.selfConnectionVoiceState();
    if (!(vs?.selfVideo ?? false)) {
      return;
    }
    if (_ctx.togglingVideo) {
      return;
    }
    _ctx.togglingVideo = true;
    try {
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      final VoiceCameraFacing nextFacing = settings.cameraFacing.switched();
      await ref
          .read(voiceSettingsProvider.notifier)
          .setCameraFacing(nextFacing);
      final VoiceTransport? transport = s.transport;
      final Room? room = s.liveKitRoom;
      if (transport != null) {
        await transport.applyCameraOptions(cameraCaptureOptions());
      } else if (room != null) {
        await _ctx.hotSwap.voiceSettingsApplicator().refreshCamera(
          room: room,
          settings: ref.read(voiceSettingsProvider),
          cameraEnabled: true,
        );
      }
    } finally {
      _ctx.togglingVideo = false;
    }
  }

  Future<void> applySelfVoiceState({
    required bool selfMute,
    required bool selfDeaf,
    required bool selfVideo,
  }) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    _ctx.connection.syncPendingSelfAudioFlags(
      selfMute: selfMute,
      selfDeaf: selfDeaf,
    );
    final String? connectionId = s.activeConnectionId;
    final VoiceState? current = _ctx.teardown.selfConnectionVoiceState();
    final bool selfStream = current?.selfStream ?? false;
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: s.channelId,
            selfMute: selfMute,
            selfDeaf: selfDeaf,
            selfVideo: selfVideo,
            selfStream: selfStream,
            connectionId: connectionId,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
    final EffectiveAudioState audio = computeEffectiveAudioState(
      selfMute: selfMute,
      selfDeaf: selfDeaf,
      serverMute: (current?.mute ?? false) || (current?.suppress ?? false),
      serverDeaf: current?.deaf ?? false,
    );
    if (_ctx.connection.hasTransport() && state.isConnected) {
      final bool micOn =
          audio.micShouldPublish && _ctx.permissions.canPublishAudioInChannel();
      try {
        await _ctx.localAudio.setSessionMicrophoneEnabled(enabled: micOn);
      } on Object catch (e) {
        unawaited(
          _ctx.teardown.handleCaptureFailure(
            MediaPermissionBlockedKind.microphone,
            e,
          ),
        );
        if (isTrackPublishFailure(e)) {
          talker.warning('[Voice] setMicrophoneEnabled failed: $e');
          state = state.copyWith(errorMessage: kVoiceSessionErrorMicPublish);
        } else {
          talker.error('[Voice] setMicrophoneEnabled: $e');
        }
      }
    }
    if (_ctx.connection.hasTransport() &&
        (state.isConnected || state.isConnecting)) {
      unawaited(
        _ctx.remoteAudio.reconcileRemoteAudioSubscriptions(
          deaf: audio.effectiveDeaf,
          reason: 'self_voice_state',
        ),
      );
    }
  }

  void _handleLocalParticipantChanged() {
    if (_ctx.screenShare.reconcilingSelfStream) {
      final bool published = _ctx.screenShare.hasPublishedLocalScreenShareVideo(
        requireTrack: false,
      );
      if (published != _ctx.screenShare.lastReportedSelfStream) {
        _ctx.screenShare.selfStreamReconcileDirty = true;
      }
      return;
    }
    unawaited(
      _ctx.screenShare.reconcileSelfStreamState(
        reason: 'local_participant_changed',
      ),
    );
  }

  void attachLocalParticipantListener(Listenable? participant) {
    if (participant == _ctx.observedLocalParticipant) {
      return;
    }
    detachLocalParticipantListener();
    if (participant == null) {
      return;
    }
    _ctx.observedLocalParticipant = participant;
    participant.addListener(_handleLocalParticipantChanged);
  }

  void detachLocalParticipantListener() {
    final Listenable? participant = _ctx.observedLocalParticipant;
    if (participant == null) {
      return;
    }
    participant.removeListener(_handleLocalParticipantChanged);
    _ctx.observedLocalParticipant = null;
  }

  bool isLatestRoomAttempt(int attempt) {
    return attempt == _ctx.connectGeneration &&
        attempt == _ctx.boundRoomAttemptId;
  }

  CameraCaptureOptions cameraCaptureOptions() {
    return _ctx.hotSwap.voiceSettingsApplicator().buildCameraCaptureOptions(
      ref.read(voiceSettingsProvider),
    );
  }
}
