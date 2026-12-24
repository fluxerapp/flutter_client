import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/tray_icon.dart';
import 'package:image/image.dart' as img;

void main() {
  group('resolveDesktopTrayBadge', () {
    test('prioritizes voice call state over unread mentions', () {
      expect(
        resolveDesktopTrayBadge(
          inVoice: true,
          selfMute: true,
          selfDeaf: true,
          unreadCount: 5,
        ),
        DesktopTrayBadge.deafened,
      );
      expect(
        resolveDesktopTrayBadge(
          inVoice: true,
          selfMute: true,
          selfDeaf: false,
          unreadCount: 5,
        ),
        DesktopTrayBadge.muted,
      );
      expect(
        resolveDesktopTrayBadge(
          inVoice: true,
          selfMute: false,
          selfDeaf: false,
          unreadCount: 5,
        ),
        DesktopTrayBadge.inCall,
      );
    });

    test('shows unread badge only when out of voice with mentions', () {
      expect(
        resolveDesktopTrayBadge(
          inVoice: false,
          selfMute: false,
          selfDeaf: false,
          unreadCount: 3,
        ),
        DesktopTrayBadge.unread,
      );
      expect(
        resolveDesktopTrayBadge(
          inVoice: false,
          selfMute: true,
          selfDeaf: false,
          unreadCount: 0,
        ),
        DesktopTrayBadge.none,
      );
    });
  });

  group('parseLinuxPortalColorScheme', () {
    test('parses dark, light, and no-preference portal variants', () {
      expect(
        parseLinuxPortalColorScheme(const DBusVariant(DBusUint32(1))),
        isTrue,
      );
      expect(
        parseLinuxPortalColorScheme(
          const DBusVariant(DBusVariant(DBusUint32(2))),
        ),
        isFalse,
      );
      expect(
        parseLinuxPortalColorScheme(const DBusVariant(DBusUint32(0))),
        isNull,
      );
      expect(
        parseLinuxPortalColorScheme(const DBusString('dark')),
        isNull,
      );
    });
  });

  group('paintDesktopTrayBadge', () {
    test('paints bottom-right dot for active badge kinds', () {
      final img.Image canvas = img.Image(width: 64, height: 64, numChannels: 4);
      paintDesktopTrayBadge(canvas, DesktopTrayBadge.inCall);
      final img.Pixel center = canvas.getPixel(49, 49);
      expect(center.r.toInt(), 0x22);
      expect(center.g.toInt(), 0xC5);
      expect(center.b.toInt(), 0x5E);
      expect(center.a.toInt(), 255);
      // Top-left corner stays transparent.
      expect(canvas.getPixel(2, 2).a.toInt(), 0);
    });

    test('leaves image untouched when badge is none', () {
      final img.Image canvas = img.Image(width: 64, height: 64, numChannels: 4);
      paintDesktopTrayBadge(canvas, DesktopTrayBadge.none);
      expect(canvas.getPixel(49, 49).a.toInt(), 0);
    });
  });
}
