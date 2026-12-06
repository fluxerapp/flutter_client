import 'dart:async';

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/app/app_startup_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/account/lifecycle.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/auth/data/browser_sign_in_service.dart';
import 'package:fluxer_app/features/auth/data/passkey_relying_party.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';
import 'package:fluxer_app/features/auth/data/webauthn_service.dart';
import 'package:fluxer_app/features/auth/domain/account_recovery_result.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/enforcement_notice.dart';
import 'package:fluxer_app/features/auth/domain/ip_authorization_challenge.dart';
import 'package:fluxer_app/features/auth/domain/login_error.dart';
import 'package:fluxer_app/features/auth/domain/login_result.dart';
import 'package:fluxer_app/features/auth/domain/mfa_challenge.dart';
import 'package:fluxer_app/features/auth/domain/registration_result.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_browser_dialog.dart';
import 'package:fluxer_app/features/auth/providers/add_account_instance_guard_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/awaiting_tap_after_sign_in_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/auth/providers/passkey_error.dart';
import 'package:fluxer_app/features/auth/providers/pending_invite_code_provider.dart';
import 'package:fluxer_app/features/auth/providers/pending_registration_url_code_provider.dart';
import 'package:fluxer_app/features/auth/providers/registration_draft_provider.dart';
import 'package:fluxer_app/features/recovery_kit/domain/recovery_kit.dart';
import 'package:fluxer_app/features/recovery_kit/providers/recovery_kit_providers.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:passkeys/exceptions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_view_model.g.dart';

const Duration _kPostAuthStartupTimeout = Duration(seconds: 20);

class LoginViewState {
  static const _unset = Object();

  final String email;
  final String password;
  final bool isPasswordVisible;
  final String? errorMessage;
  final LoginError? errorType;
  final Map<String, String> fieldErrors;
  final bool isLoggingIn;
  final IpAuthorizationChallenge? ipAuthChallenge;
  final MfaChallenge? mfaChallenge;
  final bool accountRestricted;
  final EnforcementNotice? enforcementNotice;
  final bool showAccountSelector;
  final bool showForgotPassword;
  final bool forgotPasswordEmailSent;
  final String? resetToken;
  final bool showRegister;
  final List<String> usernameSuggestions;
  final bool isStartingSso;
  final String? ssoError;
  final String? pendingApprovalUserId;
  final StoredAccount? expiredAccount;

  const LoginViewState({
    required this.email,
    required this.password,
    required this.isPasswordVisible,
    required this.errorMessage,
    required this.errorType,
    required this.fieldErrors,
    required this.isLoggingIn,
    required this.ipAuthChallenge,
    required this.mfaChallenge,
    required this.accountRestricted,
    required this.enforcementNotice,
    required this.showAccountSelector,
    required this.showForgotPassword,
    required this.forgotPasswordEmailSent,
    required this.resetToken,
    required this.showRegister,
    required this.isStartingSso,
    required this.ssoError,
    required this.pendingApprovalUserId,
    this.usernameSuggestions = const [],
    this.expiredAccount,
  });

  String? get expiredAccountName => switch (expiredAccount) {
    final StoredAccount account when account.matchesSignInLogin(email) =>
      account.identifier,
    _ => null,
  };

  bool get signInInFlight => isLoggingIn || isStartingSso;

  bool get canLogin =>
      !signInInFlight && email.trim().isNotEmpty && password.isNotEmpty;

  LoginViewState copyWith({
    String? email,
    String? password,
    bool? isPasswordVisible,
    Object? errorMessage = _unset,
    Object? errorType = _unset,
    Map<String, String>? fieldErrors,
    bool? isLoggingIn,
    Object? ipAuthChallenge = _unset,
    Object? mfaChallenge = _unset,
    bool? accountRestricted,
    Object? enforcementNotice = _unset,
    bool? showAccountSelector,
    bool? showForgotPassword,
    bool? forgotPasswordEmailSent,
    Object? resetToken = _unset,
    bool? showRegister,
    List<String>? usernameSuggestions,
    bool? isStartingSso,
    Object? ssoError = _unset,
    Object? pendingApprovalUserId = _unset,
    Object? expiredAccount = _unset,
  }) {
    return LoginViewState(
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      errorMessage: errorMessage == _unset
          ? this.errorMessage
          : errorMessage as String?,
      errorType: errorType == _unset
          ? this.errorType
          : errorType as LoginError?,
      fieldErrors: fieldErrors ?? this.fieldErrors,
      isLoggingIn: isLoggingIn ?? this.isLoggingIn,
      ipAuthChallenge: ipAuthChallenge == _unset
          ? this.ipAuthChallenge
          : ipAuthChallenge as IpAuthorizationChallenge?,
      mfaChallenge: mfaChallenge == _unset
          ? this.mfaChallenge
          : mfaChallenge as MfaChallenge?,
      accountRestricted: accountRestricted ?? this.accountRestricted,
      enforcementNotice: enforcementNotice == _unset
          ? this.enforcementNotice
          : enforcementNotice as EnforcementNotice?,
      showAccountSelector: showAccountSelector ?? this.showAccountSelector,
      showForgotPassword: showForgotPassword ?? this.showForgotPassword,
      forgotPasswordEmailSent:
          forgotPasswordEmailSent ?? this.forgotPasswordEmailSent,
      resetToken: resetToken == _unset
          ? this.resetToken
          : resetToken as String?,
      showRegister: showRegister ?? this.showRegister,
      usernameSuggestions: usernameSuggestions ?? this.usernameSuggestions,
      isStartingSso: isStartingSso ?? this.isStartingSso,
      ssoError: ssoError == _unset ? this.ssoError : ssoError as String?,
      pendingApprovalUserId: pendingApprovalUserId == _unset
          ? this.pendingApprovalUserId
          : pendingApprovalUserId as String?,
      expiredAccount: expiredAccount == _unset
          ? this.expiredAccount
          : expiredAccount as StoredAccount?,
    );
  }
}

const LoginViewState _kInitialLoginViewState = LoginViewState(
  email: '',
  password: '',
  isPasswordVisible: false,
  errorMessage: null,
  errorType: null,
  fieldErrors: {},
  isLoggingIn: false,
  ipAuthChallenge: null,
  mfaChallenge: null,
  accountRestricted: false,
  enforcementNotice: null,
  showAccountSelector: true,
  showForgotPassword: false,
  forgotPasswordEmailSent: false,
  resetToken: null,
  showRegister: false,
  isStartingSso: false,
  ssoError: null,
  pendingApprovalUserId: null,
);

@Riverpod(keepAlive: true)
class LoginViewModel extends _$LoginViewModel {
  Timer? _suggestionTimer;
  RecoveryKit? _pendingRecoveredKit;
  ({String login, String recoveryKey})? _recoveryPrefill;

  @override
  LoginViewState build() {
    ref
      ..onDispose(() => _suggestionTimer?.cancel())
      ..listen<bool>(authStateProvider, (_, _) {
        if (state.expiredAccount != null) {
          state = state.copyWith(expiredAccount: null);
        }
      });
    return _kInitialLoginViewState;
  }

  void startNewSignIn() {
    _suggestionTimer?.cancel();
    _pendingRecoveredKit = null;
    _recoveryPrefill = null;
    state = _kInitialLoginViewState.copyWith(showAccountSelector: false);
  }

  void startExpiredSignIn(StoredAccount account) {
    startNewSignIn();
    state = state.copyWith(email: account.signInLogin, expiredAccount: account);
  }

  Future<void> startSsoLogin() async {
    if (state.isStartingSso || state.isLoggingIn) {
      return;
    }
    state = state.copyWith(
      isStartingSso: true,
      ssoError: null,
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
    );
    final bool isAddingAccount =
        ref.read(addAccountInstanceGuardProvider) != null;
    try {
      final SsoStartResponse startResponse = await ref
          .read(authRepositoryProvider)
          .startSso(redirectUri: SsoAuthService.ssoCallbackUrl);
      final Uri callbackUri = await ref
          .read(ssoAuthServiceProvider)
          .authenticate(
            authorizationUrl: startResponse.authorizationUrl,
            accepts: (Uri link) => SsoAuthService.isSsoCallback(
              link,
              authorizationUrl: startResponse.authorizationUrl,
            ),
          );
      final String? code = callbackUri.queryParameters['code'];
      final String? callbackState = callbackUri.queryParameters['state'];
      if (code == null ||
          code.isEmpty ||
          callbackState == null ||
          callbackState.isEmpty) {
        if (isAddingAccount) {
          ref
              .read(addAccountInstanceGuardProvider.notifier)
              .restoreActiveInstance();
        }
        state = state.copyWith(
          errorType: LoginError.ssoFailed,
          isStartingSso: false,
        );
        return;
      }
      final LoginResult result = await ref
          .read(authRepositoryProvider)
          .completeSso(code: code, state: callbackState);
      switch (result) {
        case LoginSuccess(:final session):
          final bool restored = await _completeLoginSuccess(session);
          state = state.copyWith(
            email: restored ? '' : state.email,
            password: restored ? '' : state.password,
            isStartingSso: false,
          );
        case LoginMfaRequired(:final challenge):
          state = state.copyWith(mfaChallenge: challenge, isStartingSso: false);
        case LoginIpAuthRequired(:final challenge):
          state = state.copyWith(
            ipAuthChallenge: challenge,
            isStartingSso: false,
          );
      }
    } on SsoAuthCancelledException {
      if (isAddingAccount) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      state = state.copyWith(
        errorType: LoginError.ssoCancelled,
        isStartingSso: false,
      );
    } on SignInBrowserLaunchException {
      if (isAddingAccount) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      state = state.copyWith(
        ssoError: ref.read(appLocalizationsProvider).signInBrowserOpenFailed,
        isStartingSso: false,
      );
    } on AuthFailure catch (error) {
      if (isAddingAccount) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      state = error.kind == AuthFailureKind.accountRestricted
          ? _stateAfterAuthFailure(state, error)
          : state.copyWith(ssoError: error.message, isStartingSso: false);
    } on Object catch (e) {
      if (isAddingAccount) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      talker.error('[LoginViewModel] SSO error: $e');
      state = state.copyWith(
        errorType: LoginError.ssoFailed,
        isStartingSso: false,
      );
    }
  }

  void updateEmail(String value) {
    state = state.copyWith(
      email: value,
      fieldErrors: state.fieldErrors.containsKey('email')
          ? const {}
          : state.fieldErrors,
    );
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value);
  }

  void togglePassword() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  void clearIpAuthChallenge() {
    state = state.copyWith(ipAuthChallenge: null);
  }

  void clearMfaChallenge() {
    _pendingRecoveredKit = null;
    state = state.copyWith(mfaChallenge: null);
  }

  void clearAccountRestriction() {
    state = state.copyWith(accountRestricted: false, enforcementNotice: null);
  }

  void setError(String message) {
    state = state.copyWith(errorMessage: message, errorType: null);
  }

  void showRegisterScreen() {
    state = state.copyWith(
      showRegister: true,
      showForgotPassword: false,
      forgotPasswordEmailSent: false,
      resetToken: null,
      errorMessage: null,
      fieldErrors: const {},
      pendingApprovalUserId: null,
    );
  }

  void backFromRegister() {
    state = state.copyWith(
      showRegister: false,
      errorMessage: null,
      fieldErrors: const {},
      usernameSuggestions: const [],
    );
  }

  void fetchUsernameSuggestions(String displayName) {
    _suggestionTimer?.cancel();
    final trimmed = displayName.trim();

    if (trimmed.isEmpty) {
      state = state.copyWith(usernameSuggestions: const []);
      return;
    }

    _suggestionTimer = Timer(const Duration(milliseconds: 500), () {
      unawaited(_loadSuggestions(trimmed));
    });
  }

  Future<void> _loadSuggestions(String globalName) async {
    try {
      final suggestions = await ref
          .read(authRepositoryProvider)
          .getUsernameSuggestions(globalName: globalName);
      state = state.copyWith(usernameSuggestions: suggestions);
    } on Exception catch (e) {
      talker.warning('[LoginViewModel] Username suggestions failed: $e');
    }
  }

  Future<void> submitRegister({
    required String? email,
    required String password,
    String? dateOfBirth,
    String? username,
    String? displayName,
  }) async {
    state = state.copyWith(
      isLoggingIn: true,
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      pendingApprovalUserId: null,
    );

    try {
      final String? inviteCode = ref.read(pendingInviteCodeProvider);
      final String? registrationUrlCode = ref.read(
        pendingRegistrationUrlCodeProvider,
      );
      final result = await ref
          .read(authRepositoryProvider)
          .register(
            email: email,
            password: password,
            theme: ref.read(themePreferenceProvider).mode,
            dateOfBirth: dateOfBirth,
            username: username,
            displayName: displayName,
            inviteCode: inviteCode,
            registrationUrlCode: registrationUrlCode,
          );

      ref.read(pendingInviteCodeProvider.notifier).consume();
      ref.read(pendingRegistrationUrlCodeProvider.notifier).consume();
      ref.read(registrationDraftProvider.notifier).clear();

      switch (result) {
        case RegistrationPendingApproval(:final userId):
          state = state.copyWith(
            pendingApprovalUserId: userId,
            isLoggingIn: false,
          );
          return;
        case RegistrationSuccess(:final session):
          ref.read(fluxerAuthTokenProvider.notifier).setToken(session.token);
      }
      final restored = await _restoreAuthenticatedSession();
      if (!restored) {
        state = state.copyWith(
          errorType: LoginError.unableToCreateAccount,
          isLoggingIn: false,
        );
        return;
      }
      state = state.copyWith(showRegister: false, isLoggingIn: false);
      if (ref.read(authInstanceRuntimeConfigProvider).usernameSignIn) {
        unawaited(_offerRecoveryKitAfterSignUp(password));
      }
    } on AuthFailure catch (error) {
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Register error: $e');
      state = state.copyWith(
        errorType: LoginError.unableToCreateAccount,
        isLoggingIn: false,
      );
    }
  }

  Future<void> _offerRecoveryKitAfterSignUp(String password) async {
    try {
      await ref
          .read(pendingRecoveryKitProvider.notifier)
          .createAndPresent(
            reason: RecoveryKitReason.created,
            password: password,
          );
    } on Exception catch (e) {
      talker.warning('[LoginViewModel] Recovery kit after sign-up failed: $e');
    }
  }

  Future<void> submitRecoverAccount({
    required String login,
    required String recoveryKey,
    required String password,
  }) async {
    state = state.copyWith(
      isLoggingIn: true,
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
    );

    try {
      final AccountRecoveryResult result = await ref
          .read(authRepositoryProvider)
          .recoverAccount(
            login: login,
            recoveryKey: recoveryKey,
            password: password,
          );
      final RecoveryKit kit = RecoveryKit(
        recoveryKey: result.recoveryKey,
        createdAt: result.recoveryKitCreatedAt,
        reason: RecoveryKitReason.recovered,
        username: result.username ?? _usernameFromLogin(login),
        discriminator: result.discriminator,
      );
      switch (result.login) {
        case LoginSuccess(:final session):
          final restored = await _completeLoginSuccess(session);
          if (!restored) {
            return;
          }
          ref.read(pendingRecoveryKitProvider.notifier).present(kit);
          state = state.copyWith(
            email: '',
            password: '',
            showForgotPassword: false,
            isLoggingIn: false,
          );
        case LoginMfaRequired(:final challenge):
          _pendingRecoveredKit = kit;
          state = state.copyWith(
            mfaChallenge: challenge,
            showForgotPassword: false,
            isLoggingIn: false,
          );
        case LoginIpAuthRequired():
          state = state.copyWith(isLoggingIn: false);
      }
    } on AuthFailure catch (error) {
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Recover account error: $e');
      state = state.copyWith(
        errorType: LoginError.unableToResetPassword,
        isLoggingIn: false,
      );
    }
  }

  static String _usernameFromLogin(String login) {
    final String trimmed = login.trim();
    final int hashIndex = trimmed.indexOf('#');
    return hashIndex < 0 ? trimmed : trimmed.substring(0, hashIndex);
  }

  Future<void> completeMfa() async {
    await _finalizeSavedSession(clearMfaChallenge: true);
    final RecoveryKit? recoveredKit = _pendingRecoveredKit;
    _pendingRecoveredKit = null;
    if (recoveredKit != null && ref.read(authStateProvider)) {
      ref.read(pendingRecoveryKitProvider.notifier).present(recoveredKit);
    }
  }

  Future<void> completeIpAuth() async {
    await _finalizeSavedSession(clearIpAuthChallenge: true);
  }

  Future<void> _finalizeSavedSession({
    bool clearMfaChallenge = false,
    bool clearIpAuthChallenge = false,
  }) async {
    final session = await ref.read(authRepositoryProvider).getActiveSession();
    if (session != null) {
      ref.read(fluxerAuthTokenProvider.notifier).setToken(session.token);
    }
    final restored = await _restoreAuthenticatedSession();
    if (!restored) {
      state = state.copyWith(
        errorType: LoginError.unableToSignIn,
        isLoggingIn: false,
      );
      return;
    }
    state = state.copyWith(
      email: '',
      password: '',
      mfaChallenge: clearMfaChallenge ? null : state.mfaChallenge,
      ipAuthChallenge: clearIpAuthChallenge ? null : state.ipAuthChallenge,
      isLoggingIn: false,
    );
  }

  void showForgotPasswordScreen() {
    state = state.copyWith(
      showForgotPassword: true,
      showRegister: false,
      forgotPasswordEmailSent: false,
      resetToken: null,
      errorMessage: null,
      fieldErrors: const {},
    );
  }

  void showRecoverAccountScreen({
    required String login,
    required String recoveryKey,
  }) {
    _recoveryPrefill = (login: login, recoveryKey: recoveryKey);
    showForgotPasswordScreen();
  }

  ({String login, String recoveryKey})? takeRecoveryPrefill() {
    final prefill = _recoveryPrefill;
    _recoveryPrefill = null;
    return prefill;
  }

  void backFromForgotPassword() {
    state = state.copyWith(
      showForgotPassword: false,
      forgotPasswordEmailSent: false,
      errorMessage: null,
      fieldErrors: const {},
    );
  }

  void setResetToken(String token) {
    state = state.copyWith(
      resetToken: token,
      showForgotPassword: false,
      showRegister: false,
      forgotPasswordEmailSent: false,
      errorMessage: null,
      fieldErrors: const {},
    );
  }

  void clearResetToken() {
    state = state.copyWith(
      resetToken: null,
      errorMessage: null,
      fieldErrors: const {},
    );
  }

  Future<void> submitForgotPassword(String email) async {
    if (!_emailRegex.hasMatch(email.trim())) {
      state = state.copyWith(
        errorType: LoginError.invalidEmail,
        fieldErrors: const {},
      );
      return;
    }

    state = state.copyWith(
      isLoggingIn: true,
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
    );

    try {
      await ref.read(authRepositoryProvider).forgotPassword(email: email);
      state = state.copyWith(forgotPasswordEmailSent: true, isLoggingIn: false);
    } on AuthFailure catch (error) {
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Forgot password error: $e');
      state = state.copyWith(
        errorType: LoginError.unableToSendResetLink,
        isLoggingIn: false,
      );
    }
  }

  Future<void> submitResetPassword({
    required String token,
    required String password,
  }) async {
    state = state.copyWith(
      isLoggingIn: true,
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
    );

    try {
      final result = await ref
          .read(authRepositoryProvider)
          .resetPassword(token: token, password: password);

      switch (result) {
        case LoginSuccess(:final session):
          final restored = await _completeLoginSuccess(session);
          if (!restored) {
            return;
          }
          state = state.copyWith(
            email: '',
            password: '',
            resetToken: null,
            isLoggingIn: false,
          );
        case LoginMfaRequired(:final challenge):
          state = state.copyWith(
            mfaChallenge: challenge,
            resetToken: null,
            isLoggingIn: false,
          );
        case LoginIpAuthRequired():
          state = state.copyWith(resetToken: null, isLoggingIn: false);
      }
    } on AuthFailure catch (error) {
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Reset password error: $e');
      state = state.copyWith(
        errorType: LoginError.unableToResetPassword,
        isLoggingIn: false,
      );
    }
  }

  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  Future<bool> login() async {
    if (!state.canLogin) {
      return false;
    }

    final bool usernameSignIn = ref
        .read(authInstanceRuntimeConfigProvider)
        .usernameSignIn;
    if (!usernameSignIn && !_emailRegex.hasMatch(state.email.trim())) {
      state = state.copyWith(
        errorType: LoginError.invalidEmail,
        fieldErrors: const {},
      );
      return false;
    }

    state = state.copyWith(
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      isLoggingIn: true,
    );

    try {
      final inviteCode = ref.read(pendingInviteCodeProvider.notifier).consume();
      final result = await ref
          .read(authRepositoryProvider)
          .login(
            email: state.email,
            password: state.password,
            inviteCode: inviteCode,
            usernameSignIn: usernameSignIn,
          );

      switch (result) {
        case LoginSuccess(:final session):
          final restored = await _completeLoginSuccess(session);
          if (!restored) {
            return false;
          }
          state = state.copyWith(email: '', password: '', isLoggingIn: false);
          return true;
        case LoginIpAuthRequired(:final challenge):
          state = state.copyWith(
            ipAuthChallenge: challenge,
            isLoggingIn: false,
          );
          return false;
        case LoginMfaRequired(:final challenge):
          state = state.copyWith(mfaChallenge: challenge, isLoggingIn: false);
          return false;
      }
    } on AuthFailure catch (error) {
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      if (error.kind == AuthFailureKind.invalidCredentials) {
        state = state.copyWith(
          errorType: usernameSignIn
              ? LoginError.invalidUsernameOrPassword
              : LoginError.invalidCredentials,
          fieldErrors: const {},
          isLoggingIn: false,
        );
        return false;
      }
      if (error.kind == AuthFailureKind.serviceUnavailable) {
        state = state.copyWith(
          errorType: LoginError.serviceUnavailable,
          fieldErrors: const {},
          isLoggingIn: false,
        );
        return false;
      }
      state = _stateAfterAuthFailure(state, error);
      return false;
    } on Exception catch (e) {
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      talker.error('[LoginViewModel] Unexpected error: $e');
      state = state.copyWith(
        errorType: LoginError.unableToSignIn,
        isLoggingIn: false,
      );
      return false;
    }
  }

  Future<bool> _completeLoginSuccess(AuthSession session) async {
    if (ref.read(addAccountInstanceGuardProvider) != null) {
      await ref
          .read(instanceSelectorProvider.notifier)
          .commitPendingInstanceForAuth();
    }
    final String? previousUserId = ref.read(currentUserIdProvider);
    if (previousUserId != null &&
        previousUserId != session.userId &&
        ref.read(authStateProvider)) {
      await PushAccountLifecycle.leaveActiveAccount(
        ref,
        mode: LeavePushAccountMode.switchAccount,
      );
    }
    ref.read(fluxerAuthTokenProvider.notifier).setToken(session.token);
    final restored = await _restoreAuthenticatedSession();
    if (!restored) {
      state = state.copyWith(
        errorType: LoginError.unableToSignIn,
        isLoggingIn: false,
      );
    }
    return restored;
  }

  LoginViewState _stateAfterAuthFailure(
    LoginViewState current,
    AuthFailure error,
  ) {
    if (error.kind == AuthFailureKind.accountRestricted) {
      return current.copyWith(
        accountRestricted: true,
        enforcementNotice: error.notice,
        errorMessage: null,
        errorType: null,
        fieldErrors: const {},
        isLoggingIn: false,
        isStartingSso: false,
      );
    }
    if (error.kind == AuthFailureKind.verificationFailed) {
      return current.copyWith(
        errorType: LoginError.verificationFailed,
        errorMessage: null,
        fieldErrors: const {},
        isLoggingIn: false,
      );
    }
    return current.copyWith(
      errorMessage: error.fieldErrors.isEmpty ? error.message : null,
      fieldErrors: error.fieldErrors,
      isLoggingIn: false,
    );
  }

  Future<bool> _restoreAuthenticatedSession() async {
    ref.read(awaitingTapAfterSignInProvider.notifier).arm();
    ref.invalidate(appStartupProvider);
    try {
      await ref
          .read(appStartupProvider.future)
          .timeout(_kPostAuthStartupTimeout);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Post-auth startup failed: $e');
      return false;
    }
    final session = await ref
        .read(fluxerDatabaseProvider)
        .authSessionDao
        .getActiveSession();
    return session != null && session.isValid;
  }

  Future<void> signInWithBrowser() async {
    if (state.signInInFlight) {
      return;
    }
    state = state.copyWith(
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      isLoggingIn: true,
    );
    try {
      final AuthSession session = await ref
          .read(browserSignInServiceProvider)
          .signIn(
            instance: ref.read(authInstanceSnapshotProvider),
            identifier: state.email,
            usernameSignIn: ref
                .read(authInstanceRuntimeConfigProvider)
                .usernameSignIn,
          );
      final bool restored = await _completeLoginSuccess(session);
      if (restored) {
        state = state.copyWith(email: '', password: '', isLoggingIn: false);
      }
    } on BrowserSignInCancelledException {
      state = state.copyWith(isLoggingIn: false);
    } on Object catch (e) {
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      talker.error('[LoginViewModel] Browser sign-in error: $e');
      state = e is AuthFailure
          ? _stateAfterAuthFailure(state, e)
          : state.copyWith(
              errorMessage: e is SignInBrowserLaunchException
                  ? ref.read(appLocalizationsProvider).signInBrowserOpenFailed
                  : ref.read(appLocalizationsProvider).browserSignInFailed,
              errorType: null,
              isLoggingIn: false,
            );
    }
  }

  Future<void> loginWithPasskey() async {
    state = state.copyWith(
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      isLoggingIn: true,
    );

    try {
      final repo = ref.read(authRepositoryProvider);
      final webauthnService = WebAuthnService(
        ref.read(passkeyAuthenticatorProvider),
      );

      final (options, authResponse) = await withPasskeyRelyingParty(
        apiBaseUrl: ref.read(authFluxerBaseUrlProvider),
        attempt: (rpId) async {
          final options = await repo.getPasskeyLoginOptions(rpId: rpId);
          return (options, await webauthnService.authenticate(options));
        },
      );
      final result = await repo.loginWithPasskey(
        response: authResponse,
        challenge: options['challenge'] as String,
      );

      switch (result) {
        case LoginSuccess(:final session):
          final restored = await _completeLoginSuccess(session);
          if (restored) {
            state = state.copyWith(email: '', password: '', isLoggingIn: false);
          }
        case LoginIpAuthRequired(:final challenge):
          state = state.copyWith(
            ipAuthChallenge: challenge,
            isLoggingIn: false,
          );
        case LoginMfaRequired():
          state = state.copyWith(isLoggingIn: false);
      }
    } on AuthFailure catch (error) {
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      state = _stateAfterAuthFailure(state, error);
    } on PasskeyAuthCancelledException {
      state = state.copyWith(isLoggingIn: false);
    } on AuthenticatorException catch (e) {
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      talker.error('[LoginViewModel] Passkey error: $e');
      final (errorType, errorMessage) = mapPasskeyAuthError(e);
      state = state.copyWith(
        errorType: errorType,
        errorMessage: errorMessage,
        isLoggingIn: false,
      );
    } on Object catch (e) {
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      talker.error('[LoginViewModel] Passkey error: $e');
      state = state.copyWith(
        errorType: LoginError.passkeyFailed,
        isLoggingIn: false,
      );
    }
  }
}
