// ignore_for_file: document_ignores, one_member_abstracts

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/screen_picker_api.g.dart',
    dartPackageName: 'fluxer_voice_native',
    swiftOut:
        'darwin/fluxer_voice_native/Sources/fluxer_voice_native/ScreenPickerApi.g.swift',
    swiftOptions: SwiftOptions(errorClassName: 'ScreenPickerError'),
  ),
)
@HostApi()
abstract class ScreenPickerHostApi {
  bool isSupported();
}
