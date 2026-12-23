import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/email_code_result.dart';
import 'package:fluxer_app/features/auth/domain/identified_account.dart';
import 'package:fluxer_app/features/auth/domain/login_error.dart';
import 'package:fluxer_app/features/auth/domain/mfa_challenge.dart';
import 'package:fluxer_app/features/auth/domain/registration_result.dart';
import 'package:fluxer_app/features/auth/domain/sign_in_stage.dart';
import 'package:fluxer_app/features/auth/domain/sign_up_profile.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/auth/providers/pending_invite_code_provider.dart';
import 'package:fluxer_app/features/auth/providers/pending_registration_url_code_provider.dart';
import 'package:fluxer_app/features/auth/providers/registration_draft_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';

import '../../../helpers/fake_email_sign_in_repository.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';
import '../../../helpers/well_known_fixture.dart';

const SignUpProfile _profile = SignUpProfile(
  displayName: 'Anna',
  username: 'anna',
);

const InstanceConfigSnapshot _instance = InstanceConfigSnapshot(
  apiBaseUrl: 'https://chat.example/api',
  gatewayUrl: 'wss://chat.example/gateway',
  displayDomain: 'chat.example',
);

class _Sessions implements AccountSessionsController {
  final List<String> opened = <String>[];

  @override
  Future<AccountSession> openSignedIn(String accountId) async {
    opened.add(accountId);
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    return AccountSession(
      accountId: accountId,
      container: container,
      database: openTestDatabase(),
      navigatorKeys: ShellNavigatorKeys(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeEmailSignInRepository repository;
  late _Sessions sessions;
  late ProviderContainer container;
  late LoginViewModel notifier;

  LoginViewState read() => container.read(loginViewModelProvider);

  setUp(() {
    repository = FakeEmailSignInRepository();
    sessions = _Sessions();
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        accountSessionsProvider.overrideWithValue(sessions),
        appLocalizationsProvider.overrideWithValue(testL10n),
        authInstanceSnapshotProvider.overrideWithValue(_instance),
        authInstanceRuntimeConfigProvider.overrideWithValue(
          InstanceRuntimeConfig.fromWellKnown(
            wellKnownFixture(
              media: 'https://chat.example/media',
              staticCdn: 'https://chat.example/static',
              identifierFirst: true,
              emailCodes: true,
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    notifier = container.read(loginViewModelProvider.notifier)
      ..updateEmail(' anna@example.com ');
  });

  Future<CodeStage> openCodeStage({bool signUp = false}) async {
    repository.signUp = signUp;
    await notifier.submitIdentifier();
    if (signUp) {
      notifier.confirmSignUpProfile(_profile);
    }
    return read().stage as CodeStage;
  }

  test('rejects an address that is not an email without asking', () async {
    notifier.updateEmail('anna');
    await notifier.submitIdentifier();

    expect(read().fieldErrors['email'], testL10n.emailInvalid);
    expect(repository.identified, isEmpty);
  });

  test('an account without a password goes to the code', () async {
    final CodeStage stage = await openCodeStage();

    expect(repository.identified, <String>['anna@example.com']);
    expect(repository.sentTickets, <String>['ticket-1']);
    expect(stage.code.email, 'anna@example.com');
    expect(stage.resent, isFalse);
    expect(read().isLoggingIn, isFalse);
  });

  test('an account with a password signs in with it', () async {
    repository.account = const IdentifiedAccount(ticket: 't', exists: true);
    await notifier.submitIdentifier();

    expect((read().stage as PasswordStage).email, 'anna@example.com');
    expect(repository.sentTickets, isEmpty);

    notifier.updatePassword('secret');
    await notifier.login();

    expect(repository.logins.single, (
      email: 'anna@example.com',
      password: 'secret',
    ));
    expect(read().errorType, LoginError.invalidCredentials);
    expect(read().stage, isA<PasswordStage>());
  });

  test('a refused code falls back to the password', () async {
    repository.sendFailure = const AuthFailure(
      'Use your password.',
      kind: AuthFailureKind.passwordSignInRequired,
    );
    await notifier.submitIdentifier();

    expect(read().stage, isA<PasswordStage>());
    expect(read().fieldErrors, isEmpty);
    expect(read().isLoggingIn, isFalse);
  });

  test('a new address that needs a password opens the sign-up form', () async {
    repository.account = const IdentifiedAccount(
      ticket: 't',
      exists: false,
      requiresPassword: true,
    );
    await notifier.submitIdentifier();

    expect(read().showRegister, isTrue);
    expect(read().isLoggingIn, isFalse);
    expect(container.read(registrationDraftProvider).email, 'anna@example.com');
  });

  test('closed registration explains itself on the email', () async {
    repository.account = const IdentifiedAccount(
      ticket: 't',
      exists: false,
      registrationClosed: true,
    );
    await notifier.submitIdentifier();

    expect(read().fieldErrors['email'], testL10n.signInRegistrationClosed);
    expect(read().stage, isA<EmailStage>());
  });

  test('an outage is not blamed on the email', () async {
    repository.identifyFailure = const AuthFailure(
      'Unavailable',
      kind: AuthFailureKind.serviceUnavailable,
    );
    await notifier.submitIdentifier();

    expect(read().errorType, LoginError.serviceUnavailable);
    expect(read().fieldErrors, isEmpty);
  });

  test('a late answer does not reopen a sign-in that was reset', () async {
    repository.identifyGate = Completer<void>();
    final Future<void> pending = notifier.submitIdentifier();
    notifier.startNewSignIn();
    repository.identifyGate!.complete();
    await pending;

    expect(read().stage, isA<EmailStage>());
    expect(repository.sentTickets, isEmpty);
    expect(read().isLoggingIn, isFalse);
  });

  test('a correct code signs in', () async {
    await openCodeStage();
    repository.result = const EmailCodeSignedIn(
      AuthSession(token: 'token', userId: '7'),
    );
    await notifier.submitEmailCode('123456');

    expect(repository.verified.single.code, '123456');
    expect(sessions.opened, <String>['7']);
    expect(read().isLoggingIn, isFalse);
    expect(read().stage, isA<EmailStage>());
    expect(read().email, isEmpty);
  });

  test('a wrong code stays on the code with the message', () async {
    await openCodeStage();
    container.read(pendingInviteCodeProvider.notifier).store('invite');
    repository.verifyFailure = const AuthFailure('That code is wrong.');
    await notifier.submitEmailCode('123456');

    expect(read().stage, isA<CodeStage>());
    expect(read().fieldErrors, <String, String>{'code': 'That code is wrong.'});
    expect(container.read(pendingInviteCodeProvider), 'invite');
  });

  test('a second factor replaces the used code', () async {
    await openCodeStage();
    repository.result = const EmailCodeMfaRequired(
      MfaChallenge(ticket: 'mfa', totp: true, webauthn: false),
    );
    await notifier.submitEmailCode('123456');

    expect(read().mfaChallenge?.ticket, 'mfa');
    expect(read().stage, isA<EmailStage>());
    expect(read().isLoggingIn, isFalse);
  });

  test('sending again stays on the code and says so', () async {
    await openCodeStage(signUp: true);
    await notifier.resendEmailCode();

    final CodeStage stage = read().stage as CodeStage;
    expect(stage.resent, isTrue);
    expect(repository.sentTickets, <String>['ticket-1', 'ticket-1']);
  });

  test('a new address picks a profile before the code', () async {
    repository.signUp = true;
    await notifier.submitIdentifier();
    expect(read().stage, isA<ProfileStage>());

    notifier.confirmSignUpProfile(_profile);
    expect(read().stage, isA<CodeStage>());

    container.read(pendingInviteCodeProvider.notifier).store('invite');
    container.read(pendingRegistrationUrlCodeProvider.notifier).store('reg');
    await notifier.submitEmailCode('123456');

    final VerifiedCode verified = repository.verified.single;
    expect(verified.profile, _profile);
    expect(verified.inviteCode, 'invite');
    expect(verified.registrationUrlCode, 'reg');
    expect(read().stage, isA<PendingApprovalStage>());
    expect(container.read(pendingInviteCodeProvider), isNull);
    expect(container.read(pendingRegistrationUrlCodeProvider), isNull);
  });

  test('a rejected name goes back to the profile', () async {
    await openCodeStage(signUp: true);
    repository.verifyFailure = const AuthFailure(
      'Invalid form body.',
      fieldErrors: <String, String>{'username': 'Taken'},
    );
    await notifier.submitEmailCode('123456');

    expect(read().stage, isA<ProfileStage>());
    expect(read().fieldErrors['username'], 'Taken');
    expect(read().signUpProfile, _profile);

    notifier.confirmSignUpProfile(_profile);
    expect((read().stage as CodeStage).enteredCode, '123456');
    repository.verifyFailure = const AuthFailure(
      'Blocked',
      kind: AuthFailureKind.contentBlocked,
    );
    await notifier.submitEmailCode('123456');

    expect(read().stage, isA<ProfileStage>());
    expect(read().fieldErrors['username'], testL10n.signUpNameNotAllowed);
  });

  test('a different email clears the step but keeps the profile', () async {
    await openCodeStage(signUp: true);
    notifier.backToIdentifierEmail();

    expect(read().stage, isA<EmailStage>());
    expect(read().signUpProfile, _profile);
    expect(read().email, ' anna@example.com ');

    notifier.startNewSignIn();
    expect(read().signUpProfile.displayName, isEmpty);
  });

  test('a name alone creates an account', () async {
    repository.created = const RegistrationSuccess(
      AuthSession(token: 'token', userId: '9'),
    );
    container.read(pendingInviteCodeProvider.notifier).store('invite');
    notifier.continueWithoutEmail();
    expect(read().stage, isA<NameStage>());

    await notifier.submitInstantAccount('Anna');

    expect(repository.instantAccounts.single, (
      displayName: 'Anna',
      inviteCode: 'invite',
      registrationUrlCode: null,
    ));
    expect(sessions.opened, <String>['9']);
    expect(read().email, isEmpty);
    expect(container.read(pendingInviteCodeProvider), isNull);
    expect(read().stage, isA<EmailStage>());
  });

  test('a name account can wait for approval', () async {
    notifier.continueWithoutEmail();
    await notifier.submitInstantAccount('Anna');

    expect(read().stage, isA<PendingApprovalStage>());
  });

  test('only name problems are shown on the name', () async {
    notifier.continueWithoutEmail();
    repository.createFailure = const AuthFailure(
      'Invalid form body.',
      fieldErrors: <String, String>{'global_name': 'Too long'},
    );
    await notifier.submitInstantAccount('Anna');
    expect(read().fieldErrors, <String, String>{'global_name': 'Too long'});

    repository.createFailure = const AuthFailure(
      'Blocked',
      kind: AuthFailureKind.contentBlocked,
    );
    await notifier.submitInstantAccount('Anna');
    expect(read().fieldErrors['global_name'], testL10n.signUpNameNotAllowed);

    repository.createFailure = const AuthFailure('Too many accounts.');
    await notifier.submitInstantAccount('Anna');
    expect(read().fieldErrors, isEmpty);
    expect(read().errorMessage, 'Too many accounts.');
    expect(read().stage, isA<NameStage>());
  });

  group('after an age block', () {
    setUp(() {
      container
          .read(ageBlocksProvider.notifier)
          .blockAfterRemoval(container.read(authInstanceSnapshotProvider));
      notifier.dismissAgeNotice();
    });

    test('existing accounts still sign in', () async {
      await notifier.submitIdentifier();
      expect(read().stage, isA<CodeStage>());
    });

    test('a new address brings the notice back', () async {
      repository.account = const IdentifiedAccount(ticket: 't', exists: false);
      await notifier.submitIdentifier();

      expect(read().ageNoticeDismissed, isFalse);
      expect(repository.sentTickets, isEmpty);
    });

    test('continuing without an email brings the notice back', () {
      notifier.continueWithoutEmail();

      expect(read().ageNoticeDismissed, isFalse);
      expect(read().stage, isA<EmailStage>());
    });
  });

  test('older username suggestions do not replace newer ones', () {
    fakeAsync((FakeAsync async) {
      final Completer<List<String>> slow = Completer<List<String>>();
      repository.suggestionAnswers.addAll(<Future<List<String>>>[
        slow.future,
        Future<List<String>>.value(<String>['new']),
      ]);
      notifier.fetchUsernameSuggestions('An');
      async.elapse(const Duration(seconds: 1));
      notifier.fetchUsernameSuggestions('Anna');
      async.elapse(const Duration(seconds: 1));
      slow.complete(<String>['old']);
      async.flushMicrotasks();

      expect(read().usernameSuggestions, <String>['new']);
    });
  });
}
