import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_cursor.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

Future<void> applyScreenShareCursor(
  ScreenShareCursor cursor,
  ScreenShareSourceKind? source,
) async {
  if (!isFluxerDesktopOs) {
    return;
  }
  final bool visible = cursor.isShownFor(source);
  Helper.setScreenCaptureCursor(visible);
  if (defaultTargetPlatform == TargetPlatform.macOS) {
    await setMacScreenCursorVisible(visible: visible);
  }
}
