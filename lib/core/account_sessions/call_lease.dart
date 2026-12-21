import 'dart:async';

import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';

const Duration kCallHandoverTimeout = Duration(seconds: 5);

typedef CallSwitchConfirmer = Future<bool> Function(AccountSession holder);

class CallLease {
  CallLease(this._sessions);

  final AccountSessionsController _sessions;
  bool _prompting = false;

  AccountSession? otherHolder(String? accountId) {
    for (final AccountSession session in _sessions.loaded) {
      if (session.accountId != accountId &&
          _sessions.hooks.holdsCall(session)) {
        return session;
      }
    }
    return null;
  }

  Future<bool> acquire(
    String? accountId, {
    required CallSwitchConfirmer confirm,
  }) async {
    final AccountSession? holder = otherHolder(accountId);
    if (holder == null) {
      return true;
    }
    if (_sessions.active.accountId != accountId || _prompting) {
      return false;
    }
    _prompting = true;
    try {
      if (!await confirm(holder)) {
        return false;
      }
      return await release(holder);
    } finally {
      _prompting = false;
    }
  }

  Future<bool> release(AccountSession holder) async {
    if (holder.disposed || !_sessions.hooks.holdsCall(holder)) {
      return true;
    }
    await _sessions.hooks
        .leaveCall(holder)
        .timeout(kCallHandoverTimeout, onTimeout: () {});
    return holder.disposed || !_sessions.hooks.holdsCall(holder);
  }
}
