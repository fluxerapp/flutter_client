import 'dart:async';

import 'package:fluxer_app/core/talker.dart';

class SessionResetScheduler {
  SessionResetScheduler({
    required this._resetSession,
    this._now = DateTime.now,
  });

  static const int kMaxConsecutiveResets = 5;
  static const Duration kBaseCooldown = Duration(seconds: 30);
  static const Duration kHealthyPeriod = Duration(minutes: 15);

  final void Function() _resetSession;
  final DateTime Function() _now;

  Timer? _pendingReset;
  DateTime? _lastResetAt;
  DateTime? _lastFailureAt;
  int _consecutiveResets = 0;
  bool _awaitingNewSession = false;

  void handleSessionStarted() {
    _awaitingNewSession = false;
    _cancelPendingReset();
  }

  void handleFailure() {
    if (_awaitingNewSession) {
      return;
    }
    final DateTime now = _now();
    final DateTime? lastFailureAt = _lastFailureAt;
    _lastFailureAt = now;
    if (_pendingReset != null) {
      return;
    }
    if (lastFailureAt != null &&
        now.difference(lastFailureAt) >= kHealthyPeriod) {
      _consecutiveResets = 0;
    }
    if (_consecutiveResets >= kMaxConsecutiveResets) {
      return;
    }
    final Duration wait = _remainingCooldown(now);
    if (wait > Duration.zero) {
      _pendingReset = Timer(wait, _reset);
      return;
    }
    _reset();
  }

  void dispose() => _cancelPendingReset();

  void _cancelPendingReset() {
    _pendingReset?.cancel();
    _pendingReset = null;
  }

  Duration _remainingCooldown(DateTime now) {
    final DateTime? lastResetAt = _lastResetAt;
    if (lastResetAt == null || _consecutiveResets == 0) {
      return Duration.zero;
    }
    final Duration cooldown = kBaseCooldown * (1 << (_consecutiveResets - 1));
    return cooldown - now.difference(lastResetAt);
  }

  void _reset() {
    _pendingReset = null;
    _lastResetAt = _now();
    _consecutiveResets++;
    _awaitingNewSession = true;
    talker.warning(
      '[Gateway] Invalidating session to resync state '
      '($_consecutiveResets/$kMaxConsecutiveResets)',
    );
    _resetSession();
  }
}
