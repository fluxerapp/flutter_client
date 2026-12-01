import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/voice/domain/stage_channels_state.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';
import 'package:fluxer_app/features/voice/domain/stage_listener_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/features/voice/utils/stage/video_limit.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/guild_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_channels_provider.g.dart';

const Duration _kStageEndedNoticeDuration = Duration(minutes: 5);

StageInstance _toInstance(GatewayStageInstance wire, {String? guildId}) {
  return StageInstance(
    id: wire.id,
    guildId: wire.guildId.isNotEmpty ? wire.guildId : (guildId ?? ''),
    channelId: wire.channelId,
    topic: wire.topic,
  );
}

StageCounts _toCounts(GatewayStageCounts wire) {
  return StageCounts(
    listenerCount: wire.listenerCount < 0 ? 0 : wire.listenerCount,
    speakerCount: wire.speakerCount < 0 ? 0 : wire.speakerCount,
    requestCount: wire.requestCount < 0 ? 0 : wire.requestCount,
    videoEnabled: wire.videoEnabled,
  );
}

@Riverpod(keepAlive: true)
class StageChannels extends _$StageChannels {
  final Map<String, Set<String>> _guildChannels = <String, Set<String>>{};
  final Map<String, Timer> _endedTimers = <String, Timer>{};

  @override
  StageChannelsState build(String accountUserId) {
    ref.onDispose(_cancelEndedTimers);
    return const StageChannelsState();
  }

  void handleReady({
    required bool supported,
    required List<GuildCreateData> guilds,
  }) {
    _cancelEndedTimers();
    _guildChannels.clear();
    final Map<String, StageInstance> instances = <String, StageInstance>{};
    final Map<String, StageCounts> counts = <String, StageCounts>{};
    final Map<String, int> maxVideoUsers = <String, int>{};
    for (final GuildCreateData guild in guilds) {
      if (guild.unavailable) {
        continue;
      }
      _ingestGuild(guild, instances, counts, maxVideoUsers);
    }
    state = StageChannelsState(
      supported: supported,
      instances: instances,
      counts: counts,
      maxVideoUsers: maxVideoUsers,
    );
  }

  void handleGuildCreate(GuildCreateData guild) {
    final String guildId = guild.guild.id;
    final Map<String, StageInstance> instances = _withoutGuild(
      state.instances,
      guildId,
    );
    final Map<String, StageCounts> counts = Map<String, StageCounts>.of(
      state.counts,
    );
    for (final String channelId in _guildChannels[guildId] ?? <String>{}) {
      counts.remove(channelId);
    }
    _guildChannels.remove(guildId);
    final Map<String, int> maxVideoUsers = Map<String, int>.of(
      state.maxVideoUsers,
    );
    _ingestGuild(guild, instances, counts, maxVideoUsers);
    state = state.copyWith(
      instances: instances,
      counts: counts,
      maxVideoUsers: maxVideoUsers,
    );
  }

  void handleGuildUpdate(GuildResponse guild) {
    final int? maxVideo = guild.maxStageVideoChannelUsers;
    if (maxVideo == null || state.maxVideoUsers[guild.id] == maxVideo) {
      return;
    }
    state = state.copyWith(
      maxVideoUsers: <String, int>{...state.maxVideoUsers, guild.id: maxVideo},
    );
  }

  void handleGuildDelete(String guildId) {
    final Set<String> channels = _guildChannels.remove(guildId) ?? <String>{};
    final Map<String, StageCounts> counts = Map<String, StageCounts>.of(
      state.counts,
    )..removeWhere((String channelId, _) => channels.contains(channelId));
    state = state.copyWith(
      instances: _withoutGuild(state.instances, guildId),
      counts: counts,
    );
  }

  void handleChannelDelete(String channelId) {
    if (!state.instances.containsKey(channelId) &&
        !state.counts.containsKey(channelId) &&
        !state.ended.contains(channelId)) {
      return;
    }
    _forgetEndedTimer(channelId);
    for (final Set<String> channels in _guildChannels.values) {
      channels.remove(channelId);
    }
    state = state.copyWith(
      instances: Map<String, StageInstance>.of(state.instances)
        ..remove(channelId),
      counts: Map<String, StageCounts>.of(state.counts)..remove(channelId),
      ended: Set<String>.of(state.ended)..remove(channelId),
    );
  }

  void upsertInstance(GatewayStageInstance wire) {
    final StageInstance instance = _toInstance(wire);
    _forgetEndedTimer(instance.channelId);
    _trackChannel(instance.guildId, instance.channelId);
    state = state.copyWith(
      instances: <String, StageInstance>{
        ...state.instances,
        instance.channelId: instance,
      },
      ended: Set<String>.of(state.ended)..remove(instance.channelId),
    );
  }

  void deleteInstance({required String id, required String channelId}) {
    final StageInstance? current = state.instances[channelId];
    if (current != null && current.id != id) {
      return;
    }
    _forgetEndedTimer(channelId);
    _endedTimers[channelId] = Timer(_kStageEndedNoticeDuration, () {
      _endedTimers.remove(channelId);
      if (!ref.mounted || !state.ended.contains(channelId)) {
        return;
      }
      state = state.copyWith(
        ended: Set<String>.of(state.ended)..remove(channelId),
      );
    });
    state = state.copyWith(
      instances: Map<String, StageInstance>.of(state.instances)
        ..remove(channelId),
      ended: <String>{...state.ended, channelId},
    );
  }

  void applyCounts(String guildId, GatewayStageCounts wire) {
    final StageCounts next = _toCounts(wire);
    if (state.counts[wire.channelId] == next) {
      return;
    }
    _trackChannel(guildId, wire.channelId);
    state = state.copyWith(
      counts: <String, StageCounts>{...state.counts, wire.channelId: next},
    );
  }

  void applyPassiveCounts(String guildId, List<GatewayStageCounts> counts) {
    if (counts.isEmpty) {
      return;
    }
    final Map<String, StageCounts> next = Map<String, StageCounts>.of(
      state.counts,
    );
    bool changed = false;
    for (final GatewayStageCounts wire in counts) {
      final StageCounts value = _toCounts(wire);
      if (next[wire.channelId] == value) {
        continue;
      }
      next[wire.channelId] = value;
      _trackChannel(guildId, wire.channelId);
      changed = true;
    }
    if (changed) {
      state = state.copyWith(counts: next);
    }
  }

  void reset() {
    _cancelEndedTimers();
    _guildChannels.clear();
    state = const StageChannelsState();
  }

  void _ingestGuild(
    GuildCreateData guild,
    Map<String, StageInstance> instances,
    Map<String, StageCounts> counts,
    Map<String, int> maxVideoUsers,
  ) {
    final String guildId = guild.guild.id;
    final int? maxVideo = guild.guild.maxStageVideoChannelUsers;
    if (maxVideo != null) {
      maxVideoUsers[guildId] = maxVideo;
    }
    for (final GatewayStageInstance wire
        in guild.stageInstances ?? const <GatewayStageInstance>[]) {
      final StageInstance instance = _toInstance(wire, guildId: guildId);
      instances[instance.channelId] = instance;
      _trackChannel(guildId, instance.channelId);
    }
    for (final GatewayStageCounts wire
        in guild.stageCounts ?? const <GatewayStageCounts>[]) {
      counts[wire.channelId] = _toCounts(wire);
      _trackChannel(guildId, wire.channelId);
    }
  }

  Map<String, StageInstance> _withoutGuild(
    Map<String, StageInstance> instances,
    String guildId,
  ) {
    final Set<String> channels = _guildChannels[guildId] ?? <String>{};
    return Map<String, StageInstance>.of(instances)..removeWhere(
      (String channelId, StageInstance instance) =>
          instance.guildId == guildId || channels.contains(channelId),
    );
  }

  void _trackChannel(String guildId, String channelId) {
    if (guildId.isEmpty) {
      return;
    }
    (_guildChannels[guildId] ??= <String>{}).add(channelId);
  }

  void _forgetEndedTimer(String channelId) {
    _endedTimers.remove(channelId)?.cancel();
  }

  void _cancelEndedTimers() {
    for (final Timer timer in _endedTimers.values) {
      timer.cancel();
    }
    _endedTimers.clear();
  }
}

@riverpod
bool stageChannelsSupported(Ref ref) => ref.watch(
  stageChannelsProvider(
    watchAccountUserId(ref),
  ).select((StageChannelsState s) => s.supported),
);

@riverpod
StageInstance? stageInstance(Ref ref, String channelId) => ref.watch(
  stageChannelsProvider(
    watchAccountUserId(ref),
  ).select((StageChannelsState s) => s.instances[channelId]),
);

@riverpod
bool stageLive(Ref ref, String channelId) => ref.watch(
  stageChannelsProvider(
    watchAccountUserId(ref),
  ).select((StageChannelsState s) => s.instances.containsKey(channelId)),
);

@riverpod
StageCounts stageCounts(Ref ref, String channelId) => ref.watch(
  stageChannelsProvider(
    watchAccountUserId(ref),
  ).select((StageChannelsState s) => s.counts[channelId] ?? StageCounts.empty),
);

@riverpod
bool stageHasEnded(Ref ref, String channelId) => ref.watch(
  stageChannelsProvider(watchAccountUserId(ref)).select(
    (StageChannelsState s) =>
        s.ended.contains(channelId) && !s.instances.containsKey(channelId),
  ),
);

@riverpod
int stageMaxVideoUsers(Ref ref, String guildId) => ref.watch(
  stageChannelsProvider(watchAccountUserId(ref)).select(
    (StageChannelsState s) =>
        s.maxVideoUsers[guildId] ?? StageLimits.defaultMaxVideoUsers,
  ),
);

@riverpod
bool stageGuildEnabled(Ref ref, String guildId) {
  if (!ref.watch(stageChannelsSupportedProvider)) {
    return false;
  }
  final Guild? guild = ref.watch(guildStreamByIdProvider(guildId)).value;
  if (guild == null) {
    return false;
  }
  return hasGuildFeature(guild.features, GuildFeatures.stageChannels) &&
      !hasGuildFeature(guild.features, GuildFeatures.stageChannelsDisabled);
}

@riverpod
bool stageVideoAllowed(Ref ref, String guildId, String channelId) {
  return resolveStageVideoAllowed(
    counts: ref.watch(stageCountsProvider(channelId)),
    maxVideoUsers: ref.watch(stageMaxVideoUsersProvider(guildId)),
  );
}

@riverpod
StagePermissions stagePermissions(Ref ref, String channelId) {
  final int? bits = ref.watch(
    channelPermissionCacheProvider(
      watchAccountUserId(ref),
    ).select((ChannelPermissionCaches caches) => caches[channelId]),
  );
  return resolveStagePermissions(bits);
}

@riverpod
StageRole stageSelfRole(Ref ref, String guildId, String channelId) {
  final String? connectionId = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => s.guildId == guildId && s.channelId == channelId
          ? s.activeConnectionId
          : null,
    ),
  );
  return resolveStageRole(
    connectionId == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(connectionId)),
  );
}

@Riverpod(keepAlive: true)
class StageBarsShown extends _$StageBarsShown {
  @override
  Map<String, int> build() => const <String, int>{};

  void show(String channelId) {
    if (!ref.mounted) {
      return;
    }
    state = <String, int>{...state, channelId: (state[channelId] ?? 0) + 1};
  }

  void hide(String channelId) {
    if (!ref.mounted) {
      return;
    }
    final int shown = (state[channelId] ?? 0) - 1;
    final Map<String, int> next = Map<String, int>.of(state);
    if (shown > 0) {
      next[channelId] = shown;
    } else {
      next.remove(channelId);
    }
    state = next;
  }
}

@riverpod
bool stageBarShown(Ref ref, String channelId) => ref.watch(
  stageBarsShownProvider.select(
    (Map<String, int> shown) => (shown[channelId] ?? 0) > 0,
  ),
);

@riverpod
StageSessionChannel? stageSessionChannel(Ref ref) {
  final (String? guildId, String? channelId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.guildId, s.channelId),
    ),
  );
  if (guildId == null ||
      channelId == null ||
      !ref
          .read(stageChannelIndexProvider(readAccountUserId(ref)))
          .isStage(channelId)) {
    return null;
  }
  return (guildId: guildId, channelId: channelId);
}

@riverpod
StageListenerAction? stageSessionListenerAction(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return null;
  }
  final StageRole role = ref.watch(
    stageSelfRoleProvider(stage.guildId, stage.channelId),
  );
  if (role == StageRole.speaker) {
    return null;
  }
  final StagePermissions permissions = ref.watch(
    stagePermissionsProvider(stage.channelId),
  );
  return switch (role) {
    StageRole.invited => StageListenerAction.acceptInvite,
    StageRole.requesting => StageListenerAction.lowerHand,
    _ when permissions.canManageSpeakers => StageListenerAction.becomeSpeaker,
    _
        when permissions.canRaiseHand &&
            ref.watch(stageLiveProvider(stage.channelId)) =>
      StageListenerAction.raiseHand,
    _ => StageListenerAction.none,
  };
}

@riverpod
bool stageSessionMediaBlocked(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return false;
  }
  if (ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId)) !=
      StageRole.speaker) {
    return true;
  }
  return !ref.watch(stagePermissionsProvider(stage.channelId)).canStream ||
      !ref.watch(stageVideoAllowedProvider(stage.guildId, stage.channelId));
}
