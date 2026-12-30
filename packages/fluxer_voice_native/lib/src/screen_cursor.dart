import 'package:fluxer_voice_native/src/screen_cursor_api.g.dart';

Future<void> setMacScreenCursorVisible({required bool visible}) =>
    ScreenCursorHostApi().setVisible(visible);
