import 'dart:async';

import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_sync_provider.g.dart';

const Duration kMemberListSyncSettleDelay = Duration(seconds: 3);

const LazyRequestSubscription kGuildSyncSubscription = LazyRequestSubscription(
  active: true,
  sync: true,
  threads: true,
);

const LazyRequestSubscription kGuildPassiveSubscription =
    LazyRequestSubscription(active: false, sync: false, threads: false);

@Riverpod(keepAlive: true)
class GuildSync extends _$GuildSync {
  @override
  Set<String> build(String accountUserId) {
    ref.listen<SessionVisibility>(sessionVisibilityProvider, (
      SessionVisibility? previous,
      SessionVisibility next,
    ) {
      if (next == SessionVisibility.active) {
        _resumeOpenGuild();
      } else if (previous == SessionVisibility.active) {
        _goPassive();
      }
    });
    return {};
  }

  void _goPassive() {
    final Set<String> synced = state;
    _pendingGuildId = null;
    if (synced.isEmpty) {
      return;
    }
    state = {};
    ref
        .read(gatewayConnectionProvider)
        .sendLazyRequest(
          subscriptions: <String, LazyRequestSubscription>{
            for (final String guildId in synced)
              guildId: kGuildPassiveSubscription,
          },
        );
  }

  void _resumeOpenGuild() {
    final String? guildId = ref.read(activeGuildIdProvider);
    if (guildId != null) {
      syncIfNeeded(guildId, force: true);
    }
    final String? sideGuildId = ref.read(chatPanesProvider).sideGuildId;
    if (sideGuildId != null && sideGuildId != guildId) {
      syncIfNeeded(sideGuildId, force: true);
    }
  }

  final Set<String> _ownMemberSyncRequested = <String>{};
  String? _pendingGuildId;

  void syncIfNeeded(String guildId, {bool force = false}) {
    if (!force && state.contains(guildId)) {
      return;
    }

    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (connection.state != GatewayState.connected) {
      _pendingGuildId = guildId;
      return;
    }

    try {
      connection.sendLazyRequest(
        subscriptions: {guildId: kGuildSyncSubscription},
      );
      state = {...state, guildId};
      if (_pendingGuildId == guildId) {
        _pendingGuildId = null;
      }
      prefetchGuildRoles(ref, guildId);
    } on Object catch (e) {
      talker.warning('[GuildSync] Failed to sync guild $guildId: $e');
    }
  }

  void flushPending() {
    final String? guildId = _pendingGuildId;
    if (guildId != null) {
      syncIfNeeded(guildId, force: true);
    }
  }

  void requestOwnMemberSync(String guildId) {
    if (!_ownMemberSyncRequested.add(guildId)) {
      return;
    }
    syncIfNeeded(guildId, force: true);
  }

  void ownMemberPresent(String guildId) {
    _ownMemberSyncRequested.remove(guildId);
  }

  Future<void> backfillMembersIfSparse(String guildId) async {
    await Future<void>.delayed(kMemberListSyncSettleDelay);
    try {
      await ref.read(memberRepositoryProvider).backfillMembersIfSparse(guildId);
    } on Object catch (e) {
      talker.warning(
        '[GuildSync] REST member backfill failed for $guildId: $e',
      );
    }
  }

  void forget(String guildId) {
    _ownMemberSyncRequested.remove(guildId);
    if (_pendingGuildId == guildId) {
      _pendingGuildId = null;
    }
    if (!state.contains(guildId)) {
      return;
    }
    state = <String>{...state}..remove(guildId);
  }

  void clearAll() {
    _ownMemberSyncRequested.clear();
    if (state.isEmpty) {
      return;
    }
    state = {};
  }
}
