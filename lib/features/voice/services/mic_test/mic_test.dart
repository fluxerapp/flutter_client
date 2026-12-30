import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';

abstract interface class VoiceMicTest {
  ValueListenable<double> get level;

  Future<void> start(VoiceSettingsState settings);

  Future<void> update(VoiceSettingsState settings);

  Future<void> stop();
}
