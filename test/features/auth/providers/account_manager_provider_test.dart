import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/app_lock/app_lock_store.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';

import '../../../helpers/fake_account_sessions.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/open_test_device_database.dart';
import '../../../helpers/test_l10n.dart';

const String _userId = 'user-1';
const String _token = 'token-1';

class _FakeApiServer {
  _FakeApiServer._(this._server);

  final HttpServer _server;

  final List<String> requests = <String>[];

  final List<String?> authHeaders = <String?>[];

  int statusCode = HttpStatus.ok;

  Completer<void>? hold;

  static Future<_FakeApiServer> start() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final fake = _FakeApiServer._(server);
    server.listen((HttpRequest request) async {
      fake.requests.add('${request.method} ${request.uri.path}');
      fake.authHeaders.add(
        request.headers.value(HttpHeaders.authorizationHeader),
      );
      await fake.hold?.future;
      request.response.statusCode = fake.statusCode;
      unawaited(request.response.close());
    });
    return fake;
  }

  int get port => _server.port;

  String get baseUrl => 'http://127.0.0.1:${_server.port}';

  Future<void> close() => _server.close(force: true);
}

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({this.targetBaseUrl = ''});

  final String targetBaseUrl;

  @override
  Future<List<StoredAccount>> getStoredAccounts() async =>
      const <StoredAccount>[];

  @override
  Future<AuthSession?> getSession(String userId) async =>
      AuthSession(token: 'token-$userId', userId: userId);

  @override
  Future<InstanceConfigSnapshot> resolveInstanceSnapshotForUser(
    String userId,
  ) async => InstanceConfigSnapshot(
    apiBaseUrl: targetBaseUrl,
    gatewayUrl: '',
    displayDomain: '127.0.0.1',
  );

  @override
  Future<void> removeStoredAccount(String userId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MemoryAppLockSecretStore implements AppLockSecretStore {
  final Map<String, String> values = <String, String>{};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

({
  ProviderContainer container,
  DeviceDatabase device,
  FakeAccountSessions sessions,
})
_harness({
  required String baseUrl,
  String? targetBaseUrl,
  Completer<void>? hold,
}) {
  final db = openTestDatabase();
  final DeviceDatabase device = openTestDeviceDatabase();
  final FakeAccountSessions sessions = FakeAccountSessions(device, hold: hold);
  final container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      deviceDatabaseProvider.overrideWithValue(device),
      accountSessionsProvider.overrideWithValue(sessions),
      fluxerBaseUrlProvider.overrideWithValue(baseUrl),
      authRepositoryProvider.overrideWithValue(
        _FakeAuthRepository(targetBaseUrl: targetBaseUrl ?? baseUrl),
      ),
      syncedPreferencesStoreProvider.overrideWith(SyncedPreferencesStore.new),
      appLockSecretStoreProvider.overrideWithValue(_MemoryAppLockSecretStore()),
    ],
  );
  addTearDown(container.dispose);
  return (container: container, device: device, sessions: sessions);
}

Future<void> _signIn(ProviderContainer container, DeviceDatabase device) async {
  await device.accountDao.saveTestAccount(userId: _userId, username: 'tester');
  container.read(fluxerAuthTokenProvider.notifier).setToken(_token);
  container.read(authStateProvider.notifier).setAuthenticated(value: true);
  container.read(currentUserIdProvider.notifier).set(_userId);
}

Future<
  ({
    FakeAccountSessions sessions,
    ProviderContainer container,
    AccountManager manager,
    Future<void> first,
  })
>
_heldSwitchToUser2() async {
  final (:container, :device, :sessions) = _harness(
    baseUrl: 'https://api.example',
    hold: Completer<void>(),
  );
  await _signIn(container, device);
  for (final String userId in <String>['user-2', 'user-3', 'user-4']) {
    await device.accountDao.saveTestAccount(userId: userId, active: false);
  }
  final AccountManager manager = container.read(
    accountManagerProvider.notifier,
  );
  final Future<void> first = manager.switchToAccount(
    'user-2',
    ignoreIfPending: true,
  );
  while (sessions.opened.isEmpty) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  expect(container.read(accountManagerProvider).isSwitchPending, isTrue);
  return (
    sessions: sessions,
    container: container,
    manager: manager,
    first: first,
  );
}

void main() {
  test('removing an account logs it out on its own instance', () async {
    final active = await _FakeApiServer.start();
    addTearDown(active.close);
    final other = await _FakeApiServer.start();
    addTearDown(other.close);
    final (:container, :device, sessions: _) = _harness(
      baseUrl: active.baseUrl,
      targetBaseUrl: other.baseUrl,
    );
    await _signIn(container, device);

    await container
        .read(accountManagerProvider.notifier)
        .removeAccount('user-2');

    expect(active.requests, isEmpty);
    expect(other.requests, ['POST /auth/logout']);
    expect(other.authHeaders, ['token-user-2']);
  });

  test(
    '401 on /users/@me expires the session and signs the user out',
    () async {
      final server = await _FakeApiServer.start();
      addTearDown(server.close);
      server.statusCode = HttpStatus.unauthorized;
      final (:container, :device, :sessions) = _harness(
        baseUrl: server.baseUrl,
      );
      await _signIn(container, device);

      final expired = await container
          .read(accountManagerProvider.notifier)
          .expireSessionIfInvalid();

      expect(expired, isTrue);
      expect(server.requests, ['GET /users/@me']);
      expect(server.authHeaders, [
        _token,
      ], reason: 'the probe must carry the active session token');
      expect(container.read(authStateProvider), isFalse);
      expect(container.read(fluxerAuthTokenProvider), isNull);
      final session = await device.accountDao.getAccount(_userId);
      expect(
        session,
        isNotNull,
        reason: 'the account stays stored for quick re-login',
      );
      expect(session!.isValid, isFalse);
      expect(
        sessions.active.container.read(toastProvider).single.toast.message,
        testL10n.sessionExpiredToast,
        reason: 'the sign-in screen must say why the account is gone',
      );
    },
  );

  test('200 on /users/@me leaves the session untouched', () async {
    final server = await _FakeApiServer.start();
    addTearDown(server.close);
    final (:container, :device, sessions: _) = _harness(
      baseUrl: server.baseUrl,
    );
    await _signIn(container, device);

    final expired = await container
        .read(accountManagerProvider.notifier)
        .expireSessionIfInvalid();

    expect(expired, isFalse);
    expect(server.requests, ['GET /users/@me']);
    expect(container.read(authStateProvider), isTrue);
    expect(container.read(fluxerAuthTokenProvider), _token);
    final session = await device.accountDao.getAccount(_userId);
    expect(session!.isValid, isTrue);
  });

  test('network failure is not an auth verdict', () async {
    final server = await _FakeApiServer.start();
    final deadBaseUrl = 'http://127.0.0.1:${server.port}';
    await server.close();
    final (:container, :device, sessions: _) = _harness(baseUrl: deadBaseUrl);
    await _signIn(container, device);

    final expired = await container
        .read(accountManagerProvider.notifier)
        .expireSessionIfInvalid();

    expect(expired, isFalse);
    expect(container.read(authStateProvider), isTrue);
    expect(container.read(fluxerAuthTokenProvider), _token);
    final session = await device.accountDao.getAccount(_userId);
    expect(session!.isValid, isTrue);
  });

  test('an expired target account never leaves the current UI', () async {
    final (:container, :device, :sessions) = _harness(
      baseUrl: 'https://api.example',
    );
    await _signIn(container, device);
    await device.accountDao.saveTestAccount(userId: 'user-2', active: false);
    await device.accountDao.markInvalid('user-2');

    await expectLater(
      container.read(accountManagerProvider.notifier).switchToAccount('user-2'),
      throwsA(isA<AuthFailure>()),
    );

    expect(sessions.opened, isEmpty);
    expect(container.read(currentUserIdProvider), _userId);
  });

  test('a switch does not wait for the network', () async {
    final server = await _FakeApiServer.start();
    addTearDown(server.close);
    final (:container, :device, :sessions) = _harness(baseUrl: server.baseUrl);
    await _signIn(container, device);
    await device.accountDao.saveTestAccount(userId: 'user-2', active: false);

    await container
        .read(accountManagerProvider.notifier)
        .switchToAccount('user-2');

    expect(sessions.opened, <(String, String?)>[('user-2', null)]);
    expect(server.requests, isEmpty);
  });

  test('a second tap is ignored while a switch is pending', () async {
    final pending = await _heldSwitchToUser2();

    await pending.manager.switchToAccount('user-3', ignoreIfPending: true);
    pending.sessions.hold!.complete();
    await pending.first;

    expect(pending.sessions.opened, <(String, String?)>[('user-2', null)]);
    expect(
      pending.container.read(accountManagerProvider).isSwitchPending,
      isFalse,
    );
  });

  test('a waiting switch still runs after its own account closed', () async {
    final pending = await _heldSwitchToUser2();

    final Future<void> second = pending.manager.switchToAccount('user-3');
    await pumpEventQueue();
    pending.container.dispose();
    pending.sessions.hold!.complete();
    await pending.first;
    await second;

    expect(pending.sessions.opened, <(String, String?)>[
      ('user-2', null),
      ('user-3', null),
    ]);
  });

  test('a programmatic switch waits for the pending one, then runs', () async {
    final pending = await _heldSwitchToUser2();

    final Future<void> second = pending.manager.switchToAccount('user-3');
    await pumpEventQueue();
    expect(pending.sessions.opened, hasLength(1));
    pending.sessions.hold!.complete();
    await pending.first;
    await second;

    expect(pending.sessions.opened, <(String, String?)>[
      ('user-2', null),
      ('user-3', null),
    ]);
  });

  test('the latest programmatic switch wins over earlier waiters', () async {
    final pending = await _heldSwitchToUser2();

    final Future<void> superseded = pending.manager.switchToAccount('user-3');
    final Future<void> latest = pending.manager.switchToAccount('user-4');
    final Future<void> supersededCheck = expectLater(
      superseded,
      throwsA(isA<AccountSwitchSupersededFailure>()),
    );
    pending.sessions.hold!.complete();

    await pending.first;
    await supersededCheck;
    await latest;
    expect(pending.sessions.opened, <(String, String?)>[
      ('user-2', null),
      ('user-4', null),
    ]);
  });

  for (final String? token in <String?>[null, '']) {
    final String label = token == null ? 'null' : 'empty';
    test('missing token skips the probe entirely ($label)', () async {
      final server = await _FakeApiServer.start();
      addTearDown(server.close);
      final (:container, :device, sessions: _) = _harness(
        baseUrl: server.baseUrl,
      );
      await _signIn(container, device);
      container.read(fluxerAuthTokenProvider.notifier).setToken(token);

      final expired = await container
          .read(accountManagerProvider.notifier)
          .expireSessionIfInvalid();

      expect(expired, isFalse);
      expect(server.requests, isEmpty);
      expect(container.read(authStateProvider), isTrue);
      final session = await device.accountDao.getAccount(_userId);
      expect(session!.isValid, isTrue);
    });
  }
}
