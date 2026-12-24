import 'dart:async';
import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/status_notifier_host_provider.dart';

/// Mimics Flatpak's xdg-dbus-proxy, which denies Peer.Ping.
class _PingDenyingClient extends DBusClient {
  _PingDenyingClient(super.address);

  @override
  Future<DBusMethodSuccessResponse> callMethod({
    required DBusObjectPath path,
    required String name,
    String? destination,
    String? interface,
    Iterable<DBusValue> values = const <DBusValue>[],
    DBusSignature? replySignature,
    bool noReplyExpected = false,
    bool noAutoStart = false,
    bool allowInteractiveAuthorization = false,
  }) {
    if (interface == 'org.freedesktop.DBus.Peer') {
      throw DBusAccessDeniedException(
        DBusMethodErrorResponse.accessDenied('Ping denied by the proxy'),
      );
    }
    return super.callMethod(
      destination: destination,
      path: path,
      interface: interface,
      name: name,
      values: values,
      replySignature: replySignature,
      noReplyExpected: noReplyExpected,
      noAutoStart: noAutoStart,
      allowInteractiveAuthorization: allowInteractiveAuthorization,
    );
  }
}

class _Watcher extends DBusObject {
  _Watcher() : super(DBusObjectPath('/StatusNotifierWatcher'));

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    if (interface == 'org.kde.StatusNotifierWatcher' &&
        name == 'IsStatusNotifierHostRegistered') {
      return DBusGetPropertyResponse(const DBusBoolean(true));
    }
    return DBusMethodErrorResponse.unknownProperty();
  }
}

ProviderContainer _containerOn(DBusClient bus) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[statusNotifierBusProvider.overrideWithValue(bus)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('statusNotifierHostRegistered', () {
    late Directory dir;
    late DBusServer server;
    late DBusClient watcherClient;
    late DBusClient appClient;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('sni_');
      server = DBusServer();
      final DBusAddress address = await server.listenAddress(
        DBusAddress.unix(path: '${dir.path}/bus'),
      );
      watcherClient = DBusClient(address);
      appClient = _PingDenyingClient(address);
    });

    tearDown(() async {
      await appClient.close();
      await watcherClient.close();
      await server.close();
      await dir.delete(recursive: true);
    });

    Future<void> startWatcher() async {
      await watcherClient.registerObject(_Watcher());
      await watcherClient.requestName('org.kde.StatusNotifierWatcher');
    }

    test('reports a registered host when the bus denies Ping but answers the '
        'watcher property', () async {
      await startWatcher();
      final ProviderContainer container = _containerOn(appClient);

      final bool registered = await container
          .listen(statusNotifierHostRegisteredProvider.future, (_, _) {})
          .read();

      expect(
        registered,
        isTrue,
        reason:
            'Flatpak allows talking to the watcher, so its property decides',
      );
    }, skip: !Platform.isLinux);

    test(
      'reports a host once a watcher appears after starting without one',
      () async {
        final ProviderContainer container = _containerOn(appClient);
        final List<bool> values = <bool>[];
        final Completer<void> appeared = Completer<void>();
        container.listen(statusNotifierHostRegisteredProvider, (
          _,
          AsyncValue<bool> next,
        ) {
          if (next case AsyncData<bool>(:final bool value)) {
            values.add(value);
            if (values.length == 1) {
              unawaited(startWatcher());
            } else if (!appeared.isCompleted) {
              appeared.complete();
            }
          }
        });

        await appeared.future;

        expect(
          values,
          <bool>[false, true],
          reason:
              'the error reply for an absent watcher still proves the bus is '
              'up, so its NameOwnerChanged signal is watched',
        );
      },
      skip: !Platform.isLinux,
    );

    test('reports no host without a session bus', () async {
      final DBusClient missingBus = DBusClient(
        DBusAddress.unix(path: '${dir.path}/missing'),
      );
      addTearDown(missingBus.close);
      final ProviderContainer container = _containerOn(missingBus);

      final bool registered = await container
          .listen(statusNotifierHostRegisteredProvider.future, (_, _) {})
          .read();

      expect(registered, isFalse, reason: 'the connect fails');
    });
  });
}
