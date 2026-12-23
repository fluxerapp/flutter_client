import 'dart:io';
import 'dart:typed_data';

import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/linux_status_notifier_icon.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:image/image.dart' as img;

class _MockWatcher extends DBusObject {
  _MockWatcher() : super(DBusObjectPath('/StatusNotifierWatcher'));

  final List<String> registeredItems = <String>[];

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    if (methodCall.interface == 'org.kde.StatusNotifierWatcher' &&
        methodCall.name == 'RegisterStatusNotifierItem') {
      registeredItems.add(methodCall.values.first.asString());
      return DBusMethodSuccessResponse();
    }
    return DBusMethodErrorResponse.unknownMethod();
  }
}

void main() {
  test('decodeSniPixmap converts PNG to big-endian ARGB32 and caps size', () {
    final img.Image source = img.Image(width: 128, height: 128, numChannels: 4);
    for (final img.Pixel pixel in source) {
      pixel
        ..r = 0x11
        ..g = 0x22
        ..b = 0x33
        ..a = 0xCC;
    }
    final Uint8List png = img.encodePng(source);
    final ({int width, int height, Uint8List argb})? pixmap = decodeSniPixmap(
      png,
    );
    expect(pixmap, isNotNull);
    expect(pixmap!.width, 64);
    expect(pixmap.height, 64);
    expect(pixmap.argb.length, 64 * 64 * 4);
    expect(pixmap.argb.sublist(0, 4), <int>[0xCC, 0x11, 0x22, 0x33]);
  });

  test(
    'LinuxStatusNotifierIcon registers over D-Bus, exposes icon/menu, and dispatches clicks',
    () async {
      final Directory socketDir = await Directory.systemTemp.createTemp(
        'sni_test_',
      );
      final DBusServer server = DBusServer();
      final DBusAddress address = await server.listenAddress(
        DBusAddress.unix(dir: socketDir),
      );
      final DBusClient hostClient = DBusClient(address);
      final _MockWatcher watcher = _MockWatcher();
      await hostClient.requestName('org.kde.StatusNotifierWatcher');
      await hostClient.registerObject(watcher);

      int activatedCount = 0;
      int muteClicks = 0;
      int statusClicks = 0;

      final img.Image iconImg = img.Image(width: 4, height: 4, numChannels: 4)
        ..clear(img.ColorRgba8(0xAA, 0xBB, 0xCC, 0xFF));
      final Uint8List pngBytes = img.encodePng(iconImg);

      final LinuxStatusNotifierIcon tray =
          LinuxStatusNotifierIcon.createForTest(
            onActivated: () => activatedCount++,
            id: 'com.fluxer.oxygen.custom',
            createClient: () => DBusClient(address),
            readIconBytes: (_) async => pngBytes,
          );

      try {
        tray
          ..setTooltip('Fluxer Oxygen Local')
          ..setIcon('fake.png', template: false)
          ..setMenu(<StatusMenuEntry>[
            StatusMenuAction(
              label: 'Mute_Mic',
              checked: true,
              onSelected: () => muteClicks++,
            ),
            const StatusMenuSeparator(),
            StatusMenuSubmenu(
              label: 'Status',
              entries: <StatusMenuEntry>[
                StatusMenuAction(
                  label: 'Online',
                  checked: false,
                  onSelected: () => statusClicks++,
                ),
              ],
            ),
          ]);

        // Wait for async registration and menu updates.
        for (int i = 0; i < 40 && watcher.registeredItems.isEmpty; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 25));
        }
        expect(watcher.registeredItems, <String>['/StatusNotifierItem']);

        // Find the client's unique name on the test bus.
        final List<String> names = await hostClient.listNames();
        final String trayOwner = names.firstWhere(
          (String name) =>
              name.startsWith(':') && name != hostClient.uniqueName,
        );

        final DBusRemoteObject sni = DBusRemoteObject(
          hostClient,
          name: trayOwner,
          path: DBusObjectPath('/StatusNotifierItem'),
        );

        // Give queued setIcon/setTooltip/setMenu operations a moment to flush.
        await Future<void>.delayed(const Duration(milliseconds: 100));

        final Map<String, DBusValue> props = await sni.getAllProperties(
          'org.kde.StatusNotifierItem',
        );
        expect(props['Id']?.asString(), 'com.fluxer.oxygen.custom');
        expect(props['Title']?.asString(), 'Fluxer Oxygen Local');
        expect(props['Menu']?.asObjectPath().value, '/StatusNotifierItem/Menu');
        expect(props['IconPixmap']?.asArray().length, 1);

        await sni.callMethod(
          'org.kde.StatusNotifierItem',
          'Activate',
          const <DBusValue>[DBusInt32(0), DBusInt32(0)],
        );
        expect(activatedCount, 1);

        final DBusRemoteObject menu = DBusRemoteObject(
          hostClient,
          name: trayOwner,
          path: DBusObjectPath('/StatusNotifierItem/Menu'),
        );
        final DBusMethodSuccessResponse layoutReply = await menu.callMethod(
          'com.canonical.dbusmenu',
          'GetLayout',
          <DBusValue>[
            const DBusInt32(0),
            const DBusInt32(-1),
            DBusArray.string(const <String>[]),
          ],
        );
        final List<DBusValue> rootStruct = layoutReply.values[1].asStruct();
        final List<DBusValue> topChildren = rootStruct[2].asArray().toList();
        expect(topChildren.length, 3);

        final List<DBusValue> muteNode = topChildren[0].asVariant().asStruct();
        final int muteId = muteNode[0].asInt32();
        final Map<String, DBusValue> muteProps = muteNode[1]
            .asStringVariantDict();
        expect(muteProps['label']?.asString(), 'Mute__Mic');
        expect(muteProps['toggle-type']?.asString(), 'checkmark');
        expect(muteProps['toggle-state']?.asInt32(), 1);

        await menu.callMethod('com.canonical.dbusmenu', 'Event', <DBusValue>[
          DBusInt32(muteId),
          const DBusString('clicked'),
          const DBusVariant(DBusString('')),
          const DBusUint32(0),
        ]);
        expect(muteClicks, 1);

        final List<DBusValue> submenuNode = topChildren[2]
            .asVariant()
            .asStruct();
        final List<DBusValue> subChildren = submenuNode[2].asArray().toList();
        final int onlineId = subChildren[0].asVariant().asStruct()[0].asInt32();
        await menu.callMethod('com.canonical.dbusmenu', 'Event', <DBusValue>[
          DBusInt32(onlineId),
          const DBusString('clicked'),
          const DBusVariant(DBusString('')),
          const DBusUint32(0),
        ]);
        expect(statusClicks, 1);
      } finally {
        tray.dispose();
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await hostClient.close();
        await server.close();
        if (socketDir.existsSync()) {
          await socketDir.delete(recursive: true);
        }
      }
    },
  );
}
