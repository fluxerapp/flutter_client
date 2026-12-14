import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'member_presence_subscriptions.g.dart';

const int kMemberPresenceSubscriptionMaxSize = 100;
const Duration kMemberPresenceSubscriptionSyncDebounce = Duration(
  milliseconds: 500,
);

typedef MemberPresenceSubscriptionSender =
    void Function(String guildId, List<String> userIds);

class MemberPresenceSubscriptions {
  MemberPresenceSubscriptions({
    required this._send,
    this._syncDebounce = kMemberPresenceSubscriptionSyncDebounce,
  });

  final MemberPresenceSubscriptionSender _send;
  final Duration _syncDebounce;
  final Map<String, Map<String, int>> _holdsByGuild =
      <String, Map<String, int>>{};
  final Set<String> _pendingGuildIds = <String>{};
  Timer? _syncTimer;
  bool _disposed = false;

  @visibleForTesting
  List<String> subscribedUserIds(String guildId) =>
      _sortedUserIds(_holdsByGuild[guildId]);

  void subscribe(String guildId, String userId) {
    if (_disposed || guildId.isEmpty || userId.isEmpty) {
      return;
    }
    final Map<String, int> holds = _holdsByGuild.putIfAbsent(
      guildId,
      () => <String, int>{},
    );
    final int count = holds.remove(userId) ?? 0;
    holds[userId] = count + 1;
    while (holds.length > kMemberPresenceSubscriptionMaxSize) {
      holds.remove(holds.keys.first);
    }
    if (count == 0) {
      _scheduleSync(guildId);
    }
  }

  void unsubscribe(String guildId, String userId) {
    if (_disposed) {
      return;
    }
    final Map<String, int>? holds = _holdsByGuild[guildId];
    final int? count = holds?[userId];
    if (holds == null || count == null) {
      return;
    }
    if (count > 1) {
      holds[userId] = count - 1;
      return;
    }
    holds.remove(userId);
    if (holds.isEmpty) {
      _holdsByGuild.remove(guildId);
    }
    _pendingGuildIds.remove(guildId);
    _send(guildId, _sortedUserIds(_holdsByGuild[guildId]));
  }

  void resendAll() {
    if (_disposed) {
      return;
    }
    _syncTimer?.cancel();
    _syncTimer = null;
    _pendingGuildIds.clear();
    for (final MapEntry<String, Map<String, int>> entry
        in _holdsByGuild.entries) {
      _send(entry.key, _sortedUserIds(entry.value));
    }
  }

  void dispose() {
    _disposed = true;
    _syncTimer?.cancel();
    _syncTimer = null;
    _pendingGuildIds.clear();
    _holdsByGuild.clear();
  }

  void _scheduleSync(String guildId) {
    _pendingGuildIds.add(guildId);
    _syncTimer ??= Timer(_syncDebounce, _flushPending);
  }

  void _flushPending() {
    _syncTimer = null;
    final List<String> guildIds = _pendingGuildIds.toList();
    _pendingGuildIds.clear();
    for (final String guildId in guildIds) {
      _send(guildId, _sortedUserIds(_holdsByGuild[guildId]));
    }
  }

  static List<String> _sortedUserIds(Map<String, int>? holds) =>
      holds == null ? const <String>[] : (holds.keys.toList()..sort());
}

@Riverpod(keepAlive: true)
MemberPresenceSubscriptions memberPresenceSubscriptions(
  Ref ref,
  String accountUserId,
) {
  final MemberPresenceSubscriptions subscriptions = MemberPresenceSubscriptions(
    send: (String guildId, List<String> userIds) {
      if (!ref.read(gatewayHasAuthTokenProvider)) {
        return;
      }
      ref
          .read(gatewayConnectionProvider)
          .sendLazyRequest(
            subscriptions: <String, LazyRequestSubscription>{
              guildId: LazyRequestSubscription(members: userIds),
            },
          );
    },
  );
  ref
    ..listen<bool>(
      gatewayConnectionProvider.select(
        (GatewayConnection connection) =>
            connection.state == GatewayState.connected,
      ),
      (bool? wasConnected, bool connected) {
        if (connected && !(wasConnected ?? false)) {
          subscriptions.resendAll();
        }
      },
    )
    ..onDispose(subscriptions.dispose);
  return subscriptions;
}
