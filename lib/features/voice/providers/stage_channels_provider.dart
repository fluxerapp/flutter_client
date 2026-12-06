import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/core/talker.dart';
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
import 'package:fluxer_app/features/voice/providers/stage_optimistic_roles_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:fluxer_dart/export.dart' show StageInstanceResponse;
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/guild_response.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_channels_provider.g.dart';

const Duration _kStageEndedNoticeDuration = Duration(minutes: 5);
const Duration _kStageClosingHold = Duration(milliseconds: 400);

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
  final Map<String, Timer> _closingTimers = <String, Timer>{};
  final Set<String> _endingInPlace = <String>{};

  @override
  StageChannelsState build(String accountUserId) {
    ref
      ..onDispose(_cancelEndedTimers)
      ..onDispose(_cancelClosingTimers);
    return const StageChannelsState();
  }

  void handleReady({
    required bool supported,
    required List<GuildCreateData> guilds,
  }) {
    _cancelEndedTimers();
    _cancelClosingTimers();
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
        !state.ended.containsKey(channelId) &&
        !state.closing.containsKey(channelId)) {
      return;
    }
    _forgetEndedTimer(channelId);
    _closingTimers.remove(channelId)?.cancel();
    for (final Set<String> channels in _guildChannels.values) {
      channels.remove(channelId);
    }
    state = state.copyWith(
      instances: Map<String, StageInstance>.of(state.instances)
        ..remove(channelId),
      counts: Map<String, StageCounts>.of(state.counts)..remove(channelId),
      ended: Map<String, DateTime>.of(state.ended)..remove(channelId),
      closing: Map<String, StageInstance>.of(state.closing)..remove(channelId),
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
      ended: Map<String, DateTime>.of(state.ended)..remove(instance.channelId),
    );
    ref.read(stageStartDraftStateProvider.notifier).reveal(instance.channelId);
  }

  void deleteInstance({required String id, required String channelId}) {
    final StageInstance? current = state.instances[channelId];
    if (current != null && current.id != id) {
      return;
    }
    _forgetEndedTimer(channelId);
    _endedTimers[channelId] = Timer(_kStageEndedNoticeDuration, () {
      _endedTimers.remove(channelId);
      if (!ref.mounted || !state.ended.containsKey(channelId)) {
        return;
      }
      state = state.copyWith(
        ended: Map<String, DateTime>.of(state.ended)..remove(channelId),
      );
    });
    final bool hold = current != null && !_endingInPlace.contains(channelId);
    if (hold) {
      _closingTimers.remove(channelId)?.cancel();
      _closingTimers[channelId] = Timer(_kStageClosingHold, () {
        _closingTimers.remove(channelId);
        if (!ref.mounted || !state.closing.containsKey(channelId)) {
          return;
        }
        state = state.copyWith(
          closing: Map<String, StageInstance>.of(state.closing)
            ..remove(channelId),
        );
      });
    }
    state = state.copyWith(
      instances: Map<String, StageInstance>.of(state.instances)
        ..remove(channelId),
      ended: <String, DateTime>{...state.ended, channelId: DateTime.now()},
      closing: hold
          ? <String, StageInstance>{...state.closing, channelId: current}
          : null,
    );
  }

  Future<void> refreshInstance(String channelId) async {
    try {
      final StageInstanceResponse response = await ref
          .read(fluxerClientProvider)
          .channels
          .getStageInstance(channelId: channelId);
      if (!ref.mounted || state.instances.containsKey(channelId)) {
        return;
      }
      upsertInstance(
        GatewayStageInstance(
          id: response.id,
          guildId: response.guildId,
          channelId: response.channelId,
          topic: response.topic,
          privacyLevel:
              response.privacyLevel.json ?? StageLimits.guildOnlyPrivacyLevel,
        ),
      );
    } on Object catch (error) {
      if (ApiException.from(error).code != 'UNKNOWN_STAGE_INSTANCE') {
        talker.warning('[Stage] refresh instance failed: $error');
      }
    }
  }

  void setEndingInPlace(String channelId, {required bool ending}) {
    if (ending) {
      _endingInPlace.add(channelId);
    } else {
      _endingInPlace.remove(channelId);
    }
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
    _cancelClosingTimers();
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

  void _cancelClosingTimers() {
    for (final Timer timer in _closingTimers.values) {
      timer.cancel();
    }
    _closingTimers.clear();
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
StageInstance? stageShownInstance(Ref ref, String channelId) => ref.watch(
  stageChannelsProvider(watchAccountUserId(ref)).select(
    (StageChannelsState s) => s.instances[channelId] ?? s.closing[channelId],
  ),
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
        s.ended.containsKey(channelId) && !s.instances.containsKey(channelId),
  ),
);

@riverpod
DateTime? stageEndedAt(Ref ref, String channelId) => ref.watch(
  stageChannelsProvider(watchAccountUserId(ref)).select(
    (StageChannelsState s) =>
        s.instances.containsKey(channelId) ? null : s.ended[channelId],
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
StagePermissions stagePermissions(Ref ref, String channelId) {
  final int? bits = ref.watch(
    channelPermissionCacheProvider(
      watchAccountUserId(ref),
    ).select((ChannelPermissionCaches caches) => caches[channelId]),
  );
  return resolveStagePermissions(bits);
}

@riverpod
VoiceState? stageSelfState(Ref ref, String guildId, String channelId) {
  final String? connectionId = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => s.guildId == guildId && s.channelId == channelId
          ? s.activeConnectionId
          : null,
    ),
  );
  if (connectionId == null) {
    return null;
  }
  final VoiceState? self = ref.watch(
    voiceStateForConnectionProvider(connectionId),
  );
  return self?.channelId == channelId ? self : null;
}

@riverpod
StageRole stageSelfRole(Ref ref, String guildId, String channelId) =>
    watchStageRoleOf(
      ref,
      ref.watch(stageSelfStateProvider(guildId, channelId)),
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
  return switch (role) {
    StageRole.speaker => null,
    StageRole.invited => StageListenerAction.declineInvite,
    StageRole.requesting => StageListenerAction.lowerHand,
    StageRole.audience when !ref.watch(stageLiveProvider(stage.channelId)) =>
      StageListenerAction.none,
    StageRole.audience
        when ref
            .watch(stagePermissionsProvider(stage.channelId))
            .canRequestToSpeak =>
      StageListenerAction.raiseHand,
    StageRole.audience => StageListenerAction.raiseHandDisabled,
  };
}

@riverpod
bool stageSessionCanSpeakOnStage(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return false;
  }
  return ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId)) !=
          StageRole.speaker &&
      ref.watch(stagePermissionsProvider(stage.channelId)).canManageSpeakers;
}

@riverpod
List<StageInstance> stageLiveInstances(Ref ref, String guildId) {
  final Iterable<StageInstance> instances = ref
      .watch(
        stageChannelsProvider(
          watchAccountUserId(ref),
        ).select((StageChannelsState s) => s.instances),
      )
      .values;
  return List<StageInstance>.unmodifiable(
    instances.where((StageInstance instance) => instance.guildId == guildId),
  );
}
