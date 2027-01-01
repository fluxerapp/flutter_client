import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/providers/instance/maintenance_active_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

class _TestGatewayConnection extends GatewayConnection {
  _TestGatewayConnection() : super(token: 'test', dio: Dio());

  final StreamController<GatewayState> _states =
      StreamController<GatewayState>.broadcast(sync: true);
  GatewayState _current = GatewayState.disconnected;

  @override
  GatewayState get state => _current;

  @override
  Stream<GatewayState> get stateChanges => _states.stream;

  void emit(GatewayState value) {
    _current = value;
    _states.add(value);
  }

  @override
  Future<void> dispose() async {
    await _states.close();
    await super.dispose();
  }
}

class _ForceReconnectGatewayConnection extends _TestGatewayConnection {
  int reconnectNowCalls = 0;

  @override
  Future<void> reconnectNow() async {
    reconnectNowCalls++;
    emit(GatewayState.reconnecting);
  }
}

class _SuspendTrackingGatewayConnection extends _TestGatewayConnection {
  int suspendCalls = 0;

  @override
  Future<void> suspend() async {
    suspendCalls++;
  }
}

class _NudgeGatewayConnection extends GatewayConnection {
  _NudgeGatewayConnection({
    this.suspended = false,
    this.alive = true,
    this.likelyStale = false,
  }) : super(token: 'test', dio: Dio());

  final bool suspended;
  final bool alive;
  final bool likelyStale;
  int reconnectNowCalls = 0;
  int livenessChecks = 0;
  int restartConnectCalls = 0;
  Duration? lastProbeTimeout;
  GatewayState current = GatewayState.disconnected;

  @override
  bool get isReconnectSuspended => suspended;

  @override
  bool get isLikelyStale => likelyStale;

  @override
  Future<bool> verifyLiveness({
    Duration timeout = kGatewayLivenessTimeout,
  }) async {
    livenessChecks++;
    lastProbeTimeout = timeout;
    return alive;
  }

  @override
  GatewayState get state => current;

  @override
  Future<void> reconnectNow() async {
    reconnectNowCalls++;
  }

  @override
  Future<void> restartConnect() async {
    restartConnectCalls++;
  }

  @override
  Future<void> unsuspendAndReconnect() async {
    reconnectNowCalls++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('reconnect banner stays visible until connected', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      )..read(gatewayReconnectBannerListenerProvider);

      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);

      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.hidden,
      );

      async.elapse(kReconnectBannerDelay);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      async.elapse(const Duration(seconds: 20));
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      connection.emit(GatewayState.connected);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.connected,
      );

      async.elapse(kReconnectBannerSuccessHold);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.hidden,
      );

      container.dispose();
      unawaited(connection.dispose());
    });
  });

  test('drop during connected celebration returns to reconnecting', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      )..read(gatewayReconnectBannerListenerProvider);

      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);
      async.elapse(kReconnectBannerDelay);
      connection.emit(GatewayState.connected);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.connected,
      );

      connection.emit(GatewayState.reconnecting);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      async.elapse(kReconnectBannerSuccessHold);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      container.dispose();
      unawaited(connection.dispose());
    });
  });

  test('quick reconnect does not show reconnect banner', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      )..read(gatewayReconnectBannerListenerProvider);

      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting)
        ..emit(GatewayState.connected);

      async.elapse(kReconnectBannerDelay);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.hidden,
      );

      container.dispose();
      unawaited(connection.dispose());
    });
  });

  test('coming back from a suspend shows the banner if it takes long', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      )..read(gatewayReconnectBannerListenerProvider);

      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.disconnected);
      async.elapse(kReconnectBannerDelay * 2);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.hidden,
      );

      connection.emit(GatewayState.connecting);
      async.elapse(kReconnectBannerDelay);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      container.dispose();
      unawaited(connection.dispose());
    });
  });

  test('going offline shows the banner right away', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      )..read(gatewayReconnectBannerListenerProvider);

      connection.emit(GatewayState.connected);
      container
          .read(gatewayDeviceOfflineProvider.notifier)
          .setOffline(value: true);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      container
          .read(gatewayDeviceOfflineProvider.notifier)
          .setOffline(value: false);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.connected,
      );

      container.dispose();
      unawaited(connection.dispose());
    });
  });

  test('connection failure hides reconnect banner', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      )..read(gatewayReconnectBannerListenerProvider);

      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);
      async.elapse(kReconnectBannerDelay);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.reconnecting,
      );

      container
          .read(gatewayConnectionFailedProvider.notifier)
          .setFailed(value: true);
      expect(
        container.read(gatewayReconnectBannerProvider),
        GatewayReconnectBannerPhase.hidden,
      );

      container.dispose();
      unawaited(connection.dispose());
    });
  });

  test(
    'computeIsLikelyStale treats fresh connection without ack as healthy',
    () {
      final DateTime now = DateTime.utc(2026, 1, 1, 12);
      const Duration interval = Duration(seconds: 30);

      expect(
        GatewayConnection.computeIsLikelyStale(
          lastAckAt: null,
          heartbeatInterval: interval,
          connectedAt: now.subtract(const Duration(seconds: 10)),
          now: now,
        ),
        isFalse,
      );
      expect(
        GatewayConnection.computeIsLikelyStale(
          lastAckAt: null,
          heartbeatInterval: interval,
          connectedAt: now.subtract(const Duration(seconds: 50)),
          now: now,
        ),
        isTrue,
      );
      expect(
        GatewayConnection.computeIsLikelyStale(
          lastAckAt: null,
          heartbeatInterval: null,
          connectedAt: now,
          now: now,
        ),
        isFalse,
      );
    },
  );

  test('gatewayConnectionFailed tracks failure and reset', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(gatewayConnectionFailedProvider), isFalse);
    container
        .read(gatewayConnectionFailedProvider.notifier)
        .setFailed(value: true);
    expect(container.read(gatewayConnectionFailedProvider), isTrue);
    container.read(gatewayConnectionFailedProvider.notifier).reset();
    expect(container.read(gatewayConnectionFailedProvider), isFalse);
  });

  test('marking failed clears serverReachable', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(serverReachableProvider.notifier).setReachable(value: true);
    container
        .read(gatewayConnectionFailedProvider.notifier)
        .setFailed(value: true);
    container.read(serverReachableProvider.notifier).setReachable(value: false);

    expect(container.read(serverReachableProvider), isFalse);
    expect(container.read(gatewayConnectionFailedProvider), isTrue);
  });

  test('gatewaySessionRecovery increments on bump', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(gatewaySessionRecoveryProvider), 0);
    container.read(gatewaySessionRecoveryProvider.notifier).bump();
    expect(container.read(gatewaySessionRecoveryProvider), 1);
    container.read(gatewaySessionRecoveryProvider.notifier).bump();
    expect(container.read(gatewaySessionRecoveryProvider), 2);
  });

  test('shouldKeepGatewayConnectedForVoiceFromState', () {
    expect(
      shouldKeepGatewayConnectedForVoiceFromState(
        isInVoice: true,
        pendingIncomingChannelIds: const <String>[],
      ),
      isTrue,
    );
    expect(
      shouldKeepGatewayConnectedForVoiceFromState(
        isInVoice: false,
        pendingIncomingChannelIds: const <String>['channel-1'],
      ),
      isTrue,
    );
    expect(
      shouldKeepGatewayConnectedForVoiceFromState(
        isInVoice: false,
        pendingIncomingChannelIds: const <String>[],
      ),
      isFalse,
    );
    expect(
      shouldKeepGatewayConnectedForVoiceFromState(
        isInVoice: false,
        pendingIncomingChannelIds: const <String>[],
        hasCallKitIncoming: true,
      ),
      isTrue,
    );
  });

  testWidgets(
    'gatewayHeldInBackgroundProvider holds only on desktop platforms',
    (WidgetTester tester) async {
      final ProviderContainer container = ProviderContainer();
      addTearDown(container.dispose);
      final bool desktop = switch (defaultTargetPlatform) {
        TargetPlatform.linux ||
        TargetPlatform.macOS ||
        TargetPlatform.windows => true,
        _ => false,
      };
      expect(container.read(gatewayHeldInBackgroundProvider), desktop);
    },
    variant: TargetPlatformVariant.all(),
  );

  group('isPendingNavigationReady', () {
    test('requires auth, gateway ready, and no connection failure', () {
      expect(
        isPendingNavigationReady(
          isAuthenticated: false,
          isShellReady: true,
          isConnectionFailed: false,
        ),
        isFalse,
      );
      expect(
        isPendingNavigationReady(
          isAuthenticated: true,
          isShellReady: false,
          isConnectionFailed: false,
        ),
        isFalse,
      );
      expect(
        isPendingNavigationReady(
          isAuthenticated: true,
          isShellReady: true,
          isConnectionFailed: true,
        ),
        isFalse,
      );
      expect(
        isPendingNavigationReady(
          isAuthenticated: true,
          isShellReady: true,
          isConnectionFailed: false,
        ),
        isTrue,
      );
    });
  });

  group('nudgeGatewayReconnect', () {
    Future<_NudgeGatewayConnection> nudge(
      _NudgeGatewayConnection connection,
    ) async {
      addTearDown(connection.dispose);
      await nudgeGatewayReconnect(connection);
      return connection;
    }

    test('reconnects a dropped socket right away', () async {
      for (final GatewayState state in <GatewayState>[
        GatewayState.disconnected,
        GatewayState.reconnecting,
        GatewayState.failed,
      ]) {
        final connection = await nudge(
          _NudgeGatewayConnection()..current = state,
        );
        expect(connection.reconnectNowCalls, 1, reason: state.name);
      }
    });

    test('unsuspends a background-suspended connection', () async {
      final connection = await nudge(_NudgeGatewayConnection(suspended: true));
      expect(connection.reconnectNowCalls, 1);
    });

    test('probes a connected socket instead of replacing it', () async {
      final connection = await nudge(
        _NudgeGatewayConnection()..current = GatewayState.connected,
      );
      expect(connection.livenessChecks, 1);
      expect(connection.lastProbeTimeout, kGatewayProbeTimeout);
      expect(connection.reconnectNowCalls, 0);
    });

    test('resumes a socket whose heartbeat is overdue', () async {
      final connection = await nudge(
        _NudgeGatewayConnection(likelyStale: true)
          ..current = GatewayState.connected,
      );
      expect(connection.livenessChecks, 0);
      expect(connection.reconnectNowCalls, 1);
    });

    test('leaves an in-progress connect alone', () async {
      final connection = await nudge(
        _NudgeGatewayConnection()..current = GatewayState.connecting,
      );
      expect(connection.reconnectNowCalls, 0);
    });
  });

  group('connectivityListener', () {
    late StreamController<List<ConnectivityResult>> changes;
    late bool deviceOnline;

    setUp(() {
      changes = StreamController<List<ConnectivityResult>>.broadcast(
        sync: true,
      );
      deviceOnline = true;
    });

    tearDown(() async {
      await changes.close();
    });

    (ProviderContainer, _NudgeGatewayConnection) listen({
      GatewayState state = GatewayState.connected,
      bool alive = true,
    }) {
      final connection = _NudgeGatewayConnection(alive: alive)..current = state;
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
          appUiForegroundProvider.overrideWithValue(true),
          gatewayHeldInBackgroundProvider.overrideWithValue(true),
          gatewayConnectivityChangesProvider.overrideWithValue(changes.stream),
          gatewayConnectivityCheckProvider.overrideWithValue(
            () async => deviceOnline,
          ),
        ],
      )..read(connectivityListenerProvider);
      return (container, connection);
    }

    test('losing every network marks the device offline', () {
      fakeAsync((FakeAsync async) {
        final (container, connection) = listen(alive: false);
        deviceOnline = false;
        changes.add(<ConnectivityResult>[ConnectivityResult.none]);
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);
        async
          ..elapse(kGatewayOfflineConfirmDelay)
          ..flushMicrotasks();
        expect(container.read(gatewayDeviceOfflineProvider), isTrue);

        connection.current = GatewayState.reconnecting;
        changes.add(<ConnectivityResult>[ConnectivityResult.mobile]);
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);
        async.elapse(kConnectivityReconnectDebounce);
        expect(connection.reconnectNowCalls, 1);
        container.dispose();
      });
    });

    test('a short blip never shows as offline', () {
      fakeAsync((FakeAsync async) {
        final (container, _) = listen();
        deviceOnline = false;
        changes.add(<ConnectivityResult>[ConnectivityResult.none]);
        async.elapse(const Duration(seconds: 1));
        deviceOnline = true;
        changes.add(<ConnectivityResult>[ConnectivityResult.wifi]);
        async
          ..elapse(kGatewayOfflineConfirmDelay * 2)
          ..flushMicrotasks();
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);
        container.dispose();
      });
    });

    test('a live socket outvotes a wrong offline report', () {
      fakeAsync((FakeAsync async) {
        final (container, connection) = listen();
        deviceOnline = false;
        changes.add(<ConnectivityResult>[ConnectivityResult.none]);
        async
          ..elapse(kGatewayOfflineConfirmDelay)
          ..flushMicrotasks();
        expect(connection.livenessChecks, 1);
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);
        container.dispose();
      });
    });

    test('switching networks restarts a connect on the old one', () {
      fakeAsync((FakeAsync async) {
        final (container, connection) = listen(state: GatewayState.connecting);
        changes.add(<ConnectivityResult>[ConnectivityResult.wifi]);
        async.elapse(kConnectivityReconnectDebounce);
        expect(connection.restartConnectCalls, 0);
        changes.add(<ConnectivityResult>[ConnectivityResult.mobile]);
        async.elapse(kConnectivityReconnectDebounce);
        expect(connection.restartConnectCalls, 1);
        container.dispose();
      });
    });
  });

  group('gatewayForegroundListener', () {
    test('suspends the gateway after background grace', () {
      fakeAsync((FakeAsync async) {
        final _SuspendTrackingGatewayConnection connection =
            _SuspendTrackingGatewayConnection()..emit(GatewayState.connected);
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWith(AppUiForeground.new),
          ],
        );
        addTearDown(container.dispose);

        container.read(gatewayForegroundListenerProvider);
        container.read(appUiForegroundProvider.notifier).setResumed(true);
        container.read(appUiForegroundProvider.notifier).setResumed(false);

        async.elapse(kBackgroundGatewayDisconnectGrace);
        expect(connection.suspendCalls, 1);

        container.dispose();
      });
    });

    test('keeps the desktop gateway connected after background grace', () {
      fakeAsync((FakeAsync async) {
        final _SuspendTrackingGatewayConnection connection =
            _SuspendTrackingGatewayConnection()..emit(GatewayState.connected);
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWith(AppUiForeground.new),
            gatewayHeldInBackgroundProvider.overrideWithValue(true),
          ],
        );
        addTearDown(container.dispose);

        container.read(gatewayForegroundListenerProvider);
        container.read(appUiForegroundProvider.notifier).setResumed(true);
        container.read(appUiForegroundProvider.notifier).setResumed(false);

        async.elapse(kBackgroundGatewayDisconnectGrace);
        expect(connection.suspendCalls, 0);

        container.dispose();
      });
    });

    test('cancels background suspend when returning to foreground', () {
      fakeAsync((FakeAsync async) {
        final _SuspendTrackingGatewayConnection connection =
            _SuspendTrackingGatewayConnection()..emit(GatewayState.connected);
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWith(AppUiForeground.new),
          ],
        );
        addTearDown(container.dispose);

        container.read(gatewayForegroundListenerProvider);
        container.read(appUiForegroundProvider.notifier).setResumed(true);
        container.read(appUiForegroundProvider.notifier).setResumed(false);
        async.elapse(const Duration(seconds: 20));
        container.read(appUiForegroundProvider.notifier).setResumed(true);
        async.elapse(kBackgroundGatewayDisconnectGrace);

        expect(connection.suspendCalls, 0);

        container.dispose();
      });
    });
  });

  group('gatewayStateListener failure screen recovery', () {
    test('fatal close does not mark failed while backgrounded', () {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
          appUiForegroundProvider.overrideWith(AppUiForeground.new),
        ],
      )..read(gatewayStateListenerProvider);

      container.read(appUiForegroundProvider.notifier).setResumed(false);
      connection.emit(GatewayState.failed);
      expect(container.read(gatewayConnectionFailedProvider), isFalse);

      container.read(appUiForegroundProvider.notifier).setResumed(true);
      connection.emit(GatewayState.failed);
      expect(container.read(gatewayConnectionFailedProvider), isTrue);

      container.dispose();
      unawaited(connection.dispose());
    });

    test('a slow reconnect never takes over or restarts the socket', () {
      fakeAsync((FakeAsync async) {
        final _ForceReconnectGatewayConnection connection =
            _ForceReconnectGatewayConnection();
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWithValue(true),
            gatewayConnectivityCheckProvider.overrideWithValue(
              () async => true,
            ),
          ],
        )..read(gatewayStateListenerProvider);

        connection.emit(GatewayState.connecting);
        async
          ..elapse(const Duration(minutes: 5))
          ..flushMicrotasks();

        expect(connection.reconnectNowCalls, 0);
        expect(container.read(gatewayConnectionFailedProvider), isFalse);
        expect(container.read(serverReachableProvider), isTrue);

        container.dispose();
        unawaited(connection.dispose());
      });
    });

    test('repeated failed attempts report the server unreachable', () {
      fakeAsync((FakeAsync async) {
        final _TestGatewayConnection connection = _TestGatewayConnection();
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWithValue(true),
            gatewayConnectivityCheckProvider.overrideWithValue(
              () async => true,
            ),
          ],
        )..read(gatewayStateListenerProvider);

        for (var i = 0; i < 12; i++) {
          connection.emit(
            i.isEven ? GatewayState.reconnecting : GatewayState.connecting,
          );
          async.elapse(const Duration(seconds: 2));
        }
        expect(container.read(serverReachableProvider), isFalse);
        expect(container.read(gatewayConnectionFailedProvider), isFalse);

        connection.emit(GatewayState.connected);
        expect(container.read(serverReachableProvider), isTrue);

        container.dispose();
        unawaited(connection.dispose());
      });
    });

    test('an offline device is reported as offline, not unreachable', () {
      fakeAsync((FakeAsync async) {
        final _TestGatewayConnection connection = _TestGatewayConnection();
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWithValue(true),
            gatewayConnectivityCheckProvider.overrideWithValue(
              () async => false,
            ),
          ],
        )..read(gatewayStateListenerProvider);

        connection.emit(GatewayState.reconnecting);
        async
          ..elapse(kGatewayUnreachableDelay)
          ..flushMicrotasks();
        expect(container.read(serverReachableProvider), isTrue);
        expect(container.read(gatewayDeviceOfflineProvider), isTrue);

        connection.emit(GatewayState.connected);
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);

        container.dispose();
        unawaited(connection.dispose());
      });
    });

    test('maintenance takes over a reconnecting gateway right away', () {
      fakeAsync((FakeAsync async) {
        final _TestGatewayConnection connection = _TestGatewayConnection();
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWithValue(true),
            gatewayConnectivityCheckProvider.overrideWithValue(
              () async => true,
            ),
          ],
        )..read(gatewayStateListenerProvider);

        connection.emit(GatewayState.reconnecting);
        async.flushMicrotasks();
        expect(container.read(gatewayConnectionFailedProvider), isFalse);

        container
            .read(instanceMaintenanceActiveProvider.notifier)
            .setActive(value: true);
        async.flushMicrotasks();
        expect(container.read(gatewayConnectionFailedProvider), isTrue);

        container.dispose();
        unawaited(connection.dispose());
      });
    });

    test('maintenance never blocks a connected gateway', () {
      fakeAsync((FakeAsync async) {
        final _TestGatewayConnection connection = _TestGatewayConnection();
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(connection),
            appUiForegroundProvider.overrideWithValue(true),
            gatewayConnectivityCheckProvider.overrideWithValue(
              () async => true,
            ),
          ],
        )..read(gatewayStateListenerProvider);

        connection.emit(GatewayState.connected);
        container
            .read(instanceMaintenanceActiveProvider.notifier)
            .setActive(value: true);
        async
          ..elapse(const Duration(minutes: 2))
          ..flushMicrotasks();
        expect(container.read(gatewayConnectionFailedProvider), isFalse);

        connection.emit(GatewayState.reconnecting);
        async.flushMicrotasks();
        expect(container.read(gatewayConnectionFailedProvider), isTrue);

        container.dispose();
        unawaited(connection.dispose());
      });
    });
  });
}
