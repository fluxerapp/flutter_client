import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/engine/microphone_processing.dart';
import 'package:fluxer_app/features/voice/services/mic_test/mic_test.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/engine_device_names.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class EngineVoiceMicTest implements VoiceMicTest {
  EngineVoiceMicTest(
    EngineClient client, {
    required this._applicator,
    required ValueChanged<EngineAudioFault> onFault,
  }) : _test = EngineMicTest(client, onFault: onFault);

  final EngineMicTest _test;
  final VoiceSettingsApplicator _applicator;

  @override
  ValueListenable<double> get level => _test.level;

  @override
  Future<void> start(VoiceSettingsState settings) {
    _test.start(speaker: settings.outputRoute == VoiceOutputRoute.speaker);
    return update(settings);
  }

  @override
  Future<void> update(VoiceSettingsState settings) async {
    final String? input = await engineInputDeviceName(settings.inputDeviceId);
    final String? output = await engineOutputDeviceName(
      settings.outputDeviceId,
    );
    _test.apply(
      microphone: MicrophoneState(
        open: true,
        muted: false,
        processing: engineMicrophoneProcessing(
          _applicator.buildAudioCaptureOptions(settings),
          engineCapture(settings),
        ),
        gain: inputVoiceVolumePercentToGain(settings.inputVolume),
      ),
      monitorGain: boostedVoiceVolumePercentToTrackVolume(
        settings.outputVolume,
      ),
      inputDevice: input,
      inputChannels: settings.activeInputChannels,
      outputDevice: output,
    );
  }

  @override
  Future<void> stop() => _test.stop();
}
