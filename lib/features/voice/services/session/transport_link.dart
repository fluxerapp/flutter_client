import 'dart:async';

import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/connection/media_teardown.dart';
import 'package:fluxer_app/features/voice/utils/connection/server_update_decision.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class TransportLink {
  TransportLink(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get _state => _ctx.state;

  set _state(VoiceSessionState value) => _ctx.state = value;

  Ref get _ref => _ctx.ref;

  int _grants = 0;

  bool Function() claim(int attempt) {
    final int grant = ++_grants;
    return () => attempt == _ctx.connectGeneration && grant == _grants;
  }

  Future<bool> replaceCurrent({
    required String connectionId,
    required String channelId,
    required bool Function() isCurrent,
  }) async {
    while (_ctx.connectLiveKitInFlight != null) {
      await _ctx.connectLiveKitInFlight;
      if (!isCurrent()) {
        return false;
      }
    }
    while (_ctx.hotSwap.regionHotSwapInFlight != null) {
      await _ctx.hotSwap.regionHotSwapInFlight;
      if (!isCurrent()) {
        return false;
      }
    }
    final String? movedFrom = _ctx.voiceMovePreviousChannelId;
    _ctx.voiceMovePreviousChannelId = null;
    await _ctx.teardown.disconnectRoomOnly(
      skipGatewayDisconnect: !shouldSendVoiceDisconnectForReplacedRoom(
        state: _state,
        incomingConnectionId: connectionId,
      ),
      releaseAudioSession: false,
      replacing: true,
    );
    if (!isCurrent()) {
      return false;
    }
    if (movedFrom != null && movedFrom.isNotEmpty && movedFrom != channelId) {
      playSound(FluxerSfxClip.userMove);
    }
    return true;
  }

  Future<bool> attach(
    VoiceTransport transport, {
    required int attempt,
    required String? guildId,
    String? endpoint,
  }) async {
    _ctx.managedTransport = transport;
    _ctx.activeConnectionGuildId = guildId;
    _ctx.boundRoomAttemptId = attempt;
    _ctx.intentionalLiveKitTeardown = false;
    _state = _state.copyWith(
      isConnecting: true,
      activeConnectionId: transport.connectionId,
      voiceServerEndpoint: endpoint,
      transport: transport,
      channelId: transport.channelId,
      guildId: guildId,
    );
    await _ctx.teardown.acquireVoiceAudioSession();
    return attempt == _ctx.connectGeneration &&
        identical(_state.transport, transport);
  }

  void onConnected(VoiceTransport transport, {required int attempt}) {
    _ctx.livekit.onTransportConnected(
      attempt: attempt,
      resolvedChannelId: transport.channelId,
      resolvedGuildId: _state.guildId,
      connectionId: transport.connectionId,
      localParticipant: transport.local,
    );
    if (_ctx.startWithVideoAfterConnect) {
      _ctx.startWithVideoAfterConnect = false;
      unawaited(_ctx.livekit.enableCameraAfterConnect(attempt: attempt));
    }
  }

  void onReconnected({required int attempt}) {
    _state = _state.copyWith(isReconnecting: false);
    _ctx.connection.runVoiceAsync(
      () => _ctx.localAudio.applyVoiceOutputRouting(
        _ref.read(voiceSettingsProvider),
      ),
      label: 'reapply output route after reconnect',
    );
    _ctx.connection.runVoiceAsync(
      () => _ctx.connection.reconcileRemoteAudioForSelfConnection(
        reason: 'room_reconnected',
      ),
      label: 'reconcile remote audio after reconnect',
    );
    _ctx.connection.runVoiceAsync(
      () => _ctx.localAudio.reconcileLocalAudioPublish(
        reason: 'room_reconnected',
        attempt: attempt,
      ),
      label: 'reconcile local publish after reconnect',
    );
  }

  void playSound(FluxerSfxClip clip) {
    unawaited(
      playFluxerSoundEffect(
        prefs: _ref.read(soundPreferencesProvider),
        sfx: _ref.read(fluxerSfxProvider),
        clip: clip,
      ),
    );
  }

  Future<void> close(VoiceTransport transport) async {
    _ctx.mesh.cancelConversion();
    if (identical(_ctx.managedTransport, transport)) {
      _ctx.managedTransport = null;
    }
    if (identical(_state.transport, transport)) {
      _state = _state.copyWith(clearRoom: true);
      await waitForVoiceMediaWidgetsToRelease();
      await drainVoiceMediaHandoffs(_ref);
    }
    _ctx.engine.onCallEnded();
    await transport.close();
  }

  Future<void> applySettingsChange(
    VoiceTransport transport,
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
      await transport.refreshMicrophone(
        options: applicator.buildAudioCaptureOptions(next),
        engine: engineCapture(next),
        inputGain: inputGain,
      );
    } else if (inputVolumeChanged) {
      await transport.applyInputGain(inputGain);
    }
    if (cameraChanged) {
      try {
        await transport.applyCameraOptions(
          applicator.buildCameraCaptureOptions(next),
        );
      } finally {
        await _ctx.media.reportLostCamera();
      }
    }
    if (screenShareQualityChanged) {
      await transport.applyScreenShareTarget(
        options: applicator.buildScreenShareCaptureOptions(next),
        target: (VideoDimensions? source) =>
            applicator.screenShareTarget(next, source: source),
      );
    }
  }
}
