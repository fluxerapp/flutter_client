import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/api/session_authorization_header.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/database/device/daos/account_dao.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/account/lifecycle.dart';
import 'package:fluxer_app/core/quick_actions/pending_home_quick_action_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_manager_provider.g.dart';

class AccountManagerState {
  final List<StoredAccount> accounts;
  final bool isSwitchPending;

  const AccountManagerState({
    required this.accounts,
    this.isSwitchPending = false,
  });

  AccountManagerState copyWith({
    List<StoredAccount>? accounts,
    bool? isSwitchPending,
  }) {
    return AccountManagerState(
      accounts: accounts ?? this.accounts,
      isSwitchPending: isSwitchPending ?? this.isSwitchPending,
    );
  }
}

@Riverpod(keepAlive: true)
class AccountManager extends _$AccountManager {
  Future<void>? _pendingSwitch;
  String? _pendingUserId;
  String? _requestedUserId;

  @override
  AccountManagerState build() {
    return const AccountManagerState(accounts: []);
  }

  Future<void> loadAccounts() async {
    final repo = ref.read(authRepositoryProvider);
    final accounts = await repo.getStoredAccounts();
    if (!ref.mounted) {
      return;
    }
    state = state.copyWith(accounts: accounts);
  }

  Future<void> switchToAccount(
    String userId, {
    bool ignoreIfPending = false,
    String? path,
  }) async {
    if (_pendingSwitch != null && ignoreIfPending) {
      return;
    }
    _requestedUserId = userId;
    final AccountDao accounts = ref.read(deviceDatabaseProvider).accountDao;
    final AuthRepository repository = ref.read(authRepositoryProvider);
    final AccountSessionsController? sessions = ref.read(
      accountSessionsProvider,
    );
    for (
      Future<void>? pending = _pendingSwitch;
      pending != null;
      pending = _pendingSwitch
    ) {
      if (_pendingUserId == userId && path == null) {
        return await pending;
      }
      try {
        await pending;
      } on Object {
        talker.debug('[AccountManager] Pending switch ended before $userId');
      }
      if (_requestedUserId != userId) {
        throw const AccountSwitchSupersededFailure();
      }
    }
    final Future<void> pending = _switchTo(
      userId,
      accounts: accounts,
      repository: repository,
      sessions: sessions,
      path: path,
    );
    _pendingSwitch = pending;
    _pendingUserId = userId;
    if (ref.mounted) {
      state = state.copyWith(isSwitchPending: true);
    }
    try {
      await pending;
    } finally {
      _pendingSwitch = null;
      _pendingUserId = null;
      if (ref.mounted) {
        state = state.copyWith(isSwitchPending: false);
      }
    }
  }

  Future<void> _switchTo(
    String userId, {
    required AccountDao accounts,
    required AuthRepository repository,
    required AccountSessionsController? sessions,
    String? path,
  }) async {
    final AccountRow? account = await accounts.getAccount(userId);
    final AuthSession? session = await repository.getSession(userId);
    if (account == null || !account.isValid || session == null) {
      throw const AuthFailure('Session is no longer valid.');
    }
    if (sessions == null) {
      throw StateError('Account sessions are not running');
    }
    if (ref.mounted) {
      ref.read(pendingHomeQuickActionProvider.notifier).clear();
    }
    await sessions.activate(userId, path: path);
  }

  Future<bool> _validateToken(String token, {required String baseUrl}) async {
    try {
      await Dio(
        BaseOptions(
          baseUrl: baseUrl,
          headers: {'Authorization': formatSessionAuthorizationHeader(token)},
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 5),
        ),
      ).get<void>('/users/@me');
      return true;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return false;
      }
      rethrow;
    }
  }

  Future<void> signOut(String userId, {bool keepInstance = false}) async {
    final repo = ref.read(authRepositoryProvider);
    final AccountSessionsController? sessions = ref.read(
      accountSessionsProvider,
    );

    await PushAccountLifecycle.leaveActiveAccount(ref);
    await repo.logout(userId);
    ref.read(syncedPreferencesStoreProvider).reset();
    ref.read(slowmodeTrackerProvider.notifier).reset();
    await loadAccounts();

    if (state.accounts.isEmpty) {
      await _turnOffAppLock();
      if (!keepInstance) {
        ref.read(activeInstanceProvider.notifier).resetToOfficialDefault();
      }
      ref.invalidate(instanceSelectorProvider);
    }

    _endSession();
    await sessions?.closeAccount(
      userId,
      remove: true,
      signInInstance: keepInstance ? ref.read(activeInstanceProvider) : null,
    );
  }

  void _endSession() {
    ref.read(fluxerAuthTokenProvider.notifier).setToken(null);
    ref.read(authStateProvider.notifier).setAuthenticated(value: false);
  }

  Future<bool> expireSessionIfInvalid() async {
    final String? token = ref.read(fluxerAuthTokenProvider);
    final String? issuerBaseUrl = ref
        .read(fluxerAuthTokenProvider.notifier)
        .issuerBaseUrl;
    if (token == null || token.isEmpty || issuerBaseUrl == null) {
      return false;
    }
    bool isValid;
    try {
      isValid = await _validateToken(token, baseUrl: issuerBaseUrl);
    } on Exception {
      return false;
    }
    if (isValid) {
      return false;
    }
    await expireCurrentSession();
    return true;
  }

  Future<void> expireCurrentSession() async {
    final FluxerToast toast = FluxerToast(
      message: ref.read(appLocalizationsProvider).sessionExpiredToast,
    );
    final String? userId = ref.read(currentUserIdProvider);
    if (userId != null && userId.isNotEmpty) {
      await ref.read(deviceDatabaseProvider).accountDao.markInvalid(userId);
    }
    ref.read(syncedPreferencesStoreProvider).reset();
    ref.read(slowmodeTrackerProvider.notifier).reset();
    await loadAccounts();
    final AccountSessionsController? sessions = ref.read(
      accountSessionsProvider,
    );
    final InstanceConfigSnapshot instance = ref.read(activeInstanceProvider);
    final bool wasOpen = isActiveSession(ref);
    _endSession();
    if (sessions == null || userId == null || userId.isEmpty) {
      ref.read(toastProvider.notifier).show(toast);
      return;
    }
    await sessions.closeAccount(
      userId,
      remove: false,
      signInInstance: instance,
    );
    if (wasOpen) {
      sessions.active.container.read(toastProvider.notifier).show(toast);
    }
  }

  Future<void> removeAccount(String userId) async {
    final authRepository = ref.read(authRepositoryProvider);
    final session = await authRepository.getSession(userId);

    if (session != null) {
      try {
        final InstanceConfigSnapshot instance = await authRepository
            .resolveInstanceSnapshotForUser(userId);
        await Dio(
          BaseOptions(
            baseUrl: instance.apiBaseUrl,
            headers: {
              'Authorization': formatSessionAuthorizationHeader(session.token),
            },
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 5),
          ),
        ).post<void>('/auth/logout');
      } on Object catch (e) {
        talker.warning('[AccountManager] Failed to logout stored account: $e');
      }
    }

    await PushAccountLifecycle.forgetStoredAccount(ref, userId);
    await authRepository.removeStoredAccount(userId);
    await ref.read(accountSessionsProvider)?.closeAccount(userId, remove: true);
    if (!ref.mounted) {
      return;
    }
    await loadAccounts();
    if (state.accounts.isEmpty) {
      await _turnOffAppLock();
    }
  }

  Future<void> _turnOffAppLock() async {
    try {
      await ref.read(appLockControllerProvider.notifier).disable();
    } on Object catch (e) {
      talker.warning('[AccountManager] Failed to turn off app lock: $e');
    }
  }
}
