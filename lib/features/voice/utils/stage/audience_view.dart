import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_move.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';

void insertStageAudienceAtGroupEnd(
  List<StageAudienceRow?> items,
  StageAudienceRow row,
  int count,
) {
  int index = count;
  if (row.moderator) {
    index = 0;
    for (int position = 0; position < items.length; position++) {
      if (items[position]?.moderator ?? false) {
        index = position + 1;
      }
    }
  }
  while (items.length < index) {
    items.add(null);
  }
  items.insert(index, row);
}

StageAudienceRow stageAudienceRowFromVoiceState(
  VoiceState voiceState, {
  required String connectionId,
  required StageRole role,
  required bool moderator,
}) {
  return StageAudienceRow(
    userId: voiceState.userId,
    connectionId: connectionId,
    role: role,
    moderator: moderator,
    nick: voiceState.member?.nick,
    memberAvatar: voiceState.member?.avatar,
    username: voiceState.member?.user.username,
    globalName: voiceState.member?.user.globalName,
    userAvatar: voiceState.member?.user.avatar,
    avatarColor: voiceState.member?.user.avatarColor,
  );
}

StageAudienceList buildStageAudienceView({
  required StageAudienceList list,
  required List<VoiceState> states,
  required Map<String, StageRoleMove> moves,
  required Iterable<StageAudienceRow> arrivals,
  required StageAudienceRow? self,
  Map<String, bool> moderators = const <String, bool>{},
}) {
  final Map<String, VoiceState> byConnection = <String, VoiceState>{
    for (final VoiceState state in states)
      if (state.connectionId != null) state.connectionId!: state,
  };
  final Set<String> speakerUsers = <String>{};
  final Set<String> speakerConnections = <String>{};
  final Map<String, StageRole> roles = <String, StageRole>{};
  for (final VoiceState state in states) {
    final String? connectionId = state.connectionId;
    if (connectionId == null) {
      continue;
    }
    final StageRole role = resolveOptimisticStageRole(
      state,
      moves[connectionId],
    );
    roles[connectionId] = role;
    if (role == StageRole.speaker) {
      speakerUsers.add(state.userId);
      speakerConnections.add(connectionId);
    }
  }
  for (final StageRoleMove move in moves.values) {
    roles[move.connectionId] = move.role;
    if (move.role == StageRole.speaker) {
      speakerConnections.add(move.connectionId);
    } else {
      speakerConnections.remove(move.connectionId);
    }
  }
  final List<StageAudienceRow?> items = <StageAudienceRow?>[];
  final Set<String> listed = <String>{};
  int dropped = 0;
  for (final StageAudienceRow? row in list.items) {
    if (row == null) {
      items.add(null);
      continue;
    }
    listed.add(row.connectionId);
    if (speakerConnections.contains(row.connectionId) ||
        speakerUsers.contains(row.userId)) {
      dropped++;
      continue;
    }
    final StageRole role = roles[row.connectionId] ?? row.role;
    items.add(role == row.role ? row : row.copyWith(role: role));
  }
  final Set<String> arrivalConnections = <String>{
    for (final StageAudienceRow arrival in arrivals) arrival.connectionId,
  };
  final List<StageAudienceRow> candidates = <StageAudienceRow>[
    ...arrivals,
    for (final StageRoleMove move in moves.values)
      if (move.role != StageRole.speaker &&
          !arrivalConnections.contains(move.connectionId))
        _moveRow(
          move,
          byConnection[move.connectionId],
          moderator: moderators[move.userId] ?? false,
        ),
    if (self != null && !arrivalConnections.contains(self.connectionId)) self,
  ];
  final List<StageAudienceRow> pending = <StageAudienceRow>[];
  for (final StageAudienceRow candidate in candidates) {
    if (listed.contains(candidate.connectionId) ||
        speakerConnections.contains(candidate.connectionId) ||
        speakerUsers.contains(candidate.userId)) {
      continue;
    }
    final StageRole role = roles[candidate.connectionId] ?? candidate.role;
    pending.add(
      role == candidate.role ? candidate : candidate.copyWith(role: role),
    );
    listed.add(candidate.connectionId);
  }
  int count = items.length > list.count - dropped
      ? items.length
      : list.count - dropped;
  for (final StageAudienceRow row in pending) {
    insertStageAudienceAtGroupEnd(items, row, count);
    count++;
  }
  return StageAudienceList(
    guildId: list.guildId,
    channelId: list.channelId,
    count: count,
    items: List<StageAudienceRow?>.unmodifiable(items),
    loaded: list.loaded,
    fresh: list.fresh,
  );
}

StageAudienceRow _moveRow(
  StageRoleMove move,
  VoiceState? state, {
  required bool moderator,
}) {
  if (state != null && state.userId == move.userId) {
    return stageAudienceRowFromVoiceState(
      state,
      connectionId: move.connectionId,
      role: move.role,
      moderator: moderator,
    );
  }
  return StageAudienceRow(
    userId: move.userId,
    connectionId: move.connectionId,
    role: move.role,
    moderator: moderator,
  );
}
