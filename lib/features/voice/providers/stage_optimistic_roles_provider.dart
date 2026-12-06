import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_move.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_optimistic_roles_provider.g.dart';

@Riverpod(keepAlive: true)
class StageOptimisticRoles extends _$StageOptimisticRoles {
  static const Duration _kConfirmTimeout = Duration(milliseconds: 5000);

  final Map<String, Timer> _timers = <String, Timer>{};
  int _lastToken = 0;

  @override
  Map<String, StageRoleMove> build() {
    ref.onDispose(_cancelTimers);
    return const <String, StageRoleMove>{};
  }

  int begin({
    required String channelId,
    required String connectionId,
    required String userId,
    required StageRole role,
  }) {
    final int token = ++_lastToken;
    _timers.remove(connectionId)?.cancel();
    state = <String, StageRoleMove>{
      ...state,
      connectionId: (
        token: token,
        channelId: channelId,
        connectionId: connectionId,
        userId: userId,
        role: role,
      ),
    };
    _timers[connectionId] = Timer(_kConfirmTimeout, () => release(token));
    return token;
  }

  void release(int token) {
    if (!ref.mounted) {
      return;
    }
    for (final StageRoleMove move in state.values.toList()) {
      if (move.token == token) {
        _drop(move.connectionId);
      }
    }
  }

  void settleIfMatched(int token, VoiceState? voiceState) {
    for (final StageRoleMove move in state.values) {
      if (move.token != token) {
        continue;
      }
      if (voiceState?.channelId == move.channelId &&
          resolveStageRole(voiceState) == move.role) {
        _drop(move.connectionId);
      }
      return;
    }
  }

  void observe(VoiceState voiceState) {
    final String? connectionId = voiceState.connectionId;
    if (connectionId == null) {
      return;
    }
    final StageRoleMove? move = state[connectionId];
    if (move == null) {
      return;
    }
    if (voiceState.channelId != move.channelId ||
        resolveStageRole(voiceState) == move.role) {
      _drop(connectionId);
    }
  }

  void reset() {
    _cancelTimers();
    state = const <String, StageRoleMove>{};
  }

  void _drop(String connectionId) {
    _timers.remove(connectionId)?.cancel();
    if (!state.containsKey(connectionId)) {
      return;
    }
    state = Map<String, StageRoleMove>.of(state)..remove(connectionId);
  }

  void _cancelTimers() {
    for (final Timer timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
  }
}

@riverpod
StageRoleMove? stageRoleMove(Ref ref, String connectionId) => ref.watch(
  stageOptimisticRolesProvider.select(
    (Map<String, StageRoleMove> moves) => moves[connectionId],
  ),
);

@riverpod
List<StageRoleMove> stageRoleMovesInChannel(Ref ref, String channelId) {
  final Map<String, StageRoleMove> moves = ref.watch(
    stageOptimisticRolesProvider,
  );
  return List<StageRoleMove>.unmodifiable(<StageRoleMove>[
    for (final StageRoleMove move in moves.values)
      if (move.channelId == channelId) move,
  ]);
}

StageRole watchStageRoleOf(Ref ref, VoiceState? voiceState) {
  final String? connectionId = voiceState?.connectionId;
  return resolveOptimisticStageRole(
    voiceState,
    connectionId == null
        ? null
        : ref.watch(stageRoleMoveProvider(connectionId)),
  );
}
