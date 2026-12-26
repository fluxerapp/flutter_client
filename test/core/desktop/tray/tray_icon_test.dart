import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/tray_icon.dart';

void main() {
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
      expect(parseLinuxPortalColorScheme(const DBusString('dark')), isNull);
    });
  });
}
