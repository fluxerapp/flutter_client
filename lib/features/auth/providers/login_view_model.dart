import 'dart:async';

import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/browser_sign_in_service.dart';
import 'package:fluxer_app/features/auth/data/passkey_relying_party.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';
import 'package:fluxer_app/features/auth/data/webauthn_service.dart';
import 'package:fluxer_app/features/auth/domain/account_recovery_result.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/email_code_result.dart';
import 'package:fluxer_app/features/auth/domain/enforcement_notice.dart';
import 'package:fluxer_app/features/auth/domain/identified_account.dart';
import 'package:fluxer_app/features/auth/domain/ip_authorization_challenge.dart';
import 'package:fluxer_app/features/auth/domain/login_error.dart';
import 'package:fluxer_app/features/auth/domain/login_result.dart';
import 'package:fluxer_app/features/auth/domain/mfa_challenge.dart';
import 'package:fluxer_app/features/auth/domain/registration_result.dart';
import 'package:fluxer_app/features/auth/domain/sent_email_code.dart';
import 'package:fluxer_app/features/auth/domain/sign_in_stage.dart';
import 'package:fluxer_app/features/auth/domain/sign_up_profile.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_browser_dialog.dart';
import 'package:fluxer_app/features/auth/providers/add_account_instance_guard_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/awaiting_tap_after_sign_in_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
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
  final SignInStage stage;
  final SignUpProfile signUpProfile;
  final bool ageNoticeDismissed;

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
    this.stage = const EmailStage(),
    this.signUpProfile = const SignUpProfile(),
    this.ageNoticeDismissed = false,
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
    SignInStage? stage,
    SignUpProfile? signUpProfile,
    bool? ageNoticeDismissed,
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
      stage: stage ?? this.stage,
      signUpProfile: signUpProfile ?? this.signUpProfile,
      ageNoticeDismissed: ageNoticeDismissed ?? this.ageNoticeDismissed,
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
  int _signInStep = 0;
  RecoveryKit? _pendingRecoveredKit;
  AccountSession? _signedIn;
  ({String login, String recoveryKey})? _recoveryPrefill;

  @override
  LoginViewState build() {
    ref
      ..onDispose(() => _suggestionTimer?.cancel())
      ..listen<bool>(authStateProvider, (_, bool authenticated) {
        if (state.expiredAccount != null) {
          state = state.copyWith(expiredAccount: null);
        }
        if (authenticated) {
          return;
        }
        if (state.stage is! EmailStage) {
          _resetStage();
        }
        if (state.ageNoticeDismissed) {
          state = state.copyWith(ageNoticeDismissed: false);
        }
      });
    return _kInitialLoginViewState;
  }

  void _resetStage({SignUpProfile profile = const SignUpProfile()}) {
    _cancelSuggestions();
    _signInStep++;
    state = state.copyWith(
      stage: const EmailStage(),
      signUpProfile: profile,
      password: '',
      isPasswordVisible: false,
      usernameSuggestions: const [],
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      isLoggingIn: false,
    );
  }

  void startNewSignIn() {
    _cancelSuggestions();
    _signInStep++;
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
      if (!ref.mounted) {
        return;
      }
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
          if (!ref.mounted) {
            return;
          }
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
      if (!ref.mounted) {
        return;
      }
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
      if (!ref.mounted) {
        return;
      }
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
      if (!ref.mounted) {
        return;
      }
      if (isAddingAccount) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      state = error.kind == AuthFailureKind.accountRestricted
          ? _stateAfterAuthFailure(state, error)
          : state.copyWith(ssoError: error.message, isStartingSso: false);
    } on Object catch (e) {
      if (!ref.mounted) {
        return;
      }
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

  void _cancelSuggestions() {
    _suggestionTimer?.cancel();
    _suggestionTimer = null;
  }

  void fetchUsernameSuggestions(String displayName) {
    _cancelSuggestions();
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
    final Timer? request = _suggestionTimer;
    try {
      final suggestions = await ref
          .read(authRepositoryProvider)
          .getUsernameSuggestions(globalName: globalName);
      if (!ref.mounted || !identical(request, _suggestionTimer)) {
        return;
      }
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
      final AuthSession signedIn;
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
      if (!ref.mounted) {
        return;
      }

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
          signedIn = session;
      }
      final bool offersRecoveryKit = ref
          .read(authInstanceRuntimeConfigProvider)
          .usernameSignIn;
      final restored = await _completeLoginSuccess(signedIn);
      if (ref.mounted) {
        state = restored
            ? state.copyWith(showRegister: false, isLoggingIn: false)
            : state.copyWith(
                errorType: LoginError.unableToCreateAccount,
                isLoggingIn: false,
              );
      }
      if (restored && offersRecoveryKit) {
        unawaited(_offerRecoveryKitAfterSignUp(password));
      }
    } on AuthFailure catch (error) {
      if (!ref.mounted) {
        return;
      }
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Register error: $e');
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(
        errorType: LoginError.unableToCreateAccount,
        isLoggingIn: false,
      );
    }
  }

  Future<void> _offerRecoveryKitAfterSignUp(String password) async {
    try {
      await _signedIn?.container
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
          _signedIn?.container
              .read(pendingRecoveryKitProvider.notifier)
              .present(kit);
          if (!ref.mounted) {
            return;
          }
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
      if (!ref.mounted) {
        return;
      }
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Recover account error: $e');
      if (!ref.mounted) {
        return;
      }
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

  Future<void> completeMfa(AuthSession session) async {
    final RecoveryKit? recoveredKit = _pendingRecoveredKit;
    _pendingRecoveredKit = null;
    final bool restored = await _finalizeSavedSession(
      session,
      clearMfaChallenge: true,
    );
    if (recoveredKit != null && restored) {
      _signedIn?.container
          .read(pendingRecoveryKitProvider.notifier)
          .present(recoveredKit);
    }
  }

  Future<void> completeIpAuth(AuthSession session) async {
    await _finalizeSavedSession(session, clearIpAuthChallenge: true);
  }

  Future<bool> _finalizeSavedSession(
    AuthSession session, {
    bool clearMfaChallenge = false,
    bool clearIpAuthChallenge = false,
  }) async {
    if (!await _completeLoginSuccess(session)) {
      return false;
    }
    if (ref.mounted) {
      state = state.copyWith(
        email: '',
        password: '',
        mfaChallenge: clearMfaChallenge ? null : state.mfaChallenge,
        ipAuthChallenge: clearIpAuthChallenge ? null : state.ipAuthChallenge,
        isLoggingIn: false,
      );
    }
    return true;
  }

  void showForgotPasswordScreen() {
    state = state.copyWith(
      showForgotPassword: true,
      showRegister: false,
      forgotPasswordEmailSent: false,
      resetToken: null,
      errorMessage: null,
      errorType: null,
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
      errorType: null,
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
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(forgotPasswordEmailSent: true, isLoggingIn: false);
    } on AuthFailure catch (error) {
      if (!ref.mounted) {
        return;
      }
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Forgot password error: $e');
      if (!ref.mounted) {
        return;
      }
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
          if (!ref.mounted || !restored) {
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
      if (!ref.mounted) {
        return;
      }
      state = _stateAfterAuthFailure(state, error);
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Reset password error: $e');
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(
        errorType: LoginError.unableToResetPassword,
        isLoggingIn: false,
      );
    }
  }

  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  Future<void> submitIdentifier() async {
    final String email = state.email.trim();
    if (state.signInInFlight || email.isEmpty) {
      return;
    }
    if (!_emailRegex.hasMatch(email)) {
      state = state.copyWith(
        errorMessage: null,
        errorType: null,
        fieldErrors: {'email': ref.read(appLocalizationsProvider).emailInvalid},
      );
      return;
    }
    await _runSignInStep('email', (bool Function() isCurrent) async {
      final bool emailCodes = ref
          .read(authInstanceRuntimeConfigProvider)
          .emailCodes;
      final IdentifiedAccount account = await ref
          .read(authRepositoryProvider)
          .identify(email: email);
      if (!isCurrent()) {
        return;
      }
      final IdentifiedStep step = account.nextStep(
        emailCodes: emailCodes,
        hasRegistrationUrlCode:
            ref.read(pendingRegistrationUrlCodeProvider) != null,
      );
      switch (step) {
        case IdentifiedStep.sendCode || IdentifiedStep.createPassword
            when !account.exists && _isAgeBlocked:
          state = state.copyWith(ageNoticeDismissed: false);
        case IdentifiedStep.sendCode:
          await _sendEmailCode(
            email: email,
            ticket: account.ticket,
            isCurrent: isCurrent,
          );
        case IdentifiedStep.password:
          _showPasswordStage(email);
        case IdentifiedStep.createPassword:
          _showPasswordSignUp(email);
        case IdentifiedStep.registrationClosed:
          state = state.copyWith(
            fieldErrors: {
              'email': ref
                  .read(appLocalizationsProvider)
                  .signInRegistrationClosed,
            },
          );
      }
    });
  }

  Future<void> submitEmailCode(String code) async {
    final SignInStage stage = state.stage;
    if (stage is! CodeStage || state.signInInFlight) {
      return;
    }
    state = state.copyWith(
      stage: CodeStage(stage.code, enteredCode: code, resent: stage.resent),
    );
    await _runSignInStep('code', (bool Function() isCurrent) async {
      final EmailCodeResult result = await ref
          .read(authRepositoryProvider)
          .verifyEmailCode(
            sent: stage.code,
            code: code,
            profile: state.signUpProfile,
            inviteCode: ref.read(pendingInviteCodeProvider),
            registrationUrlCode: ref.read(pendingRegistrationUrlCodeProvider),
          );
      if (!ref.mounted) {
        return;
      }
      ref.read(pendingInviteCodeProvider.notifier).consume();
      if (stage.code.signUp) {
        ref.read(pendingRegistrationUrlCodeProvider.notifier).consume();
      }
      switch (result) {
        case EmailCodeSignedIn(:final session):
          await _completeLoginSuccess(session);
        case EmailCodeMfaRequired(:final challenge) when isCurrent():
          state = state.copyWith(
            mfaChallenge: challenge,
            stage: const EmailStage(),
          );
        case EmailCodePendingApproval() when isCurrent():
          state = state.copyWith(stage: const PendingApprovalStage());
        case EmailCodeMfaRequired() || EmailCodePendingApproval():
          return;
      }
    });
  }

  bool get _isAgeBlocked =>
      ref
          .read(ageBlocksProvider.notifier)
          .statusFor(ref.read(authInstanceSnapshotProvider)) !=
      AgeBlockStatus.none;

  void dismissAgeNotice() {
    ref
        .read(ageBlocksProvider.notifier)
        .acknowledgeRemoval(ref.read(authInstanceSnapshotProvider));
    state = state.copyWith(ageNoticeDismissed: true);
  }

  void continueWithoutEmail() {
    if (state.signInInFlight) {
      return;
    }
    if (_isAgeBlocked) {
      state = state.copyWith(ageNoticeDismissed: false);
      return;
    }
    state = state.copyWith(
      stage: const NameStage(),
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
    );
  }

  Future<void> submitInstantAccount(String displayName) async {
    if (state.stage is! NameStage ||
        state.signInInFlight ||
        displayName.trim().isEmpty) {
      return;
    }
    await _runSignInStep('global_name', (bool Function() isCurrent) async {
      final RegistrationResult result = await ref
          .read(authRepositoryProvider)
          .createInstantAccount(
            displayName: displayName,
            inviteCode: ref.read(pendingInviteCodeProvider),
            registrationUrlCode: ref.read(pendingRegistrationUrlCodeProvider),
          );
      if (!ref.mounted) {
        return;
      }
      ref.read(pendingInviteCodeProvider.notifier).consume();
      ref.read(pendingRegistrationUrlCodeProvider.notifier).consume();
      switch (result) {
        case RegistrationSuccess(:final session):
          await _completeLoginSuccess(session);
        case RegistrationPendingApproval():
          if (isCurrent()) {
            state = state.copyWith(stage: const PendingApprovalStage());
          }
      }
    });
  }

  Future<void> resendEmailCode() async {
    final SignInStage stage = state.stage;
    if (stage is! CodeStage || state.signInInFlight) {
      return;
    }
    await _runSignInStep(
      'code',
      (bool Function() isCurrent) => _sendEmailCode(
        email: stage.code.email,
        ticket: stage.code.ticket,
        isCurrent: isCurrent,
      ),
    );
  }

  void confirmSignUpProfile(SignUpProfile profile) {
    final SignInStage stage = state.stage;
    if (stage is! ProfileStage) {
      return;
    }
    _cancelSuggestions();
    state = state.copyWith(
      stage: CodeStage(stage.code, enteredCode: stage.enteredCode),
      signUpProfile: profile,
      usernameSuggestions: const [],
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
    );
  }

  void clearFieldError(String field) {
    if (!state.fieldErrors.containsKey(field) &&
        state.errorMessage == null &&
        state.errorType == null) {
      return;
    }
    state = state.copyWith(
      errorMessage: null,
      errorType: null,
      fieldErrors: Map<String, String>.of(state.fieldErrors)..remove(field),
    );
  }

  void backToIdentifierEmail({SignUpProfile? profile}) {
    if (state.signInInFlight) {
      return;
    }
    _resetStage(profile: profile ?? state.signUpProfile);
  }

  void startOver() {
    backFromForgotPassword();
    backToIdentifierEmail();
  }

  Future<void> _sendEmailCode({
    required String email,
    required String ticket,
    required bool Function() isCurrent,
  }) async {
    final SentEmailCode sent;
    try {
      sent = await ref
          .read(authRepositoryProvider)
          .sendEmailCode(
            email: email,
            ticket: ticket,
            registrationUrlCode: ref.read(pendingRegistrationUrlCodeProvider),
          );
    } on AuthFailure catch (error) {
      if (error.kind != AuthFailureKind.passwordSignInRequired) {
        rethrow;
      }
      if (isCurrent()) {
        _showPasswordStage(email);
      }
      return;
    }
    if (!isCurrent()) {
      return;
    }
    final bool resent = state.stage is CodeStage;
    state = state.copyWith(
      stage: sent.signUp && !resent
          ? ProfileStage(sent)
          : CodeStage(sent, resent: resent),
    );
  }

  void _showPasswordStage(String email) {
    state = state.copyWith(
      stage: PasswordStage(email),
      email: email,
      password: '',
      isPasswordVisible: false,
    );
  }

  void _showPasswordSignUp(String email) {
    if (ref.read(registrationDraftProvider).email != email) {
      ref
          .read(registrationDraftProvider.notifier)
          .update(RegistrationDraft(email: email));
    }
    showRegisterScreen();
  }

  Future<void> _runSignInStep(
    String field,
    Future<void> Function(bool Function() isCurrent) work,
  ) async {
    final int step = ++_signInStep;
    bool isCurrent() => ref.mounted && step == _signInStep;
    state = state.copyWith(
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      isLoggingIn: true,
    );
    try {
      await work(isCurrent);
      if (isCurrent()) {
        state = state.copyWith(isLoggingIn: false);
      }
    } on AuthFailure catch (error) {
      if (isCurrent()) {
        state = _stateAfterSignInStepFailure(field, error);
      }
    } on Exception catch (e) {
      talker.error('[LoginViewModel] Email sign-in error: $e');
      if (isCurrent()) {
        state = state.copyWith(
          errorType: LoginError.unableToSignIn,
          isLoggingIn: false,
        );
      }
    }
  }

  LoginViewState _stateAfterSignInStepFailure(String field, AuthFailure error) {
    final SignInStage stage = state.stage;
    if (stage is CodeStage && stage.code.signUp && _isProfileRejection(error)) {
      return state.copyWith(
        stage: ProfileStage(stage.code, enteredCode: stage.enteredCode),
        fieldErrors: error.fieldErrors.isEmpty
            ? {
                'username': ref
                    .read(appLocalizationsProvider)
                    .signUpNameNotAllowed,
              }
            : error.fieldErrors,
        isLoggingIn: false,
      );
    }
    if (stage is NameStage && error.kind == AuthFailureKind.contentBlocked) {
      return state.copyWith(
        fieldErrors: {
          field: ref.read(appLocalizationsProvider).signUpNameNotAllowed,
        },
        isLoggingIn: false,
      );
    }
    return switch (error.kind) {
      AuthFailureKind.accountRestricted => _stateAfterAuthFailure(
        state,
        error,
      ).copyWith(stage: const EmailStage()),
      AuthFailureKind.accountIdInUse || AuthFailureKind.verificationFailed =>
        _stateAfterAuthFailure(state, error),
      AuthFailureKind.serviceUnavailable => state.copyWith(
        errorType: LoginError.serviceUnavailable,
        isLoggingIn: false,
      ),
      _ when stage is NameStage && !error.fieldErrors.containsKey(field) =>
        state.copyWith(
          errorMessage: error.fieldErrors.values.firstOrNull ?? error.message,
          isLoggingIn: false,
        ),
      _ => state.copyWith(
        fieldErrors: {
          field: error.fieldErrors.values.firstOrNull ?? error.message,
        },
        isLoggingIn: false,
      ),
    };
  }

  static bool _isProfileRejection(AuthFailure error) =>
      error.kind == AuthFailureKind.contentBlocked ||
      error.fieldErrors.containsKey('username') ||
      error.fieldErrors.containsKey('global_name');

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
          if (ref.mounted) {
            state = state.copyWith(email: '', password: '', isLoggingIn: false);
          }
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
      if (!ref.mounted) {
        return false;
      }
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
      if (!ref.mounted) {
        return false;
      }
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
    final AccountSessionsController? sessions = ref.read(
      accountSessionsProvider,
    );
    if (sessions == null) {
      throw StateError('Account sessions are not running');
    }
    try {
      final AccountSession opened = await sessions.openSignedIn(session.userId);
      opened.container.read(awaitingTapAfterSignInProvider.notifier).arm();
      _signedIn = opened;
      if (ref.mounted) {
        ref.read(addAccountInstanceGuardProvider.notifier).release();
        state = state.copyWith(
          email: '',
          stage: const EmailStage(),
          signUpProfile: const SignUpProfile(),
        );
      }
      return true;
    } on Exception catch (error, stackTrace) {
      talker.error('[LoginViewModel] Sign-in failed', error, stackTrace);
      if (!ref.mounted) {
        return false;
      }
      state = state.copyWith(
        errorType: LoginError.unableToSignIn,
        isLoggingIn: false,
      );
      return false;
    }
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
    if (error.kind == AuthFailureKind.accountIdInUse) {
      return current.copyWith(
        errorMessage: ref.read(appLocalizationsProvider).accountIdInUse,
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
      if (!ref.mounted) {
        return;
      }
      if (restored) {
        state = state.copyWith(email: '', password: '', isLoggingIn: false);
      }
    } on BrowserSignInCancelledException {
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(isLoggingIn: false);
    } on Object catch (e) {
      if (!ref.mounted) {
        return;
      }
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

  Future<void> loginWithPasskey() => _runPasskeyLogin(() async {
    final AuthRepository repo = ref.read(authRepositoryProvider);
    final WebAuthnService webauthnService = WebAuthnService(
      ref.read(passkeyAuthenticatorProvider),
    );
    final (options, authResponse) = await withPasskeyRelyingParty(
      apiBaseUrl: ref.read(authFluxerBaseUrlProvider),
      attempt: (rpId) async {
        final options = await repo.getPasskeyLoginOptions(rpId: rpId);
        return (options, await webauthnService.authenticate(options));
      },
    );
    return await repo.loginWithPasskey(
      response: authResponse,
      challenge: options['challenge'] as String,
    );
  });

  Future<void> completePasskeyAutofill({
    required Map<String, dynamic> response,
    required String challenge,
  }) async {
    if (state.signInInFlight) {
      return;
    }
    await _runPasskeyLogin(
      () => ref
          .read(authRepositoryProvider)
          .loginWithPasskey(response: response, challenge: challenge),
    );
  }

  Future<void> _runPasskeyLogin(Future<LoginResult> Function() signIn) async {
    state = state.copyWith(
      errorMessage: null,
      errorType: null,
      fieldErrors: const {},
      isLoggingIn: true,
    );

    try {
      final LoginResult result = await signIn();

      switch (result) {
        case LoginSuccess(:final session):
          final restored = await _completeLoginSuccess(session);
          if (!ref.mounted) {
            return;
          }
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
      if (!ref.mounted) {
        return;
      }
      if (ref.read(addAccountInstanceGuardProvider) != null) {
        ref
            .read(addAccountInstanceGuardProvider.notifier)
            .restoreActiveInstance();
      }
      state = _stateAfterAuthFailure(state, error);
    } on PasskeyAuthCancelledException {
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(isLoggingIn: false);
    } on AuthenticatorException catch (e) {
      if (!ref.mounted) {
        return;
      }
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
      if (!ref.mounted) {
        return;
      }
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
