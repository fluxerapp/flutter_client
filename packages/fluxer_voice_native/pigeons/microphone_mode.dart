// ignore_for_file: document_ignores, one_member_abstracts

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/microphone_mode_api.g.dart',
    dartPackageName: 'fluxer_voice_native',
    swiftOut:
        'darwin/fluxer_voice_native/Sources/fluxer_voice_native/MicrophoneModeApi.g.swift',
    swiftOptions: SwiftOptions(errorClassName: 'MicrophoneModeError'),
  ),
)
enum MicrophoneMode { standard, wideSpectrum, voiceIsolation }

@HostApi()
abstract class MicrophoneModeHostApi {
  MicrophoneMode watch();

  void unwatch();

  void showPicker();
}

@FlutterApi()
abstract class MicrophoneModeFlutterApi {
  void onChanged(MicrophoneMode mode);
}
