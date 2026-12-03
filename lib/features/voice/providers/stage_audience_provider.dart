import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_channels_state.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_audience_provider.g.dart';

const StageAudienceRanges _kDefaultAudienceRanges = <(int, int)>[(0, 99)];

@Riverpod(keepAlive: true)
class StageAudience extends _$StageAudience {
  StageSessionChannel? _joined;
  StageAudienceRanges _ranges = _kDefaultAudienceRanges;
  StageSessionChannel? _sent;

  @override
  StageAudienceList? build(String accountUserId) => null;

  StageSessionChannel? get joinedStage => _joined;

  void setJoinedStage(String? guildId, String? channelId) {
    if (!ref.mounted) {
      return;
    }
    final StageSessionChannel? next = guildId != null && channelId != null
        ? (guildId: guildId, channelId: channelId)
        : null;
    final StageSessionChannel? current = _joined;
    if (current == next) {
      return;
    }
    if (current != null && _sent != null) {
      _send(current.guildId, current.channelId, const <(int, int)>[]);
    }
    _joined = next;
    _sent = null;
    _ranges = _kDefaultAudienceRanges;
    state = next == null
        ? null
        : StageAudienceList(
            guildId: next.guildId,
            channelId: next.channelId,
            count:
                ref
                    .read(stageChannelsProvider(accountUserId))
                    .counts[next.channelId]
                    ?.listenerCount ??
                0,
            items: const <StageAudienceRow?>[],
          );
    _sendSubscription();
  }

  void setAudienceRanges(String channelId, StageAudienceRanges ranges) {
    if (!ref.mounted ||
        _joined?.channelId != channelId ||
        listEquals(_ranges, ranges)) {
      return;
    }
    _ranges = ranges;
    _sent = null;
    _sendSubscription();
  }

  void handleReady() {
    if (!ref.mounted) {
      return;
    }
    _sent = null;
    _markStale();
    _sendSubscription();
  }

  void handleGuildCreate(String guildId) {
    if (!ref.mounted || _joined?.guildId != guildId) {
      return;
    }
    _sent = null;
    _markStale();
    _sendSubscription();
  }

  void handleChannelDelete(String channelId) {
    if (_joined?.channelId != channelId) {
      return;
    }
    _joined = null;
    _sent = null;
    state = null;
  }

  void handleGuildDelete(String guildId) {
    if (_joined?.guildId != guildId) {
      return;
    }
    _joined = null;
    _sent = null;
    state = null;
  }

  void apply(StageAudienceListUpdateEvent event) {
    if (_joined?.channelId != event.channelId) {
      return;
    }
    final StageAudienceList? current = state;
    final bool reuse = current != null && current.fresh;
    final List<StageAudienceRow?> items = reuse
        ? List<StageAudienceRow?>.of(current.items)
        : <StageAudienceRow?>[];
    bool changed = !reuse;
    for (final GatewayStageAudienceOp op in event.ops) {
      switch (op) {
        case GatewayStageAudienceSyncOp():
          for (int index = op.start; index <= op.end; index++) {
            final int offset = index - op.start;
            final StageAudienceRow? row = offset < op.items.length
                ? _toRow(op.items[offset])
                : null;
            if (index >= items.length) {
              if (row == null) {
                continue;
              }
              while (items.length <= index) {
                items.add(null);
              }
            }
            if (items[index] != row) {
              items[index] = row;
              changed = true;
            }
          }
      }
    }
    final int count = event.count < 0 ? 0 : event.count;
    if (items.length > count) {
      items.removeRange(count, items.length);
      changed = true;
    }
    if (!changed && current != null && current.count == count) {
      return;
    }
    state = StageAudienceList(
      guildId: event.guildId,
      channelId: event.channelId,
      count: count,
      items: UnmodifiableListView<StageAudienceRow?>(items),
      loaded: true,
      fresh: true,
    );
  }

  void _markStale() {
    final StageAudienceList? list = state;
    if (_joined == null || list == null || !list.fresh) {
      return;
    }
    state = list.copyWith(fresh: false);
  }

  void _sendSubscription() {
    final StageSessionChannel? joined = _joined;
    if (joined == null || _sent != null) {
      return;
    }
    if (_send(joined.guildId, joined.channelId, _ranges)) {
      _sent = joined;
    }
  }

  StageAudienceRow _toRow(GatewayStageAudienceRow row) {
    return StageAudienceRow(
      userId: row.userId,
      connectionId: row.connectionId,
      role: resolveStageRoleFromWire(
        suppress: row.suppress,
        requestToSpeakTimestamp: row.requestToSpeakTimestamp,
      ),
      moderator: row.moderator,
      nick: row.nick,
      memberAvatar: row.avatar,
      username: row.user.username,
      globalName: row.user.globalName,
      userAvatar: row.user.avatar,
      avatarColor: row.user.avatarColor,
    );
  }

  bool _send(String guildId, String channelId, StageAudienceRanges ranges) {
    if (!ref.read(stageChannelsProvider(accountUserId)).supported) {
      return false;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (connection.state != GatewayState.connected) {
      return false;
    }
    connection.sendLazyRequest(
      subscriptions: <String, LazyRequestSubscription>{
        guildId: LazyRequestSubscription(
          stageAudience: <String, List<List<int>>>{
            channelId: <List<int>>[
              for (final (int start, int end) in ranges) <int>[start, end],
            ],
          },
        ),
      },
    );
    return true;
  }
}

@riverpod
StageAudienceList? stageAudienceList(Ref ref, String channelId) => ref.watch(
  stageAudienceProvider(watchAccountUserId(ref)).select(
    (StageAudienceList? list) => list?.channelId == channelId ? list : null,
  ),
);

@riverpod
void stageWatchSubscription(Ref ref, String guildId, String channelId) {
  GatewayConnection? watchedConnection;

  void send(GatewayConnection connection, List<String> channelIds) {
    connection.sendLazyRequest(
      subscriptions: <String, LazyRequestSubscription>{
        guildId: LazyRequestSubscription(stageWatch: channelIds),
      },
    );
  }

  void sync() {
    if (!ref.mounted) {
      return;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (connection.state != GatewayState.connected ||
        !ref.read(stageChannelsProvider(readAccountUserId(ref))).supported) {
      watchedConnection = null;
      return;
    }
    send(connection, <String>[channelId]);
    watchedConnection = connection;
  }

  ref
    ..listen<bool>(
      gatewayConnectionProvider.select(
        (GatewayConnection c) => c.state == GatewayState.connected,
      ),
      (_, _) => scheduleMicrotask(sync),
    )
    ..listen<bool>(
      stageChannelsProvider(
        readAccountUserId(ref),
      ).select((StageChannelsState s) => s.supported),
      (_, _) => scheduleMicrotask(sync),
    )
    ..listen<int>(
      gatewayFullRecoveryProvider,
      (_, _) => scheduleMicrotask(sync),
    )
    ..onDispose(() {
      final GatewayConnection? connection = watchedConnection;
      if (connection != null && connection.state == GatewayState.connected) {
        send(connection, const <String>[]);
      }
    });
  scheduleMicrotask(sync);
}
