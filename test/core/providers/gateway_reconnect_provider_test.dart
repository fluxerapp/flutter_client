import 'dart:async';
import 'dart:ui' show Locale;

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_maintenance_active_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

final NotifierProvider<_TestLocale, Locale> _testLocaleProvider =
    NotifierProvider<_TestLocale, Locale>(_TestLocale.new);

class _TestLocale extends Notifier<Locale> {
  @override
  Locale build() => const Locale('fr');

  void updateLocale(Locale value) {
    if (state != value) {
      state = value;
    }
  }
}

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
    return alive;
  }

  @override
  GatewayState get state => current;

  @override
  Future<void> reconnectNow() async {
    reconnectNowCalls++;
  }

  @override
  Future<void> unsuspendAndReconnect() async {
    reconnectNowCalls++;
  }
}

class _ExpiringAccountManager extends AccountManager {
  @override
  Future<bool> expireSessionIfInvalid() async {
    ref.read(_testLocaleProvider.notifier).updateLocale(const Locale('de'));
    return true;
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

  test('session-expired toast retains the locale active before sign-out', () {
    fakeAsync((FakeAsync async) {
      final _TestGatewayConnection connection = _TestGatewayConnection();
      final ProviderContainer container =
          ProviderContainer(
              overrides: <Override>[
                gatewayConnectionProvider.overrideWithValue(connection),
                accountManagerProvider.overrideWith(
                  _ExpiringAccountManager.new,
                ),
                appLocalizationsProvider.overrideWith(
                  (Ref ref) =>
                      lookupFluxerLocalizations(ref.watch(_testLocaleProvider)),
                ),
              ],
            )
            ..read(authStateProvider.notifier).setAuthenticated(value: true)
            ..read(gatewayStateListenerProvider);

      connection.emit(GatewayState.failed);
      async.flushMicrotasks();

      expect(container.read(_testLocaleProvider), const Locale('de'));
      expect(
        container.read(toastProvider).single.toast.message,
        lookupFluxerLocalizations(const Locale('fr')).sessionExpiredToast,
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

  test('gatewayResumeReconnectInFlight tracks resume nudge state', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(gatewayResumeReconnectInFlightProvider), isFalse);
    container
        .read(gatewayResumeReconnectInFlightProvider.notifier)
        .setInFlight(value: true);
    expect(container.read(gatewayResumeReconnectInFlightProvider), isTrue);
    container
        .read(gatewayResumeReconnectInFlightProvider.notifier)
        .setInFlight(value: false);
    expect(container.read(gatewayResumeReconnectInFlightProvider), isFalse);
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

  group('nudgeGatewayReconnectAfterResume', () {
    test('reconnects immediately when connectivity is already up', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection();
        final List<bool> inFlightLog = <bool>[];
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            onResumeReconnectInFlight: ({required bool inFlight}) =>
                inFlightLog.add(inFlight),
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.reconnectNowCalls, 1);
        expect(inFlightLog, [true]);
      });
    });

    test('waits one beat and retries when connectivity is initially down', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection();
        var probes = 0;
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            hasConnectivity: () async => ++probes > 1,
          ),
        );
        async.flushMicrotasks();
        expect(connection.reconnectNowCalls, 0);
        async.elapse(kResumeReconnectDelay);
        expect(connection.reconnectNowCalls, 1);
        expect(probes, 2);
      });
    });

    test('skips when the retry also reports no connectivity', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection();
        final List<bool> inFlightLog = <bool>[];
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            onResumeReconnectInFlight: ({required bool inFlight}) =>
                inFlightLog.add(inFlight),
            hasConnectivity: () async => false,
          ),
        );
        async.elapse(kResumeReconnectDelay);
        expect(connection.reconnectNowCalls, 0);
        expect(inFlightLog, [true, false]);
      });
    });

    test('unsuspends a background-suspended connection', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection(suspended: true);
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.reconnectNowCalls, 1);
      });
    });

    test('keeps a connected socket that answers the liveness probe', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection()
          ..current = GatewayState.connected;
        final List<bool> inFlightLog = <bool>[];
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            onResumeReconnectInFlight: ({required bool inFlight}) =>
                inFlightLog.add(inFlight),
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.livenessChecks, 1);
        expect(connection.reconnectNowCalls, 0);
        expect(inFlightLog, [true, false]);
      });
    });

    test('holds the resume flag while a silent socket resumes', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection(alive: false)
          ..current = GatewayState.connected;
        final List<bool> inFlightLog = <bool>[];
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            onResumeReconnectInFlight: ({required bool inFlight}) =>
                inFlightLog.add(inFlight),
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.livenessChecks, 1);
        expect(connection.reconnectNowCalls, 0);
        expect(inFlightLog, [true]);
      });
    });

    test('resumes a socket whose heartbeat is overdue without probing it', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection(likelyStale: true)
          ..current = GatewayState.connected;
        final List<bool> inFlightLog = <bool>[];
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            onResumeReconnectInFlight: ({required bool inFlight}) =>
                inFlightLog.add(inFlight),
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.livenessChecks, 0);
        expect(connection.reconnectNowCalls, 1);
        expect(inFlightLog, [true]);
      });
    });

    test('skips the pending backoff while reconnecting', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection()
          ..current = GatewayState.reconnecting;
        final List<bool> inFlightLog = <bool>[];
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            onResumeReconnectInFlight: ({required bool inFlight}) =>
                inFlightLog.add(inFlight),
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.reconnectNowCalls, 1);
        expect(inFlightLog, [true, false]);
      });
    });

    test('leaves an in-progress connect alone', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection()
          ..current = GatewayState.connecting;
        unawaited(
          nudgeGatewayReconnectAfterResume(
            connection,
            hasConnectivity: () async => true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.reconnectNowCalls, 0);
      });
    });

    test('force reconnect breaks through an in-progress connect', () {
      fakeAsync((FakeAsync async) {
        final connection = _NudgeGatewayConnection()
          ..current = GatewayState.connecting;
        unawaited(
          nudgeGatewayConnectionReconnect(
            connection,
            hasConnectivity: () async => true,
            forceReconnect: true,
          ),
        );
        async.flushMicrotasks();
        expect(connection.reconnectNowCalls, 1);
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

    test(
      'schedules another timeout while reconnecting on the failure screen',
      () {
        fakeAsync((FakeAsync async) {
          final _TestGatewayConnection connection = _TestGatewayConnection();
          final ProviderContainer container = ProviderContainer(
            overrides: <Override>[
              gatewayConnectionProvider.overrideWithValue(connection),
              appUiForegroundProvider.overrideWithValue(true),
            ],
          )..read(gatewayStateListenerProvider);

          container
              .read(gatewayConnectionFailedProvider.notifier)
              .setFailed(value: true);
          connection.emit(GatewayState.reconnecting);

          async.elapse(kGatewayReconnectFailureTimeout);
          expect(container.read(gatewayConnectionFailedProvider), isTrue);

          container.dispose();
          unawaited(connection.dispose());
        });
      },
    );

    test('soft timeout forces reconnect before marking failed', () {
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

        connection.emit(GatewayState.reconnecting);
        async.elapse(kGatewayReconnectFailureTimeout);
        expect(connection.reconnectNowCalls, 1);
        expect(container.read(gatewayConnectionFailedProvider), isFalse);

        async
          ..elapse(kGatewayReconnectFailureTimeout)
          ..flushMicrotasks();
        expect(container.read(gatewayConnectionFailedProvider), isTrue);
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);

        container.dispose();
        unawaited(connection.dispose());
      });
    });

    test('no takeover while the device is offline', () {
      fakeAsync((FakeAsync async) {
        final _ForceReconnectGatewayConnection connection =
            _ForceReconnectGatewayConnection();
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
        for (var i = 0; i < 6; i++) {
          async
            ..elapse(kGatewayReconnectFailureTimeout)
            ..flushMicrotasks();
        }
        expect(container.read(gatewayConnectionFailedProvider), isFalse);
        expect(container.read(gatewayDeviceOfflineProvider), isTrue);

        connection.emit(GatewayState.connected);
        expect(container.read(gatewayDeviceOfflineProvider), isFalse);

        container.dispose();
        unawaited(connection.dispose());
      });
    });

    test('backoff flapping does not postpone the takeover', () {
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

        connection.emit(GatewayState.reconnecting);
        for (var i = 0; i < 8; i++) {
          async.elapse(const Duration(seconds: 2));
          connection.emit(
            i.isEven ? GatewayState.connecting : GatewayState.reconnecting,
          );
        }
        async.flushMicrotasks();
        expect(container.read(gatewayConnectionFailedProvider), isTrue);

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
