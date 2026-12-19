import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/providers/app/startup_gateway_fallback_provider.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

class _RecordingGatewayConnection extends GatewayConnection {
  _RecordingGatewayConnection() : super(token: 'test', dio: Dio());

  final StreamController<GatewayState> _states =
      StreamController<GatewayState>.broadcast(sync: true);
  int connectCalls = 0;
  int suspendCalls = 0;

  @override
  Stream<GatewayState> get stateChanges => _states.stream;

  void emit(GatewayState value) => _states.add(value);

  @override
  Future<void> connect() async {
    connectCalls++;
  }

  @override
  Future<void> suspend() async {
    suspendCalls++;
  }
}

class _ConnectionSource extends Notifier<GatewayConnection> {
  _ConnectionSource(this._initial);

  final GatewayConnection _initial;

  @override
  GatewayConnection build() => _initial;

  GatewayConnection get connection => state;

  set connection(GatewayConnection next) => state = next;
}

ProviderContainer _container(
  _RecordingGatewayConnection connection, {
  required bool foreground,
  bool callKitIncoming = false,
  bool desktop = false,
  SessionVisibility visibility = SessionVisibility.active,
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      gatewayConnectionProvider.overrideWithValue(connection),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
      appUiForegroundProvider.overrideWith(AppUiForeground.new),
      gatewayHeldInBackgroundProvider.overrideWithValue(desktop),
      gatewayHasAuthTokenProvider.overrideWithValue(true),
      sessionVisibilityProvider.overrideWith(
        () => SessionVisibilityNotifier(visibility),
      ),
    ],
  );
  container.read(appUiForegroundProvider.notifier).setResumed(foreground);
  container
      .read(callKitIncomingHoldProvider.notifier)
      .setActive(value: callKitIncoming);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('gatewayConnectBinding', () {
    test('a warm account keeps its socket until it is put to sleep', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(
        connection,
        foreground: false,
        visibility: SessionVisibility.warm,
      );
      addTearDown(container.dispose);
      container.read(gatewayConnectBindingProvider);
      final SessionVisibilityNotifier visibility = container.read(
        sessionVisibilityProvider.notifier,
      );
      expect(connection.connectCalls, 1);

      visibility.show(SessionVisibility.active);
      expect(connection.suspendCalls, 0);

      visibility
        ..show(SessionVisibility.warm)
        ..show(SessionVisibility.suspended);
      expect(connection.suspendCalls, 1);
    });

    test('an account loaded asleep never connects', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(
        connection,
        foreground: true,
        visibility: SessionVisibility.suspended,
      );
      addTearDown(container.dispose);
      container.read(gatewayConnectBindingProvider);
      expect(connection.connectCalls, 0);
    });

    test('connects when the app starts in the foreground', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('stays suspended when a push launches the app in background', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: false);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 0);
      expect(connection.suspendCalls, 1);
    });

    test('connects in background for an incoming call', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(
        connection,
        foreground: false,
        callKitIncoming: true,
      );
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('suspends instead of reconnecting a socket dropped in background', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection.emit(GatewayState.connected);
      container.read(appUiForegroundProvider.notifier).setResumed(false);
      connection.emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 1);
    });

    test('connects on desktop when started with a hidden window', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(
        connection,
        foreground: false,
        desktop: true,
      );
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('lets a desktop socket dropped while hidden reconnect', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true, desktop: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection.emit(GatewayState.connected);
      container.read(appUiForegroundProvider.notifier).setResumed(false);
      connection.emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 0);
    });

    test('lets a foreground socket drop reconnect', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 0);
    });
  });

  group('Android engine started without a visible activity', () {
    ProviderContainer startEngine(_RecordingGatewayConnection connection) {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
          blockedUserIdsProvider.overrideWithValue(const <String>{}),
        ],
      );
      addTearDown(container.dispose);
      container.read(gatewayConnectBindingProvider);
      return container;
    }

    final TargetPlatformVariant android = TargetPlatformVariant.only(
      TargetPlatform.android,
    );

    testWidgets('no lifecycle yet keeps the gateway offline', (
      WidgetTester tester,
    ) async {
      expect(tester.binding.lifecycleState, isNull);
      final connection = _RecordingGatewayConnection();

      startEngine(connection);

      expect(connection.connectCalls, 0);
      expect(connection.suspendCalls, 1);
    }, variant: android);

    for (final AppLifecycleState state in <AppLifecycleState>[
      AppLifecycleState.detached,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.inactive,
    ]) {
      testWidgets('a start reporting ${state.name} keeps the gateway offline', (
        WidgetTester tester,
      ) async {
        tester.binding.handleAppLifecycleStateChanged(state);
        final connection = _RecordingGatewayConnection();

        startEngine(connection);

        expect(connection.connectCalls, 0);
        expect(connection.suspendCalls, 1);
      }, variant: android);
    }

    testWidgets('a start that is already resumed connects', (
      WidgetTester tester,
    ) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      final connection = _RecordingGatewayConnection();

      startEngine(connection);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    }, variant: android);

    testWidgets('a socket dropped while hidden is suspended, not resumed', (
      WidgetTester tester,
    ) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      final connection = _RecordingGatewayConnection();
      final ProviderContainer container = startEngine(connection);
      expect(connection.connectCalls, 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      container.read(appUiForegroundProvider.notifier).setResumed(false);
      connection.emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 1);
    }, variant: android);
  });

  testWidgets('a launch still reporting inactive keeps the gateway suspended', (
    WidgetTester tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    final connection = _RecordingGatewayConnection();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        gatewayConnectionProvider.overrideWithValue(connection),
        blockedUserIdsProvider.overrideWithValue(const <String>{}),
      ],
    );
    addTearDown(container.dispose);

    container.read(gatewayConnectBindingProvider);
    expect(connection.connectCalls, 0);
    expect(connection.suspendCalls, 1);
  });

  test(
    'a replaced connection keeps the shown shell instead of the splash',
    () async {
      final first = _RecordingGatewayConnection();
      final source = NotifierProvider<_ConnectionSource, GatewayConnection>(
        () => _ConnectionSource(first),
      );
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWith(
            (Ref ref) => ref.watch(source),
          ),
          blockedUserIdsProvider.overrideWithValue(const <String>{}),
          gatewayConnectivityCheckProvider.overrideWithValue(() async => true),
          appUiForegroundProvider.overrideWith(AppUiForeground.new),
        ],
      );
      addTearDown(container.dispose);
      container
        ..listen<GatewayConnection>(gatewayConnectionProvider, (_, _) {})
        ..read(appUiForegroundProvider.notifier).setResumed(true)
        ..read(gatewayConnectBindingProvider)
        ..read(gatewayReadyProvider.notifier).setReady();

      container.read(source.notifier).connection =
          _RecordingGatewayConnection();
      await container.pump();

      expect(container.read(gatewayReadyProvider), isFalse);
      expect(
        container.read(startupGatewayFallbackProvider),
        StartupGatewayFallback.cacheFirst,
      );
      expect(container.read(shellDataReadyProvider), isTrue);
    },
  );
}
