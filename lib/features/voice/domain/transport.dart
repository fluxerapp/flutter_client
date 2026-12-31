import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

typedef VoiceMicrophoneGate = ({
  bool open,
  bool pushToTalk,
  bool priority,
  int? activityThreshold,
});

typedef VoiceEngineCapture = ({
  EngineNoiseSuppression noiseSuppression,
  EngineInputChannels inputChannels,
  bool stereo,
  bool systemEffects,
});

abstract interface class VoiceTransport implements VoiceMediaRoom, Listenable {
  String get connectionId;

  String get channelId;

  VoiceMediaParticipant get local;

  int get participantCount;

  Set<String> get speakingKeys;

  bool get isConnected;

  bool get isReconnecting;

  bool get isCameraOn;

  bool get hasScreenShare;

  bool get serverAnnouncesScreenShare;

  void setDeafened({required bool deafened});

  void setAudioHeld({required bool held});

  void setMicrophoneGate(VoiceMicrophoneGate gate);

  Future<void> setMicrophoneEnabled({
    required bool enabled,
    required AudioCaptureOptions options,
    required VoiceEngineCapture engine,
    required double inputGain,
    required int? maxBitrate,
  });

  Future<void> refreshMicrophone({
    required AudioCaptureOptions options,
    required VoiceEngineCapture engine,
    required double inputGain,
    bool reopen = false,
  });

  Future<void> applyInputGain(double inputGain);

  Future<void> selectOutput(String deviceId);

  Future<void> selectStreamOutput(String deviceId);

  Future<void> setCamera(CameraCaptureOptions? options);

  Future<void> applyCameraOptions(CameraCaptureOptions options);

  Future<void> restartCamera(CameraCaptureOptions options);

  Future<bool> setScreenShare(
    ScreenShareCaptureOptions? options, {
    ScreenShareTargetResolver? target,
    bool shareAudio = false,
    void Function(Object? error)? onBroadcastSettled,
  });

  Future<bool> requestScreenCapture();

  Future<void> applyScreenShareTarget({
    required ScreenShareCaptureOptions options,
    required ScreenShareTargetResolver target,
  });

  Future<VideoSnapshot?> snapshotScreenShare({required int maxLongEdge});

  Future<int?> roundTripMs();

  EngineCallQuality? get quality;

  EngineVideoEncoder? get cameraEncoder;

  EngineVideoEncoder? get screenEncoder;

  Future<void> close();
}
