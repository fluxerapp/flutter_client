import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';

MicrophoneProcessing engineMicrophoneProcessing(
  AudioCaptureOptions options,
  VoiceEngineCapture engine,
) => MicrophoneProcessing(
  echoCancellation: options.echoCancellation,
  noiseSuppression: engine.noiseSuppression,
  autoGain: options.autoGainControl,
  stereo: engine.stereo,
  systemEffects: engine.systemEffects,
);
