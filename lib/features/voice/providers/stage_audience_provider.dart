import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_channels_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_audience_provider.g.dart';

class _AudienceSubscription {
  const _AudienceSubscription({
    required this.guildId,
    required this.channelId,
    required this.ranges,
  });

  final String guildId;
  final String channelId;
  final StageAudienceRanges ranges;
}

@Riverpod(keepAlive: true)
class StageAudience extends _$StageAudience {
  _AudienceSubscription? _subscription;

  @override
  StageAudienceList? build(String accountUserId) => null;

  void subscribe(String guildId, String channelId, StageAudienceRanges ranges) {
    if (!ref.mounted) {
      return;
    }
    final _AudienceSubscription? current = _subscription;
    if (current != null &&
        current.guildId == guildId &&
        current.channelId == channelId &&
        listEquals(current.ranges, ranges)) {
      return;
    }
    if (current != null &&
        (current.guildId != guildId || current.channelId != channelId)) {
      _send(current.guildId, current.channelId, const <(int, int)>[]);
    }
    final StageAudienceList? list = state;
    if (list == null ||
        list.channelId != channelId ||
        list.guildId != guildId) {
      state = StageAudienceList(
        guildId: guildId,
        channelId: channelId,
        count: 0,
        items: const <StageAudienceEntry?>[],
      );
    }
    _subscription = _AudienceSubscription(
      guildId: guildId,
      channelId: channelId,
      ranges: ranges,
    );
    _send(guildId, channelId, ranges);
  }

  void unsubscribe(String guildId, String channelId) {
    if (!ref.mounted) {
      return;
    }
    final _AudienceSubscription? current = _subscription;
    if (current == null ||
        current.guildId != guildId ||
        current.channelId != channelId) {
      return;
    }
    _subscription = null;
    _send(guildId, channelId, const <(int, int)>[]);
    if (state?.channelId == channelId) {
      state = null;
    }
  }

  void resend() {
    if (!ref.mounted) {
      return;
    }
    final _AudienceSubscription? current = _subscription;
    if (current == null) {
      return;
    }
    state = StageAudienceList(
      guildId: current.guildId,
      channelId: current.channelId,
      count: 0,
      items: const <StageAudienceEntry?>[],
    );
    _send(current.guildId, current.channelId, current.ranges);
  }

  void handleChannelDelete(String channelId) {
    if (_subscription?.channelId == channelId) {
      _subscription = null;
    }
    if (state?.channelId == channelId) {
      state = null;
    }
  }

  void handleGuildDelete(String guildId) {
    if (_subscription?.guildId == guildId) {
      _subscription = null;
    }
    if (state?.guildId == guildId) {
      state = null;
    }
  }

  void apply(StageAudienceListUpdateEvent event) {
    final StageAudienceList? list = state;
    if (list == null ||
        list.channelId != event.channelId ||
        list.guildId != event.guildId) {
      return;
    }
    final List<StageAudienceEntry?> items = List<StageAudienceEntry?>.of(
      list.items,
    );
    void setAt(int index, StageAudienceEntry? entry) {
      while (items.length <= index) {
        items.add(null);
      }
      items[index] = entry;
    }

    for (final GatewayStageAudienceOp op in event.ops) {
      switch (op) {
        case GatewayStageAudienceSyncOp():
          for (int index = op.start; index <= op.end; index++) {
            final int offset = index - op.start;
            setAt(
              index,
              offset < op.items.length ? _toEntry(op.items[offset]) : null,
            );
          }
        case GatewayStageAudienceInsertOp():
          final StageAudienceEntry entry = _toEntry(op.item);
          if (op.index >= items.length) {
            setAt(op.index, entry);
          } else {
            items.insert(op.index, entry);
          }
        case GatewayStageAudienceUpdateOp():
          setAt(op.index, _toEntry(op.item));
        case GatewayStageAudienceDeleteOp():
          if (op.index < items.length) {
            items.removeAt(op.index);
          }
      }
    }
    final int count = event.count < 0 ? 0 : event.count;
    if (items.length > count) {
      items.removeRange(count, items.length);
    }
    state = StageAudienceList(
      guildId: list.guildId,
      channelId: list.channelId,
      count: count,
      items: List<StageAudienceEntry?>.unmodifiable(items),
    );
  }

  StageAudienceEntry _toEntry(GatewayStageAudienceItem item) {
    return StageAudienceEntry(
      userId: item.voiceState.userId,
      voiceState: item.voiceState,
      member: item.member ?? item.voiceState.member,
    );
  }

  void _send(String guildId, String channelId, StageAudienceRanges ranges) {
    if (!ref.read(stageChannelsProvider(readAccountUserId(ref))).supported) {
      return;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (connection.state != GatewayState.connected) {
      return;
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
