import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/desktop/idle/away_provider.dart';
import 'package:fluxer_app/core/gateway/presence_coordinator.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/features/channels/data/ack_batcher.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../helpers/user_settings.dart';

class _PresenceTrackingConnection extends GatewayConnection {
  _PresenceTrackingConnection([this._log]) : super(token: 'test', dio: Dio());

  final List<String>? _log;
  final List<GatewayPresence> presenceUpdates = <GatewayPresence>[];

  @override
  void updatePresence(GatewayPresence presence) {
    presenceUpdates.add(presence);
    _log?.add('presence afk=${presence.afk}');
    super.updatePresence(presence);
  }
}

class _HeldAckAdapter implements HttpClientAdapter {
  _HeldAckAdapter(this._log);

  final List<String> _log;
  final Completer<void> release = Completer<void>();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    _log.add('ack sent');
    await release.future;
    _log.add('ack done');
    return ResponseBody.fromString(
      '{"read_states":[],"read_state_proto":""}',
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

AckBatcher _ackBatcher(HttpClientAdapter adapter) {
  final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
    ..httpClientAdapter = adapter;
  return AckBatcher(client: FluxerClient(dio));
}

List<Override> _overrides(
  _PresenceTrackingConnection connection, {
  AckBatcher? ackBatcher,
  UserSettingsResponse? settings,
}) {
  return <Override>[
    gatewayConnectionProvider.overrideWithValue(connection),
    gatewayHasAuthTokenProvider.overrideWithValue(true),
    userSettingsStatusProvider.overrideWithValue(
      settings ?? testUserSettings(),
    ),
    appUiForegroundProvider.overrideWith(AppUiForeground.new),
    ackBatcherProvider.overrideWithValue(
      ackBatcher ?? _ackBatcher(_HeldAckAdapter(<String>[])),
    ),
  ];
}

final Provider<void> _testGatewayPresenceCoordinatorBinding = Provider<void>((
  Ref ref,
) {
  bindGatewayPresenceCoordinator(ref, mobileOs: true);
});

final Provider<void> _testDesktopPresenceBinding = Provider<void>((Ref ref) {
  bindGatewayPresenceCoordinator(ref, mobileOs: false);
});

class _FakeAway extends DesktopAway {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

ProviderContainer _desktopContainer(
  _PresenceTrackingConnection connection, {
  String status = 'online',
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      ..._overrides(connection, settings: testUserSettings(status: status)),
      desktopAwayProvider.overrideWith(_FakeAway.new),
    ],
  );
  addTearDown(container.dispose);
  container.read(_testDesktopPresenceBinding);
  return container;
}

void _toggleAway(ProviderContainer container) {
  (container.read(desktopAwayProvider.notifier) as _FakeAway).toggle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an account that is not shown on a phone hides and stays afk', () {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = ProviderContainer(
      overrides: _overrides(connection),
    );
    addTearDown(container.dispose);
    container.read(_testGatewayPresenceCoordinatorBinding);
    container.read(appUiForegroundProvider.notifier).setResumed(true);
    final SessionVisibilityNotifier visibility = container.read(
      sessionVisibilityProvider.notifier,
    );

    visibility.show(SessionVisibility.warm);
    expect(connection.presenceUpdates.last.status, 'invisible');
    expect(connection.presenceUpdates.last.afk, isTrue);

    visibility.show(SessionVisibility.active);
    expect(connection.presenceUpdates.last.status, 'online');
    expect(connection.presenceUpdates.last.afk, isFalse);
  });

  test('a desktop account that is not shown keeps its status', () {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = _desktopContainer(connection);
    container
        .read(sessionVisibilityProvider.notifier)
        .show(SessionVisibility.warm);
    _toggleAway(container);

    expect(
      connection.presenceUpdates.map((GatewayPresence p) => p.status),
      isNot(contains('invisible')),
    );
  });

  test('marks AFK when backgrounded and clears on foreground', () async {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = ProviderContainer(
      overrides: _overrides(connection),
    );
    addTearDown(container.dispose);

    container.read(_testGatewayPresenceCoordinatorBinding);
    container.read(appUiForegroundProvider.notifier).setResumed(true);

    expect(connection.presenceUpdates.last.afk, isFalse);

    container.read(appUiForegroundProvider.notifier).setResumed(false);
    await pumpEventQueue();
    expect(connection.presenceUpdates.last.afk, isTrue);

    container.read(appUiForegroundProvider.notifier).setResumed(true);
    expect(connection.presenceUpdates.last.afk, isFalse);
  });

  test('re-sends lifecycle presence after gateway session recovery', () async {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = ProviderContainer(
      overrides: _overrides(connection),
    );
    addTearDown(container.dispose);

    container.read(_testGatewayPresenceCoordinatorBinding);
    container.read(appUiForegroundProvider.notifier).setResumed(true);
    container.read(appUiForegroundProvider.notifier).setResumed(false);
    await pumpEventQueue();
    container.read(appUiForegroundProvider.notifier).setResumed(true);

    final int countBeforeRecovery = connection.presenceUpdates.length;
    expect(connection.presenceUpdates.last.afk, isFalse);

    container.read(gatewaySessionRecoveryProvider.notifier).bump();

    expect(connection.presenceUpdates.length, countBeforeRecovery + 1);
    expect(connection.presenceUpdates.last.afk, isFalse);
  });

  test('delivers pending read acks before marking AFK on background', () async {
    final List<String> log = <String>[];
    final _HeldAckAdapter adapter = _HeldAckAdapter(log);
    final _PresenceTrackingConnection connection = _PresenceTrackingConnection(
      log,
    );
    final ProviderContainer container = ProviderContainer(
      overrides: _overrides(connection, ackBatcher: _ackBatcher(adapter)),
    );
    addTearDown(container.dispose);

    container.read(_testGatewayPresenceCoordinatorBinding);
    container.read(appUiForegroundProvider.notifier).setResumed(true);
    container
        .read(ackBatcherProvider)
        .queue(
          channelId: '100',
          messageId: '200',
          immediate: false,
          hadMentions: false,
        );
    log.clear();

    container.read(appUiForegroundProvider.notifier).setResumed(false);
    await pumpEventQueue();
    expect(log, <String>['ack sent']);

    adapter.release.complete();
    await pumpEventQueue();
    expect(log, <String>['ack sent', 'ack done', 'presence afk=true']);
  });

  test('marks AFK when a background ack flush never answers', () {
    fakeAsync((FakeAsync async) {
      final List<String> log = <String>[];
      final _PresenceTrackingConnection connection =
          _PresenceTrackingConnection(log);
      final ProviderContainer container = ProviderContainer(
        overrides: _overrides(
          connection,
          ackBatcher: _ackBatcher(_HeldAckAdapter(log)),
        ),
      );
      addTearDown(container.dispose);

      container.read(_testGatewayPresenceCoordinatorBinding);
      container.read(appUiForegroundProvider.notifier).setResumed(true);
      container
          .read(ackBatcherProvider)
          .queue(
            channelId: '100',
            messageId: '200',
            immediate: false,
            hadMentions: false,
          );
      log.clear();

      container.read(appUiForegroundProvider.notifier).setResumed(false);
      async.elapse(const Duration(seconds: 4));
      expect(log, <String>['ack sent']);

      async.elapse(const Duration(seconds: 2));
      expect(log, <String>['ack sent', 'presence afk=true']);
    });
  });

  test('desktop sends nothing until the user goes away', () async {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = _desktopContainer(connection);
    await pumpEventQueue();
    expect(connection.presenceUpdates, isEmpty);

    container.read(gatewaySessionRecoveryProvider.notifier).bump();
    await pumpEventQueue();
    expect(connection.presenceUpdates, isEmpty);
  });

  test('desktop reports away and back with the chosen status', () async {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = _desktopContainer(
      connection,
      status: 'invisible',
    );

    _toggleAway(container);
    await pumpEventQueue();
    expect(connection.presenceUpdates.single.afk, isTrue);
    expect(connection.presenceUpdates.single.mobile, isFalse);
    expect(connection.presenceUpdates.single.status, 'invisible');

    _toggleAway(container);
    await pumpEventQueue();
    expect(connection.presenceUpdates, hasLength(2));
    expect(connection.presenceUpdates.last.afk, isFalse);
  });

  test('desktop re-sends away after gateway session recovery', () async {
    final _PresenceTrackingConnection connection =
        _PresenceTrackingConnection();
    final ProviderContainer container = _desktopContainer(connection);
    _toggleAway(container);
    await pumpEventQueue();

    container.read(gatewaySessionRecoveryProvider.notifier).bump();
    await pumpEventQueue();
    expect(connection.presenceUpdates, hasLength(2));
    expect(connection.presenceUpdates.last.afk, isTrue);
  });
}
