import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/features/input/services/linux_global_shortcuts.dart';

class _FakePortalDesktop extends DBusObject {
  _FakePortalDesktop() : super(DBusObjectPath('/org/freedesktop/portal/desktop'));

  final List<String> boundIds = <String>[];
  final Map<String, String> boundTriggers = <String, String>{};
  int configureCalls = 0;
  DBusObjectPath? lastSession;

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    if (interface == 'org.freedesktop.portal.GlobalShortcuts' &&
        name == 'version') {
      return DBusGetPropertyResponse(const DBusUint32(2));
    }
    return DBusMethodErrorResponse.unknownProperty();
  }

  DBusObjectPath _requestPath(String sender, String token) {
    final String seg = sender.replaceFirst(':', '').replaceAll('.', '_');
    return DBusObjectPath('/org/freedesktop/portal/desktop/request/$seg/$token');
  }

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall call) async {
    if (call.interface != 'org.freedesktop.portal.GlobalShortcuts') {
      return DBusMethodErrorResponse.unknownInterface();
    }
    final String sender = call.sender ?? ':1.0';
    switch (call.name) {
      case 'CreateSession':
        final Map<String, DBusValue> opts = call.values[0].asStringVariantDict();
        final String handleToken = opts['handle_token']!.asString();
        final String sessToken = opts['session_handle_token']!.asString();
        final DBusObjectPath reqPath = _requestPath(sender, handleToken);
        final DBusObjectPath sessPath = DBusObjectPath(
          '/org/freedesktop/portal/desktop/session/test/$sessToken',
        );
        lastSession = sessPath;
        Future<void>.delayed(const Duration(milliseconds: 5), () async {
          await client?.emitSignal(
            path: reqPath,
            interface: 'org.freedesktop.portal.Request',
            name: 'Response',
            values: <DBusValue>[
              const DBusUint32(0),
              DBusDict.stringVariant(<String, DBusValue>{
                'session_handle': DBusString(sessPath.value),
              }),
            ],
          );
        });
        return DBusMethodSuccessResponse(<DBusValue>[reqPath]);
      case 'ListShortcuts':
        final Map<String, DBusValue> opts = call.values[1].asStringVariantDict();
        final DBusObjectPath reqPath = _requestPath(
          sender,
          opts['handle_token']!.asString(),
        );
        Future<void>.delayed(const Duration(milliseconds: 5), () async {
          await client?.emitSignal(
            path: reqPath,
            interface: 'org.freedesktop.portal.Request',
            name: 'Response',
            values: <DBusValue>[
              const DBusUint32(0),
              DBusDict.stringVariant(<String, DBusValue>{
                'shortcuts': DBusArray(DBusSignature('(sa{sv})'), const []),
              }),
            ],
          );
        });
        return DBusMethodSuccessResponse(<DBusValue>[reqPath]);
      case 'BindShortcuts':
        final List<DBusValue> items = call.values[1].asArray().toList();
        for (final DBusValue item in items) {
          final List<DBusValue> fields = item.asStruct();
          final String id = fields[0].asString();
          final Map<String, DBusValue> props = fields[1].asStringVariantDict();
          boundIds.add(id);
          if (props['preferred_trigger'] case final DBusValue trigger) {
            boundTriggers[id] = trigger.asString();
          }
        }
        final Map<String, DBusValue> opts = call.values[3].asStringVariantDict();
        final DBusObjectPath reqPath = _requestPath(
          sender,
          opts['handle_token']!.asString(),
        );
        Future<void>.delayed(const Duration(milliseconds: 5), () async {
          await client?.emitSignal(
            path: reqPath,
            interface: 'org.freedesktop.portal.Request',
            name: 'Response',
            values: <DBusValue>[
              const DBusUint32(0),
              DBusDict.stringVariant(const <String, DBusValue>{}),
            ],
          );
        });
        return DBusMethodSuccessResponse(<DBusValue>[reqPath]);
      case 'ConfigureShortcuts':
        configureCalls++;
        return DBusMethodSuccessResponse();
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}

void main() {
  test('formatXdgPreferredTrigger maps DOM codes and modifiers to XKB syntax', () {
    expect(
      formatXdgPreferredTrigger(
        const GlobalShortcutBinding(
          sourceId: 'mute',
          action: KeybindAction.voiceToggleMute,
          trigger: KeyShortcutTrigger('KeyM'),
          modifiers: <KeybindModifier>{
            KeybindModifier.ctrl,
            KeybindModifier.shift,
          },
        ),
      ),
      'CTRL+SHIFT+m',
    );
    expect(
      formatXdgPreferredTrigger(
        const GlobalShortcutBinding(
          sourceId: 'ptt',
          action: KeybindAction.voicePushToTalk,
          trigger: KeyShortcutTrigger('Backquote'),
        ),
      ),
      'grave',
    );
    expect(
      formatXdgPreferredTrigger(
        const GlobalShortcutBinding(
          sourceId: 'f13',
          action: KeybindAction.voicePushToTalk,
          trigger: KeyShortcutTrigger('F13'),
        ),
      ),
      'F13',
    );
    expect(
      formatXdgPreferredTrigger(
        const GlobalShortcutBinding(
          sourceId: 'mouse',
          action: KeybindAction.voicePushToTalk,
          trigger: MouseShortcutTrigger(4),
        ),
      ),
      isNull,
    );
  });

  test(
    'LinuxGlobalShortcutsClient binds shortcuts and emits press/release on Activated/Deactivated',
    () async {
      final Directory dir = await Directory.systemTemp.createTemp('gs_test_');
      final DBusServer server = DBusServer();
      final DBusAddress address = await server.listenAddress(
        DBusAddress.unix(dir: dir),
      );
      final DBusClient portalHost = DBusClient(address);
      final _FakePortalDesktop portal = _FakePortalDesktop();
      await portalHost.requestName('org.freedesktop.portal.Desktop');
      await portalHost.registerObject(portal);

      final LinuxGlobalShortcutsClient client = LinuxGlobalShortcutsClient(
        createClient: () => DBusClient(address),
      );
      final List<String> log = <String>[];

      try {
        final bool started = await client.sync(
          bindings: const <GlobalShortcutBinding>[
            GlobalShortcutBinding(
              sourceId: 'ptt',
              action: KeybindAction.voicePushToTalk,
              trigger: KeyShortcutTrigger('KeyV'),
            ),
            GlobalShortcutBinding(
              sourceId: 'mute',
              action: KeybindAction.voiceToggleMute,
              trigger: KeyShortcutTrigger('KeyM'),
              modifiers: <KeybindModifier>{
                KeybindModifier.ctrl,
                KeybindModifier.shift,
              },
            ),
          ],
          onTransition: (GlobalShortcutTransition t) => log.add(t.toString()),
          shouldIgnorePress: () => false,
        );
        expect(started, isTrue);
        expect(client.supportsConfigure, isTrue);
        expect(portal.boundIds, <String>['ptt', 'mute']);
        expect(portal.boundTriggers['ptt'], 'v');
        expect(portal.boundTriggers['mute'], 'CTRL+SHIFT+m');

        await portalHost.emitSignal(
          path: DBusObjectPath('/org/freedesktop/portal/desktop'),
          interface: 'org.freedesktop.portal.GlobalShortcuts',
          name: 'Activated',
          values: <DBusValue>[
            portal.lastSession!,
            const DBusString('ptt'),
            const DBusUint64(1),
            DBusDict.stringVariant(const <String, DBusValue>{}),
          ],
        );
        await portalHost.emitSignal(
          path: DBusObjectPath('/org/freedesktop/portal/desktop'),
          interface: 'org.freedesktop.portal.GlobalShortcuts',
          name: 'Deactivated',
          values: <DBusValue>[
            portal.lastSession!,
            const DBusString('ptt'),
            const DBusUint64(2),
            DBusDict.stringVariant(const <String, DBusValue>{}),
          ],
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(log, <String>['ptt:press', 'ptt:release']);

        expect(await client.configureShortcuts(), isTrue);
        expect(portal.configureCalls, 1);
      } finally {
        await client.stop();
        await portalHost.close();
        await server.close();
        if (dir.existsSync()) {
          await dir.delete(recursive: true);
        }
      }
    },
  );
}
