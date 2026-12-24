import 'dart:async';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/call_lease.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/account_sessions/session_hooks.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/database/account_files.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/talker.dart';

typedef AccountDatabaseOpener = FluxerDatabase Function(String? accountId);

typedef AccountDataRemover = Future<void> Function(String accountId);

final Provider<AccountSessionsController?> accountSessionsProvider =
    Provider<AccountSessionsController?>((Ref ref) => null);

const Duration kPreconnectGrace = Duration(seconds: 30);

class AccountSessionsController extends ChangeNotifier {
  AccountSessionsController({
    required this.device,
    required this.settings,
    required this.hooks,
    required this._loadedLimit,
    this._openDatabase,
    AccountDataRemover? removeAccountData,
    this._afterFrame = _waitForFrame,
  }) : _removeAccountData = removeAccountData ?? deleteAccountDatabase {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    settings.addListener(_onDeviceSettingsChanged);
  }

  final DeviceDatabase device;
  final LocalSettingsStore settings;
  final SessionHooks hooks;
  final int Function() _loadedLimit;
  final AccountDatabaseOpener? _openDatabase;
  final AccountDataRemover _removeAccountData;
  final Future<void> Function() _afterFrame;

  late final CallLease callLease = CallLease(this);

  final List<AccountSession> _sessions = <AccountSession>[];
  AccountSession? _active;
  bool _foreground = true;
  bool _openedFromAccount = false;
  Timer? _preconnectTimer;

  AccountSession get active => _active!;

  bool get openedFromAccount => _openedFromAccount;

  int get loadedLimit => _loadedLimit();

  bool get tabsEnabled => settings.read(LocalSettingKeys.accountTabsEnabled);

  List<AccountSession> get loaded =>
      List<AccountSession>.unmodifiable(_sessions);

  AccountSession? sessionFor(String accountId) {
    for (final AccountSession session in _sessions) {
      if (session.accountId == accountId) {
        return session;
      }
    }
    return null;
  }

  AccountLoadState loadStateOf(String accountId) =>
      sessionFor(accountId)?.loadState ?? AccountLoadState.unloaded;

  AccountSession open(String? accountId, {InstanceConfigSnapshot? instance}) {
    final AccountSession session = _load(
      accountId,
      visibility: SessionVisibility.active,
      instance: instance,
    );
    _show(session);
    return session;
  }

  Future<AccountSession> activate(String accountId, {String? path}) async {
    final AccountSession? current = _active;
    if (current?.accountId == accountId) {
      if (path != null) {
        hooks.openPath(current!, path);
      }
      return current!;
    }
    await device.accountDao.setActiveUserId(accountId);
    final InstanceConfigSnapshot? instance = sessionFor(accountId) == null
        ? await storedInstance(accountId)
        : null;
    final AccountSession session =
        sessionFor(accountId) ??
        _load(
          accountId,
          visibility: SessionVisibility.active,
          instance: instance,
        );
    if (path != null) {
      hooks.openPath(session, path);
    }
    _show(session);
    _enforceLimit();
    return session;
  }

  Future<AccountSession> openSignedIn(String accountId) async {
    final AccountSession? stale = sessionFor(accountId);
    if (stale != null && !identical(stale, _active)) {
      await _dispose(stale);
    }
    return await activate(accountId);
  }

  Future<void> openSignIn({InstanceConfigSnapshot? instance}) async {
    await device.accountDao.setActiveUserId(null);
    final AccountSession session = _load(
      null,
      visibility: SessionVisibility.active,
    );
    if (instance != null) {
      hooks.useInstance(session, instance);
    }
    _show(session);
  }

  Future<void> closeAccount(
    String accountId, {
    required bool remove,
    bool opensNext = false,
    InstanceConfigSnapshot? signInInstance,
  }) async {
    final AccountSession? session = sessionFor(accountId);
    if (session != null && identical(session, _active)) {
      final String? next = opensNext || tabsEnabled
          ? await device.accountDao.getNextValidUserId(except: accountId)
          : null;
      if (next == null) {
        await openSignIn(instance: signInInstance);
      } else {
        await activate(next);
      }
    }
    if (session != null) {
      await callLease.release(session);
      await _dispose(session);
    }
    if (remove) {
      await _removeAccountData(accountId);
    }
    notifyListeners();
  }

  bool canUnload(String accountId) {
    final AccountSession? session = sessionFor(accountId);
    return session != null && !identical(session, _active);
  }

  Future<void> unload(String accountId, {bool trim = true}) async {
    final AccountSession? session = sessionFor(accountId);
    if (session == null || identical(session, _active)) {
      return;
    }
    await hooks.flush(session);
    if (session.disposed || identical(session, _active)) {
      return;
    }
    if (trim) {
      await hooks.trim(session);
      if (session.disposed || identical(session, _active)) {
        return;
      }
    }
    await _dispose(session);
    notifyListeners();
  }

  void preconnect() {
    if (!hooks.suspendsInactive || !_foreground) {
      return;
    }
    final List<AccountSession> waking = _inactive
        .where(
          (AccountSession session) =>
              _visibilityOf(session) == SessionVisibility.suspended,
        )
        .toList();
    for (final AccountSession session in waking) {
      _setVisibility(session, SessionVisibility.warm);
    }
    _preconnectTimer?.cancel();
    if (waking.isEmpty) {
      return;
    }
    _preconnectTimer = Timer(kPreconnectGrace, () {
      waking
          .where((AccountSession session) => !identical(session, _active))
          .forEach(_suspend);
    });
  }

  Future<void> wakeAccounts(Iterable<String> accountIds) async {
    if (!hooks.suspendsInactive || !_foreground) {
      return;
    }
    preconnect();
    for (final String accountId in accountIds) {
      final AccountRow? account = await device.accountDao.getAccount(accountId);
      if (!_foreground || _sessions.length >= loadedLimit) {
        return;
      }
      if (account != null && sessionFor(accountId) == null) {
        _loadStored(account);
        notifyListeners();
      }
    }
  }

  void setForeground({required bool foreground}) {
    if (_foreground == foreground) {
      return;
    }
    _foreground = foreground;
    if (foreground || !hooks.suspendsInactive) {
      return;
    }
    _preconnectTimer?.cancel();
    _inactive.forEach(_suspend);
  }

  void handleMemoryPressure() {
    if (!hooks.suspendsInactive) {
      return;
    }
    for (final AccountSession session in _inactive.toList()) {
      if (!hooks.holdsCall(session)) {
        unawaited(unload(session.accountId!, trim: false));
      }
    }
  }

  Future<void> warmBackgroundAccounts() async {
    if (hooks.suspendsInactive) {
      return;
    }
    for (final AccountRow account in await device.accountDao.getAccounts()) {
      if (_sessions.length >= loadedLimit) {
        return;
      }
      if (account.isValid && sessionFor(account.userId) == null) {
        _loadStored(account);
        notifyListeners();
        await hooks.whenLoaded(sessionFor(account.userId)!);
      }
    }
  }

  void setTabsEnabled({required bool enabled}) {
    settings.write(LocalSettingKeys.accountTabsEnabled, enabled);
    _enforceLimit();
    notifyListeners();
    if (enabled) {
      unawaited(warmBackgroundAccounts());
    }
  }

  void noteCall(AccountSession session, {required bool inCall}) {
    if (inCall == (session.callSince != null)) {
      return;
    }
    session.callSince = inCall ? DateTime.now() : null;
    notifyListeners();
    if (!inCall && !identical(session, _active)) {
      _enforceLimit();
      if (hooks.suspendsInactive && !_foreground) {
        _suspend(session);
      }
    }
  }

  void markLoadState(AccountSession session, AccountLoadState loadState) {
    if (session.loadState == loadState) {
      return;
    }
    session.loadState = loadState;
    notifyListeners();
  }

  Future<void> settleForExit() async {
    await Future.wait<void>(<Future<void>>[
      for (final AccountSession session in _sessions)
        hooks.flush(session).then((_) => session.database.settleForExit()),
    ]);
    await device.settleForExit();
  }

  void _onDeviceSettingsChanged() =>
      _inactive.forEach(hooks.deviceSettingsChanged);

  Iterable<AccountSession> get _inactive =>
      _sessions.where((AccountSession session) => !identical(session, _active));

  Future<InstanceConfigSnapshot?> storedInstance(String accountId) async =>
      InstanceConfigSnapshot.tryParse(
        await device.accountDao.getInstanceSnapshotJson(accountId),
      );

  AccountSession _loadStored(AccountRow account) => _load(
    account.userId,
    visibility: SessionVisibility.warm,
    instance: InstanceConfigSnapshot.tryParse(account.instanceSnapshotJson),
  );

  AccountSession _load(
    String? accountId, {
    required SessionVisibility visibility,
    InstanceConfigSnapshot? instance,
  }) {
    final FluxerDatabase database =
        _openDatabase?.call(accountId) ??
        openAccountDatabase(device, accountId);
    final ShellNavigatorKeys keys = ShellNavigatorKeys();
    late final AccountSession session;
    final ProviderContainer container = ProviderContainer(
      overrides: [
        sessionAccountIdProvider.overrideWithValue(accountId),
        sessionInstanceProvider.overrideWithValue(instance),
        accountSessionsProvider.overrideWithValue(this),
        deviceDatabaseProvider.overrideWithValue(device),
        fluxerDatabaseProvider.overrideWithValue(database),
        localSettingsStoreProvider.overrideWithValue(settings),
        shellNavigatorKeysProvider.overrideWithValue(keys),
        sessionVisibilityProvider.overrideWith(
          () => SessionVisibilityNotifier(visibility),
        ),
      ],
    );
    session = AccountSession(
      accountId: accountId,
      container: container,
      database: database,
      navigatorKeys: keys,
    );
    _sessions.add(session);
    hooks.started(this, session);
    return session;
  }

  void _show(AccountSession session) {
    final AccountSession? previous = _active;
    if (identical(previous, session)) {
      return;
    }
    _preconnectTimer?.cancel();
    if (previous != null) {
      hooks.leaving(previous, session);
      _setVisibility(previous, SessionVisibility.warm);
    }
    ShellNavigatorKeys.current = session.navigatorKeys;
    _active = session;
    _openedFromAccount = previous?.accountId != null;
    session.lastFocusedAt = DateTime.now();
    _setVisibility(session, SessionVisibility.active);
    hooks.entered(session);
    notifyListeners();
    if (previous != null && previous.accountId == null) {
      unawaited(_dispose(previous));
    }
  }

  void _enforceLimit() {
    final List<AccountSession> candidates = _inactive.toList()
      ..sort(
        (AccountSession a, AccountSession b) =>
            a.lastFocusedAt.compareTo(b.lastFocusedAt),
      );
    int excess = _sessions.length - loadedLimit;
    for (final AccountSession session in candidates) {
      if (excess <= 0) {
        return;
      }
      if (session.accountId == null || hooks.holdsCall(session)) {
        continue;
      }
      excess -= 1;
      unawaited(_afterFrame().then((_) => unload(session.accountId!)));
    }
  }

  void _suspend(AccountSession session) {
    if (!session.disposed && !hooks.holdsCall(session)) {
      _setVisibility(session, SessionVisibility.suspended);
    }
  }

  SessionVisibility _visibilityOf(AccountSession session) =>
      session.container.read(sessionVisibilityProvider);

  void _setVisibility(AccountSession session, SessionVisibility visibility) {
    if (session.disposed || _visibilityOf(session) == visibility) {
      return;
    }
    session.container.read(sessionVisibilityProvider.notifier).show(visibility);
  }

  Future<void> _dispose(AccountSession session) async {
    _sessions.remove(session);
    notifyListeners();
    await _afterFrame();
    try {
      await session.dispose();
    } on Object catch (error, stackTrace) {
      talker.error('[Accounts] Could not close a session', error, stackTrace);
    }
  }

  @override
  void dispose() {
    settings.removeListener(_onDeviceSettingsChanged);
    _preconnectTimer?.cancel();
    super.dispose();
  }
}

Future<void> _waitForFrame() => SchedulerBinding.instance.framesEnabled
    ? SchedulerBinding.instance.endOfFrame
    : Future<void>.value();

Future<void> deleteAccountDatabase(String accountId) async {
  final DatabaseFiles files = await resolveDatabaseFiles();
  await DatabaseFiles.delete(files.account(accountId));
}
