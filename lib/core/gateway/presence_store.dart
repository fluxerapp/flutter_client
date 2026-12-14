import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;

typedef PresenceUpdateRecord = ({
  String userId,
  String status,
  String? customStatus,
  bool mobile,
});

@immutable
class UserPresence {
  const UserPresence({
    required this.status,
    this.customStatus,
    this.mobile = false,
  });

  UserPresence.fromRecord(PresenceUpdateRecord record)
    : status = record.status,
      customStatus = record.customStatus,
      mobile = record.mobile;

  final String status;
  final String? customStatus;
  final bool mobile;

  bool get isEmpty => status == 'offline' && customStatus == null && !mobile;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserPresence &&
          other.status == status &&
          other.customStatus == customStatus &&
          other.mobile == mobile;

  @override
  int get hashCode => Object.hash(status, customStatus, mobile);
}

const Duration kTransientPresenceTtl = Duration(minutes: 5);

typedef TransientPresenceRecord = ({String userId, String status});

bool _isOfflineStatus(String status) =>
    status == 'offline' || status == 'invisible';

class PresenceStore {
  final Map<String, UserPresence> _byUserId = <String, UserPresence>{};
  final Map<String, ({String status, DateTime expiresAt})> _transientByUserId =
      <String, ({String status, DateTime expiresAt})>{};
  final Map<String, Set<VoidCallback>> _listeners =
      <String, Set<VoidCallback>>{};
  Timer? _transientExpiryTimer;

  UserPresence? operator [](String userId) {
    final UserPresence? stored = _byUserId[userId];
    if (stored != null && !_isOfflineStatus(stored.status)) {
      return stored;
    }
    final String? transientStatus = _transientByUserId[userId]?.status;
    if (transientStatus == null || _isOfflineStatus(transientStatus)) {
      return stored;
    }
    return UserPresence(
      status: transientStatus,
      customStatus: stored?.customStatus,
    );
  }

  void applyTransient(Iterable<TransientPresenceRecord> records) {
    final DateTime expiresAt = clock.now().add(kTransientPresenceTtl);
    final Set<String> changed = <String>{};
    for (final TransientPresenceRecord record in records) {
      final UserPresence? before = this[record.userId];
      _transientByUserId
        ..remove(record.userId)
        ..[record.userId] = (status: record.status, expiresAt: expiresAt);
      if (this[record.userId] != before) {
        changed.add(record.userId);
      }
    }
    _scheduleTransientExpiry();
    _notify(changed);
  }

  void _scheduleTransientExpiry() {
    if (_transientExpiryTimer != null || _transientByUserId.isEmpty) {
      return;
    }
    final Duration delay = _transientByUserId.values.first.expiresAt.difference(
      clock.now(),
    );
    _transientExpiryTimer = Timer(
      delay.isNegative ? Duration.zero : delay,
      _expireTransient,
    );
  }

  void _expireTransient() {
    _transientExpiryTimer = null;
    final DateTime now = clock.now();
    final Set<String> changed = <String>{};
    while (_transientByUserId.isNotEmpty) {
      final MapEntry<String, ({String status, DateTime expiresAt})> oldest =
          _transientByUserId.entries.first;
      if (oldest.value.expiresAt.isAfter(now)) {
        break;
      }
      final UserPresence? before = this[oldest.key];
      _transientByUserId.remove(oldest.key);
      if (this[oldest.key] != before) {
        changed.add(oldest.key);
      }
    }
    _scheduleTransientExpiry();
    _notify(changed);
  }

  void set(
    String userId, {
    required String status,
    String? customStatus,
    bool mobile = false,
  }) => applyAll(<PresenceUpdateRecord>[
    (
      userId: userId,
      status: status,
      customStatus: customStatus,
      mobile: mobile,
    ),
  ]);

  void applyAll(Iterable<PresenceUpdateRecord> records) {
    final Set<String> changed = <String>{};
    for (final PresenceUpdateRecord record in records) {
      final UserPresence next = UserPresence.fromRecord(record);
      final UserPresence? before = this[record.userId];
      _transientByUserId.remove(record.userId);
      if (next.isEmpty) {
        _byUserId.remove(record.userId);
      } else {
        _byUserId[record.userId] = next;
      }
      if (this[record.userId] != before) {
        changed.add(record.userId);
      }
    }
    _notify(changed);
  }

  void replaceAll(Iterable<PresenceUpdateRecord> records) {
    final Set<String> transientUserIds = _transientByUserId.keys.toSet();
    _transientByUserId.clear();
    _transientExpiryTimer?.cancel();
    _transientExpiryTimer = null;
    final Map<String, UserPresence> next = <String, UserPresence>{};
    for (final PresenceUpdateRecord record in records) {
      final UserPresence presence = UserPresence.fromRecord(record);
      if (presence.isEmpty) {
        next.remove(record.userId);
      } else {
        next[record.userId] = presence;
      }
    }
    final Set<String> changed = <String>{
      for (final MapEntry<String, UserPresence> entry in next.entries)
        if (_byUserId[entry.key] != entry.value) entry.key,
      for (final String userId in _byUserId.keys)
        if (!next.containsKey(userId)) userId,
      ...transientUserIds,
    };
    _byUserId
      ..clear()
      ..addAll(next);
    _notify(changed);
  }

  VoidCallback listen(String userId, VoidCallback listener) {
    final Set<VoidCallback> listeners = _listeners.putIfAbsent(
      userId,
      () => <VoidCallback>{},
    )..add(listener);
    return () {
      listeners.remove(listener);
      if (listeners.isEmpty && identical(_listeners[userId], listeners)) {
        _listeners.remove(userId);
      }
    };
  }

  void _notify(Set<String> changed) {
    for (final String userId in changed) {
      final Set<VoidCallback>? listeners = _listeners[userId];
      if (listeners == null) {
        continue;
      }
      for (final VoidCallback listener in List<VoidCallback>.of(listeners)) {
        listener();
      }
    }
  }
}

final Expando<PresenceStore> _storesByDatabase = Expando<PresenceStore>(
  'presence',
);

PresenceStore presenceStoreFor(db.FluxerDatabase database) =>
    _storesByDatabase[database] ??= PresenceStore();
