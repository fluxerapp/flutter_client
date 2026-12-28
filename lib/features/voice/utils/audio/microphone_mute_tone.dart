import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/talker.dart';

Future<void> silenceSystemMuteTone() async {
  try {
    await Helper.setMicrophoneMuteMode(MicrophoneMuteMode.inputMixer);
  } on Object catch (error) {
    talker.warning('[Voice] Silent microphone mute failed: $error');
  }
}
