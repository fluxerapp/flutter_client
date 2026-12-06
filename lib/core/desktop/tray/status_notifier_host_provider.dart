import 'dart:async';

import 'package:dbus/dbus.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'status_notifier_host_provider.g.dart';

const String _kWatcherName = 'org.kde.StatusNotifierWatcher';
final DBusObjectPath _kWatcherPath = DBusObjectPath('/StatusNotifierWatcher');

/// The session bus the StatusNotifier host is watched on.
@Riverpod(keepAlive: true)
DBusClient statusNotifierBus(Ref ref) {
  final DBusClient client = DBusClient.session();
  ref.onDispose(() => client.close().ignore());
  return client;
}

/// Whether a StatusNotifier host (a panel that draws tray icons) is
/// registered on the Linux session bus. Any D-Bus failure reads as false.
@Riverpod(keepAlive: true)
Stream<bool> statusNotifierHostRegistered(Ref ref) {
  final DBusClient client = ref.watch(statusNotifierBusProvider);
  final DBusRemoteObject watcher = DBusRemoteObject(
    client,
    name: _kWatcherName,
    path: _kWatcherPath,
  );
  final StreamController<bool> registered = StreamController<bool>();
  final List<StreamSubscription<Object?>> subscriptions =
      <StreamSubscription<Object?>>[];
  int latestQuery = 0;

  Future<bool> readRegistered() async {
    final DBusValue reply = await watcher.getProperty(
      _kWatcherName,
      'IsStatusNotifierHostRegistered',
      signature: DBusSignature('b'),
    );
    return reply.asBoolean();
  }

  Future<void> query() async {
    final int id = ++latestQuery;
    bool value;
    try {
      value = await readRegistered();
    } on Object {
      value = false;
    }
    if (!ref.mounted || id != latestQuery) {
      return;
    }
    talker.info('[DesktopTray] StatusNotifier host registered: $value');
    registered.add(value);
  }

  Future<void> watch() async {
    // A failed connect leaves the client waiting forever on later calls, so
    // signals are subscribed only once the bus answered. The probe is the
    // property read because Flatpak's D-Bus proxy denies Peer.Ping.
    try {
      await readRegistered();
    } on DBusMethodResponseException {
      // An error reply, such as for an absent watcher, still proves the bus
      // is up.
    } on Object catch (error) {
      if (ref.mounted) {
        talker.warning('[DesktopTray] Session bus unavailable', error);
        registered.add(false);
      }
      return;
    }
    if (!ref.mounted) {
      return;
    }
    void requery(Object? _) => unawaited(query());
    subscriptions.addAll(<StreamSubscription<Object?>>[
      DBusSignalStream(
        client,
        interface: _kWatcherName,
        name: 'StatusNotifierHostRegistered',
        path: _kWatcherPath,
      ).listen(requery),
      DBusSignalStream(
        client,
        interface: _kWatcherName,
        name: 'StatusNotifierHostUnregistered',
        path: _kWatcherPath,
      ).listen(requery),
      client.nameOwnerChanged
          .where(
            (DBusNameOwnerChangedEvent event) => event.name == _kWatcherName,
          )
          .listen(requery),
    ]);
    await query();
  }

  ref.onDispose(() {
    for (final StreamSubscription<Object?> subscription in subscriptions) {
      subscription.cancel().ignore();
    }
    registered.close().ignore();
  });
  unawaited(watch());
  return registered.stream;
}
