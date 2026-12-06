import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience_arrival.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_move.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_moderators_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_optimistic_roles_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/audience_view.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_audience_provider.g.dart';

const StageAudienceRanges _kDefaultAudienceRanges = <(int, int)>[(0, 99)];
const String _kSelfPendingConnection = 'self';

@Riverpod(keepAlive: true)
class StageAudienceArrivals extends _$StageAudienceArrivals {
  static const Duration _kArrivalTimeout = Duration(milliseconds: 10000);

  final Map<String, Timer> _timers = <String, Timer>{};

  @override
  Map<String, StageAudienceArrival> build(String accountUserId) {
    ref.onDispose(_cancelTimers);
    return const <String, StageAudienceArrival>{};
  }

  void put(StageAudienceArrival arrival) {
    final String connectionId = arrival.row.connectionId;
    _timers.remove(connectionId)?.cancel();
    state = <String, StageAudienceArrival>{...state, connectionId: arrival};
    _timers[connectionId] = Timer(_kArrivalTimeout, () => drop(connectionId));
  }

  void drop(String connectionId) {
    _timers.remove(connectionId)?.cancel();
    if (!ref.mounted || !state.containsKey(connectionId)) {
      return;
    }
    state = Map<String, StageAudienceArrival>.of(state)..remove(connectionId);
  }

  void dropAll(Iterable<String> connectionIds) {
    final Map<String, StageAudienceArrival> next =
        Map<String, StageAudienceArrival>.of(state);
    bool changed = false;
    for (final String connectionId in connectionIds) {
      _timers.remove(connectionId)?.cancel();
      changed = next.remove(connectionId) != null || changed;
    }
    if (changed) {
      state = next;
    }
  }

  void clear() {
    _cancelTimers();
    if (state.isNotEmpty) {
      state = const <String, StageAudienceArrival>{};
    }
  }

  void _cancelTimers() {
    for (final Timer timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
  }
}

@Riverpod(keepAlive: true)
class StageAudience extends _$StageAudience {
  StageSessionChannel? _joined;
  StageAudienceRanges _ranges = _kDefaultAudienceRanges;
  StageSessionChannel? _sent;
  bool _selfPresent = false;

  StageAudienceArrivals get _arrivals =>
      ref.read(stageAudienceArrivalsProvider(accountUserId).notifier);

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
    _selfPresent = false;
    _arrivals.clear();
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

  void reset() {
    if (!ref.mounted) {
      return;
    }
    _joined = null;
    _sent = null;
    _selfPresent = false;
    _ranges = _kDefaultAudienceRanges;
    _arrivals.clear();
    state = null;
  }

  bool isListed(String channelId, String connectionId) {
    final StageAudienceList? list = state;
    return list != null &&
        list.channelId == channelId &&
        list.fresh &&
        list.items.any(
          (StageAudienceRow? row) => row?.connectionId == connectionId,
        );
  }

  void noteVoiceState(VoiceState voiceState, {required bool selfModerator}) {
    final String? connectionId = voiceState.connectionId;
    if (!ref.mounted || connectionId == null) {
      return;
    }
    ref.read(stageOptimisticRolesProvider.notifier).observe(voiceState);
    final StageSessionChannel? joined = _joined;
    final bool inJoined =
        joined != null && voiceState.channelId == joined.channelId;
    final bool self = voiceState.userId == accountUserId;
    if (inJoined && !_selfPresent && self) {
      _selfPresent = true;
      _sent = null;
      _sendSubscription();
    }
    final StageRole role = resolveStageRole(voiceState);
    if (!inJoined || role == StageRole.speaker) {
      _arrivals.drop(connectionId);
      return;
    }
    final StageAudienceList? list = state;
    if (list != null &&
        list.items.any(
          (StageAudienceRow? row) => row?.connectionId == connectionId,
        )) {
      _arrivals.drop(connectionId);
      return;
    }
    _arrivals.put((
      channelId: joined.channelId,
      row: stageAudienceRowFromVoiceState(
        voiceState,
        connectionId: connectionId,
        role: role,
        moderator: self && selfModerator,
      ),
    ));
  }

  void resubscribe(String channelId) {
    final StageAudienceList? list = state;
    if (!ref.mounted ||
        _joined?.channelId != channelId ||
        (list != null && list.loaded && list.fresh)) {
      return;
    }
    _sent = null;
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

  void handleResumed() {
    if (ref.mounted) {
      _sendSubscription();
    }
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
    _selfPresent = false;
    _arrivals.clear();
    state = null;
  }

  void handleGuildDelete(String guildId) {
    if (_joined?.guildId != guildId) {
      return;
    }
    _joined = null;
    _sent = null;
    _selfPresent = false;
    _arrivals.clear();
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
    _arrivals.dropAll(<String>[
      for (final GatewayStageAudienceOp op in event.ops)
        if (op is GatewayStageAudienceSyncOp)
          for (final GatewayStageAudienceRow row in op.items) row.connectionId,
    ]);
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
StageAudienceList? stageAudienceView(Ref ref, String channelId) {
  final StageAudienceList? list = ref.watch(
    stageAudienceListProvider(channelId),
  );
  if (list == null) {
    return null;
  }
  final String accountUserId = watchAccountUserId(ref);
  final List<VoiceState> states = ref.watch(
    stageStoredVoiceStatesProvider(list.guildId, channelId),
  );
  final Map<String, StageRoleMove> moves = <String, StageRoleMove>{
    for (final StageRoleMove move in ref.watch(
      stageRoleMovesInChannelProvider(channelId),
    ))
      move.connectionId: move,
  };
  final bool hidesConnection = ref.watch(
    stageHidesConnectionProvider(channelId),
  );
  final (String? sessionChannelId, String? activeConnectionId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.channelId, s.activeConnectionId),
    ),
  );
  final List<StageAudienceRow> arrivals = <StageAudienceRow>[
    for (final StageAudienceArrival arrival
        in ref.watch(stageAudienceArrivalsProvider(accountUserId)).values)
      if (arrival.channelId == channelId &&
          !(hidesConnection && arrival.row.connectionId == activeConnectionId))
        arrival.row,
  ];
  StageAudienceRow? self;
  if (sessionChannelId == channelId && !hidesConnection) {
    final String connectionId = activeConnectionId ?? _kSelfPendingConnection;
    VoiceState? selfState;
    for (final VoiceState state in states) {
      if (state.connectionId == connectionId) {
        selfState = state;
      }
    }
    final StageRole role = resolveOptimisticStageRole(
      selfState,
      moves[connectionId],
    );
    if (role != StageRole.speaker) {
      final CurrentUserCachedProfile? profile = ref.watch(
        currentUserCachedProfileProvider,
      );
      self = StageAudienceRow(
        userId: accountUserId,
        connectionId: connectionId,
        role: role,
        moderator: ref.watch(stagePermissionsProvider(channelId)).canModerate,
        nick: selfState?.member?.nick,
        memberAvatar: selfState?.member?.avatar,
        username: profile?.username,
        globalName: profile?.globalName,
        userAvatar: profile?.avatar,
        avatarColor: profile?.avatarColor,
      );
    }
  }
  final Set<String> movedUsers = <String>{
    for (final StageRoleMove move in moves.values)
      if (move.role != StageRole.speaker) move.userId,
  };
  return buildStageAudienceView(
    list: list,
    states: states,
    moves: moves,
    arrivals: arrivals,
    self: self,
    moderators: movedUsers.isEmpty
        ? const <String, bool>{}
        : ref
                  .watch(
                    stageModeratorsProvider(
                      list.guildId,
                      channelId,
                      voiceParticipantUserIdsKey(movedUsers),
                    ),
                  )
                  .value ??
              const <String, bool>{},
  );
}
