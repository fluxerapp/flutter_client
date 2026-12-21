import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/app_session_hooks.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';

import 'open_test_database.dart';

class FakeAccountSessions extends AccountSessionsController {
  FakeAccountSessions(
    DeviceDatabase device, {
    this.openError,
    this.hold,
    this.openedFromAccount = false,
  }) : super(
         device: device,
         settings: LocalSettingsStore(() => device),
         hooks: AppSessionHooks(),
         loadedLimit: () => 1,
       );

  @override
  final bool openedFromAccount;

  final Exception? openError;
  final Completer<void>? hold;
  final List<(String, String?)> opened = <(String, String?)>[];
  final List<String> signedIn = <String>[];
  final List<(String, bool)> closed = <(String, bool)>[];

  @override
  late final AccountSession active = _session('active');

  AccountSession _session(String accountId) => AccountSession(
    accountId: accountId,
    container: ProviderContainer.test(),
    database: openTestDatabase(),
    navigatorKeys: ShellNavigatorKeys(),
  );

  @override
  Future<AccountSession> activate(String accountId, {String? path}) async {
    opened.add((accountId, path));
    await hold?.future;
    return _session(accountId);
  }

  @override
  Future<AccountSession> openSignedIn(String accountId) async {
    if (openError case final Exception error) {
      throw error;
    }
    signedIn.add(accountId);
    return _session(accountId);
  }

  @override
  Future<void> closeAccount(
    String accountId, {
    required bool remove,
    bool opensNext = false,
    InstanceConfigSnapshot? signInInstance,
  }) async {
    closed.add((accountId, remove));
  }
}
