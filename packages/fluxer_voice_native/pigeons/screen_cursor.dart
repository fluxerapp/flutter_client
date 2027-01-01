// ignore_for_file: document_ignores, one_member_abstracts

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/screen_cursor_api.g.dart',
    dartPackageName: 'fluxer_voice_native',
    swiftOut:
        'darwin/fluxer_voice_native/Sources/fluxer_voice_native/ScreenCursorApi.g.swift',
    swiftOptions: SwiftOptions(errorClassName: 'ScreenCursorError'),
  ),
)
@HostApi()
abstract class ScreenCursorHostApi {
  void setVisible(bool visible);
}
