import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';

enum ScreenShareCursor {
  automatic,
  always,
  never;

  bool isShownFor(ScreenShareSourceKind? source) => switch (this) {
    automatic => source != ScreenShareSourceKind.window,
    always => true,
    never => false,
  };
}
