import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_capability.dart';
import 'package:test/test.dart';

void main() {
  group('portalPicksScreenShareSource', () {
    test('a Wayland session captures through the portal', () {
      expect(
        portalPicksScreenShareSource(<String, String>{
          'XDG_SESSION_TYPE': 'wayland',
          'WAYLAND_DISPLAY': 'wayland-0',
        }),
        isTrue,
        reason: 'libwebrtc has no window capturer here and listing crashes',
      );
    });

    test('an X11 session keeps the in-app picker', () {
      expect(
        portalPicksScreenShareSource(<String, String>{
          'XDG_SESSION_TYPE': 'x11',
          'DISPLAY': ':0',
        }),
        isFalse,
        reason: 'X11 has a working window capturer, so the picker must stay',
      );
    });

    test('a Wayland session type without a Wayland display uses X11', () {
      expect(
        portalPicksScreenShareSource(<String, String>{
          'XDG_SESSION_TYPE': 'wayland',
          'DISPLAY': ':0',
        }),
        isFalse,
        reason: 'libwebrtc also requires WAYLAND_DISPLAY before using PipeWire',
      );
    });
  });
}
