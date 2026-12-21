import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/login_error.dart';
import 'package:fluxer_app/features/auth/domain/login_result.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_browser_dialog.dart';
import 'package:fluxer_app/features/auth/providers/add_account_instance_guard_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/auth/providers/registration_draft_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/open_test_device_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';
import '../../../helpers/well_known_fixture.dart';

const InstanceConfigSnapshot _originalInstance = InstanceConfigSnapshot(
  apiBaseUrl: 'https://a.example/api',
  gatewayUrl: 'wss://a.example/gateway',
  displayDomain: 'a.example',
);

InstanceRuntimeConfig _emailAuthRuntimeConfig() {
  return InstanceRuntimeConfig.fromWellKnown(
    wellKnownFixture(
      media: 'https://chat.example/media',
      staticCdn: 'https://chat.example/static',
      accountIdentity: 'email',
    ),
  );
}

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({this.failure, this.passkeyException});

  final AuthFailure? failure;
  final Object? passkeyException;
  final List<({String identifier, bool usernameSignIn})> loginCalls =
      <({String identifier, bool usernameSignIn})>[];

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
    String? inviteCode,
    bool usernameSignIn = false,
  }) {
    loginCalls.add((identifier: email, usernameSignIn: usernameSignIn));
    return Future<LoginResult>.error(
      failure ??
          const AuthFailure(
            'Invalid email or password.',
            kind: AuthFailureKind.invalidCredentials,
          ),
    );
  }

  @override
  Future<SsoStartResponse> startSso({String? redirectTo, String? redirectUri}) {
    return Future<SsoStartResponse>.value(
      const SsoStartResponse(
        authorizationUrl: 'https://example.com/sso',
        state: 'state',
        redirectUri: 'fluxer://auth/sso/callback',
        clientBinding: '',
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> getPasskeyLoginOptions({String? rpId}) {
    return Future<Map<String, dynamic>>.error(
      passkeyException ?? const AuthFailure('Unable to start passkey login.'),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PendingApprovalAdapter implements HttpClientAdapter {
  const _PendingApprovalAdapter();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.uri.path, '/v1/auth/register');
    return ResponseBody.fromString(
      jsonEncode(<String, Object?>{
        'registration_pending_approval': true,
        'user_id': '900000000000000001',
      }),
      200,
      statusMessage: 'OK',
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _CancellingSsoAuthService implements SsoAuthService {
  @override
  Future<Uri> authenticate({
    required String authorizationUrl,
    bool Function(Uri link)? accepts,
  }) {
    throw const SsoAuthCancelledException();
  }
}

class _ThrowingSsoAuthService implements SsoAuthService {
  _ThrowingSsoAuthService(this._error);

  final Object _error;

  @override
  Future<Uri> authenticate({
    required String authorizationUrl,
    bool Function(Uri link)? accepts,
  }) => Future<Uri>.error(_error);
}

class _SsoCallbackRepository implements AuthRepository {
  final List<({String code, String state})> completed =
      <({String code, String state})>[];

  @override
  Future<SsoStartResponse> startSso({String? redirectTo, String? redirectUri}) {
    return Future<SsoStartResponse>.value(
      const SsoStartResponse(
        authorizationUrl: 'https://sso.example/authorize?state=s-1',
        state: 's-1',
        redirectUri: 'fluxer://auth/sso/callback',
        clientBinding: '',
      ),
    );
  }

  @override
  Future<LoginResult> completeSso({
    required String code,
    required String state,
  }) {
    completed.add((code: code, state: state));
    return Future<LoginResult>.error(const AuthFailure('Completed'));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<({ProviderContainer container, _SsoCallbackRepository repository})>
_pumpBrowserSso(WidgetTester tester, Stream<Uri> links) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      child: Navigator(
        key: rootNavigatorKey,
        onGenerateRoute: (_) =>
            MaterialPageRoute<void>(builder: (_) => const SizedBox.shrink()),
      ),
    ),
  );
  final _SsoCallbackRepository repository = _SsoCallbackRepository();
  final ProviderContainer container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(repository),
      ssoAuthServiceProvider.overrideWithValue(
        SsoAuthService(
          webViewAvailable: () async => false,
          links: links,
          launchBrowser: (Uri url) async => true,
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  return (container: container, repository: repository);
}

ProviderContainer _containerFor(AuthFailure failure) {
  final container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(
        _FakeAuthRepository(failure: failure),
      ),
      authInstanceRuntimeConfigProvider.overrideWithValue(
        _emailAuthRuntimeConfig(),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

({ProviderContainer container, _FakeAuthRepository repository})
_identityContainer({String? accountIdentity}) {
  final _FakeAuthRepository repository = _FakeAuthRepository(
    failure: const AuthFailure(
      'Invalid email or password.',
      kind: AuthFailureKind.invalidCredentials,
    ),
  );
  final container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(repository),
      authInstanceRuntimeConfigProvider.overrideWithValue(
        InstanceRuntimeConfig.fromWellKnown(
          wellKnownFixture(
            media: 'https://chat.example/media',
            staticCdn: 'https://chat.example/static',
            accountIdentity: accountIdentity,
          ),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  return (container: container, repository: repository);
}

ProviderContainer _container() {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('ensure login screen transitions are mutually exclusive', () {
    final container = _container();
    final notifier = container.read(loginViewModelProvider.notifier);
    final transitions =
        <
          ({
            String name,
            void Function() enter,
            bool forgot,
            bool register,
            bool reset,
          })
        >[
          (
            name: 'forgot password',
            enter: notifier.showForgotPasswordScreen,
            forgot: true,
            register: false,
            reset: false,
          ),
          (
            name: 'register',
            enter: notifier.showRegisterScreen,
            forgot: false,
            register: true,
            reset: false,
          ),
          (
            name: 'reset password',
            enter: () => notifier.setResetToken('reset-token'),
            forgot: false,
            register: false,
            reset: true,
          ),
        ];

    for (final seed in transitions) {
      for (final target in transitions) {
        seed.enter();
        target.enter();

        final state = container.read(loginViewModelProvider);
        expect(state.showForgotPassword, target.forgot, reason: target.name);
        expect(state.showRegister, target.register, reason: target.name);
        expect(state.resetToken != null, target.reset, reason: target.name);
      }
    }
  });

  test('an invalid-credentials failure shows a single general error', () async {
    final container = _containerFor(
      const AuthFailure(
        'Invalid email or password.',
        kind: AuthFailureKind.invalidCredentials,
      ),
    );
    container.read(loginViewModelProvider.notifier)
      ..updateEmail('user@example.com')
      ..updatePassword('wrong-password');

    await container.read(loginViewModelProvider.notifier).login();

    final state = container.read(loginViewModelProvider);
    expect(state.errorType, LoginError.invalidCredentials);
    expect(state.fieldErrors, isEmpty);
    expect(state.errorMessage, isNull);
  });

  test('a service-unavailable failure uses the outage error type', () async {
    final container = _containerFor(
      const AuthFailure(
        'This instance is temporarily unavailable.',
        kind: AuthFailureKind.serviceUnavailable,
      ),
    );
    container.read(loginViewModelProvider.notifier)
      ..updateEmail('user@example.com')
      ..updatePassword('secret');

    await container.read(loginViewModelProvider.notifier).login();

    final state = container.read(loginViewModelProvider);
    expect(state.errorType, LoginError.serviceUnavailable);
    expect(state.fieldErrors, isEmpty);
    expect(state.errorMessage, isNull);
  });

  test('a field validation failure keeps per-field errors', () async {
    final container = _containerFor(
      const AuthFailure(
        'Invalid form body.',
        fieldErrors: {'email': 'Enter a valid email.'},
      ),
    );
    container.read(loginViewModelProvider.notifier)
      ..updateEmail('user@example.com')
      ..updatePassword('whatever');

    await container.read(loginViewModelProvider.notifier).login();

    final state = container.read(loginViewModelProvider);
    expect(state.fieldErrors['email'], 'Enter a valid email.');
    expect(state.errorType, isNull);
    expect(state.errorMessage, isNull);
  });

  test('SSO cancel during add-account restores the active instance', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
        ssoAuthServiceProvider.overrideWithValue(_CancellingSsoAuthService()),
      ],
    );
    addTearDown(container.dispose);
    const InstanceConfigSnapshot alteredInstance = InstanceConfigSnapshot(
      apiBaseUrl: 'https://b.example/api',
      gatewayUrl: 'wss://b.example/gateway',
      displayDomain: 'b.example',
    );
    container
        .read(activeInstanceProvider.notifier)
        .applySnapshot(alteredInstance);
    container
        .read(addAccountInstanceGuardProvider.notifier)
        .arm(_originalInstance);
    await container.read(loginViewModelProvider.notifier).startSsoLogin();
    final LoginViewState state = container.read(loginViewModelProvider);
    expect(state.isStartingSso, isFalse);
    expect(state.errorType, LoginError.ssoCancelled);
    expect(container.read(activeInstanceProvider), _originalInstance);
  });

  test('approval-mode registration is not reported as a failure', () async {
    final ProviderContainer container = _approvalModeContainer();
    container.read(loginViewModelProvider.notifier).showRegisterScreen();

    await _submitApprovalRegistration(container);

    final LoginViewState state = container.read(loginViewModelProvider);
    expect(state.errorType, isNull);
    expect(state.errorMessage, isNull);
    expect(state.pendingApprovalUserId, '900000000000000001');
    expect(state.isLoggingIn, isFalse);
    expect(state.showRegister, isTrue);
  });

  test('approval-mode registration clears the registration draft', () async {
    final ProviderContainer container = _approvalModeContainer();
    container
        .read(registrationDraftProvider.notifier)
        .update(
          const RegistrationDraft(
            email: 'user@example.com',
            password: 'hunter2hunter2',
            confirmPassword: 'hunter2hunter2',
            birthMonth: 1,
            birthDay: 2,
            birthYear: 1990,
            consent: true,
          ),
        );

    await _submitApprovalRegistration(container);

    expect(container.read(registrationDraftProvider).isEmpty, isTrue);
  });

  test(
    'failed passkey login shows the user nothing after a platform exception',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(
            _FakeAuthRepository(
              passkeyException: PlatformException(
                code: 'unknown',
                message: 'plugin failed',
              ),
            ),
          ),
          authInstanceSnapshotProvider.overrideWithValue(
            InstanceConfigSnapshot.officialDefault(),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(loginViewModelProvider.notifier).loginWithPasskey();

      final LoginViewState state = container.read(loginViewModelProvider);
      expect(state.isLoggingIn, isFalse);
      expect(state.errorType, LoginError.passkeyFailed);
      expect(state.errorMessage, isNull);
    },
  );

  test(
    'failed passkey login shows the user nothing after an unexpected exception',
    () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(
            _FakeAuthRepository(
              passkeyException: Exception('passkey channel failed'),
            ),
          ),
          authInstanceSnapshotProvider.overrideWithValue(
            InstanceConfigSnapshot.officialDefault(),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(loginViewModelProvider.notifier).loginWithPasskey();

      final LoginViewState state = container.read(loginViewModelProvider);
      expect(state.isLoggingIn, isFalse);
      expect(state.errorType, LoginError.passkeyFailed);
      expect(state.errorMessage, isNull);
    },
  );

  test('passkey login stops loading when the flow throws an error', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          _FakeAuthRepository(passkeyException: StateError('bad options')),
        ),
        authInstanceSnapshotProvider.overrideWithValue(
          InstanceConfigSnapshot.officialDefault(),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(loginViewModelProvider.notifier).loginWithPasskey();

    final LoginViewState state = container.read(loginViewModelProvider);
    expect(state.isLoggingIn, isFalse);
    expect(state.errorType, LoginError.passkeyFailed);
  });

  group('LoginViewModel SSO', () {
    test(
      'an Error from the sign-in window resets SSO with the SSO error',
      () async {
        final ProviderContainer container = ProviderContainer(
          overrides: [
            authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
            ssoAuthServiceProvider.overrideWithValue(
              _ThrowingSsoAuthService(StateError('Webview is not available')),
            ),
          ],
        );
        addTearDown(container.dispose);

        await container.read(loginViewModelProvider.notifier).startSsoLogin();

        final LoginViewState state = container.read(loginViewModelProvider);
        expect(
          state.isStartingSso,
          isFalse,
          reason: 'flutter_web_auth_2 throws StateError without WebView2',
        );
        expect(
          state.errorType,
          LoginError.ssoFailed,
          reason: 'The user sees why the sign-in stopped',
        );
      },
    );

    test('a browser that cannot open shows the could-not-open error', () async {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
          ssoAuthServiceProvider.overrideWithValue(
            _ThrowingSsoAuthService(const SignInBrowserLaunchException()),
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(loginViewModelProvider.notifier).startSsoLogin();

      final LoginViewState state = container.read(loginViewModelProvider);
      expect(
        state.isStartingSso,
        isFalse,
        reason: 'The login form unlocks after the failure',
      );
      expect(
        state.ssoError,
        testL10n.signInBrowserOpenFailed,
        reason: 'A browser that never opened is not a cancel',
      );
    });

    testWidgets(
      'ignores another fluxer link and completes with the SSO callback',
      (tester) async {
        final StreamController<Uri> links = StreamController<Uri>.broadcast();
        addTearDown(links.close);
        final setup = await _pumpBrowserSso(tester, links.stream);

        final Future<void> login = setup.container
            .read(loginViewModelProvider.notifier)
            .startSsoLogin();
        await pumpFluxerFrames(tester);
        links.add(Uri.parse('fluxer://invite/abc'));
        await pumpFluxerFrames(tester);

        expect(
          setup.container.read(loginViewModelProvider).isStartingSso,
          isTrue,
          reason: 'An invite link is not the SSO callback',
        );
        links.add(Uri.parse('fluxer://auth/sso/callback?code=c-1&state=s-1'));
        await pumpFluxerFrames(tester);
        await login;
        expect(setup.repository.completed, <({String code, String state})>[
          (code: 'c-1', state: 's-1'),
        ], reason: 'Only the callback completes the sign-in');
        await releaseTestWidgetTree(tester);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'ignores an SSO callback whose state differs from the authorization',
      (tester) async {
        final StreamController<Uri> links = StreamController<Uri>.broadcast();
        addTearDown(links.close);
        final setup = await _pumpBrowserSso(tester, links.stream);

        final Future<void> login = setup.container
            .read(loginViewModelProvider.notifier)
            .startSsoLogin();
        await pumpFluxerFrames(tester);
        links.add(Uri.parse('fluxer://auth/sso/callback?code=c-2&state=s-2'));
        await pumpFluxerFrames(tester);

        expect(
          setup.container.read(loginViewModelProvider).isStartingSso,
          isTrue,
          reason: 'A callback for another sign-in attempt is not ours',
        );
        links.add(Uri.parse('fluxer://auth/sso/callback?code=c-1&state=s-1'));
        await pumpFluxerFrames(tester);
        await login;
        expect(setup.repository.completed, <({String code, String state})>[
          (code: 'c-1', state: 's-1'),
        ], reason: 'Only the callback with our state completes the sign-in');
        await releaseTestWidgetTree(tester);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );
  });

  test('username sign-in sends a bare username as the login', () async {
    final setup = _identityContainer(accountIdentity: 'username');
    setup.container.read(loginViewModelProvider.notifier)
      ..updateEmail('alice')
      ..updatePassword('hunter2hunter2');

    await setup.container.read(loginViewModelProvider.notifier).login();

    final state = setup.container.read(loginViewModelProvider);
    expect(setup.repository.loginCalls, [
      (identifier: 'alice', usernameSignIn: true),
    ]);
    expect(state.errorType, LoginError.invalidUsernameOrPassword);
  });

  test('email sign-in still rejects a bare username locally', () async {
    final setup = _identityContainer(accountIdentity: 'email');
    setup.container.read(loginViewModelProvider.notifier)
      ..updateEmail('alice')
      ..updatePassword('hunter2hunter2');

    await setup.container.read(loginViewModelProvider.notifier).login();

    final state = setup.container.read(loginViewModelProvider);
    expect(setup.repository.loginCalls, isEmpty);
    expect(state.errorType, LoginError.invalidEmail);
  });

  test('starting a new sign-in drops credentials typed earlier', () async {
    final setup = _identityContainer(accountIdentity: 'email');
    final LoginViewModel notifier =
        setup.container.read(loginViewModelProvider.notifier)
          ..updateEmail('old@example.com')
          ..updatePassword('hunter2hunter2')
          ..startNewSignIn();

    final LoginViewState state = setup.container.read(loginViewModelProvider);
    expect(state.email, isEmpty);
    expect(state.password, isEmpty);
    expect(state.canLogin, isFalse);
    expect(state.showAccountSelector, isFalse);

    await notifier.login();

    expect(setup.repository.loginCalls, isEmpty);
  });

  test('an expired account notice does not outlive the session', () {
    final container = _container();
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    container
        .read(loginViewModelProvider.notifier)
        .startExpiredSignIn(
          const StoredAccount(
            userId: '1',
            username: 'third_user',
            isValid: false,
            mediaBaseUrl: 'https://chat.example/media',
            email: 'c@example.com',
          ),
        );
    expect(
      container.read(loginViewModelProvider).expiredAccountName,
      'third_user',
    );

    container.read(authStateProvider.notifier).setAuthenticated(value: false);

    expect(container.read(loginViewModelProvider).expiredAccountName, isNull);
  });

  test('the expired account notice follows the typed login', () {
    final container = _container();
    final notifier = container.read(loginViewModelProvider.notifier)
      ..startExpiredSignIn(
        const StoredAccount(
          userId: '1',
          username: 'third_user',
          isValid: false,
          mediaBaseUrl: 'https://chat.example/media',
          email: 'c@example.com',
        ),
      );
    expect(
      container.read(loginViewModelProvider).expiredAccountName,
      'third_user',
    );

    notifier.updateEmail('a@example.com');
    expect(container.read(loginViewModelProvider).expiredAccountName, isNull);

    notifier.updateEmail(' C@Example.com ');
    expect(
      container.read(loginViewModelProvider).expiredAccountName,
      'third_user',
    );
  });

  test('a recovery link prefills the recover screen once', () {
    final container = _container();
    final notifier = container.read(loginViewModelProvider.notifier)
      ..showRecoverAccountScreen(login: 'alice', recoveryKey: 'ABCD');

    expect(container.read(loginViewModelProvider).showForgotPassword, isTrue);
    expect(notifier.takeRecoveryPrefill(), (
      login: 'alice',
      recoveryKey: 'ABCD',
    ));
    expect(notifier.takeRecoveryPrefill(), isNull);
  });
}

ProviderContainer _approvalModeContainer() {
  final DeviceDatabase db = openTestDeviceDatabase();
  addTearDown(db.close);
  final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
    ..httpClientAdapter = const _PendingApprovalAdapter();
  final ProviderContainer container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(
        AuthRepository(
          FluxerClient(dio),
          db,
          MapAuthTokenStorage(),
          readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
        ),
      ),
      authInstanceRuntimeConfigProvider.overrideWithValue(
        _emailAuthRuntimeConfig(),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Future<void> _submitApprovalRegistration(ProviderContainer container) {
  return container
      .read(loginViewModelProvider.notifier)
      .submitRegister(
        email: 'user@example.com',
        password: 'hunter2hunter2',
        dateOfBirth: '1990-01-02',
      );
}
