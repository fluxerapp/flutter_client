import 'dart:async';

import 'package:dbus/dbus.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'status_notifier_host_provider.g.dart';

const String _kWatcherName = 'org.kde.StatusNotifierWatcher';
final DBusObjectPath _kWatcherPath = DBusObjectPath('/StatusNotifierWatcher');

/// Whether a StatusNotifier host (a panel that draws tray icons) is
/// registered on the Linux session bus. Any D-Bus failure reads as false.
@Riverpod(keepAlive: true)
Stream<bool> statusNotifierHostRegistered(Ref ref) {
  final DBusClient client = DBusClient.session();
  final DBusRemoteObject watcher = DBusRemoteObject(
    client,
    name: _kWatcherName,
    path: _kWatcherPath,
  );
  final StreamController<bool> registered = StreamController<bool>();
  final List<StreamSubscription<Object?>> subscriptions =
      <StreamSubscription<Object?>>[];
  int latestQuery = 0;

  Future<void> query() async {
    final int id = ++latestQuery;
    bool value;
    try {
      final DBusValue reply = await watcher.getProperty(
        _kWatcherName,
        'IsStatusNotifierHostRegistered',
        signature: DBusSignature('b'),
      );
      value = reply.asBoolean();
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
    // signals are subscribed only once the bus answered.
    try {
      await client.ping();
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
    client.close().ignore();
    registered.close().ignore();
  });
  unawaited(watch());
  return registered.stream;
}
