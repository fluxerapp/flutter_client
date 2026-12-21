import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/gateway/stage_channel_index.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/providers/instance/image_hosts_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_guild_line.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_provider.g.dart';

bool _canViewChannel(Ref ref, String channelId) {
  final int? bits = ref.watch(
    channelPermissionCacheProvider(
      watchAccountUserId(ref),
    ).select((ChannelPermissionCaches caches) => caches[channelId]),
  );
  return bits == null || hasPermission(bits, PermissionBits.viewChannel);
}

Map<String, List<VoiceState>> _regularVoiceByUser(
  Ref ref,
  List<VoiceState> voiceStates,
  String guildId,
) {
  final StageChannelIndex stageIndex = ref.read(
    stageChannelIndexProvider(readAccountUserId(ref)),
  );
  final Map<String, bool> visible = <String, bool>{};
  final Map<String, List<VoiceState>> byUser = <String, List<VoiceState>>{};
  for (final VoiceState vs in voiceStates) {
    final String? channelId = vs.channelId;
    if (vs.guildId != guildId ||
        channelId == null ||
        stageIndex.isStage(channelId) ||
        !visible.putIfAbsent(
          channelId,
          () => _canViewChannel(ref, channelId),
        )) {
      continue;
    }
    byUser.putIfAbsent(vs.userId, () => <VoiceState>[]).add(vs);
  }
  return byUser;
}

enum VoiceActivityType { none, voice, screenshare, video, stage }

class VoiceParticipantRow {
  const VoiceParticipantRow({
    required this.isScreenshare,
    required this.avatarUrls,
  });

  final bool isScreenshare;
  final List<String> avatarUrls;
}

@riverpod
List<StageGuildLine> guildStageLines(Ref ref, String guildId) {
  final List<StageInstance> instances = ref.watch(
    stageLiveInstancesProvider(guildId),
  );
  if (instances.isEmpty) {
    return const <StageGuildLine>[];
  }
  final List<({int position, StageGuildLine line})> lines =
      <({int position, StageGuildLine line})>[];
  for (final StageInstance instance in instances) {
    final String channelId = instance.channelId;
    final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
    if (channel == null ||
        !channel.type.isStage ||
        !_canViewChannel(ref, channelId)) {
      continue;
    }
    final String topic = instance.topic.trim();
    lines.add((
      position: channel.position,
      line: (
        channelId: channelId,
        title: topic.isEmpty ? channel.name : topic,
        speakers: ref.watch(stageSpeakersProvider(guildId, channelId)),
        listenerCount: ref.watch(
          stageHeldListenersProvider(
            channelId,
            ref.watch(stageListenerCountProvider(channelId)),
          ),
        ),
      ),
    ));
  }
  lines.sort((a, b) => a.position.compareTo(b.position));
  return List<StageGuildLine>.unmodifiable(<StageGuildLine>[
    for (final ({int position, StageGuildLine line}) entry in lines) entry.line,
  ]);
}

@riverpod
VoiceActivityType guildVoiceActivity(Ref ref, String guildId) {
  if (ref.watch(guildStageLinesProvider(guildId)).isNotEmpty) {
    return VoiceActivityType.stage;
  }
  final Map<String, List<VoiceState>> byUser = _regularVoiceByUser(
    ref,
    ref.watch(voiceStatesInGuildProvider(guildId)),
    guildId,
  );
  VoiceActivityType activity = VoiceActivityType.none;
  for (final List<VoiceState> sessions in byUser.values) {
    final VoiceActivityType user = sessions.any((VoiceState s) => s.selfVideo)
        ? VoiceActivityType.video
        : sessions.any((VoiceState s) => s.selfStream)
        ? VoiceActivityType.screenshare
        : VoiceActivityType.voice;
    if (user.index > activity.index) {
      activity = user;
    }
  }
  return activity;
}

@riverpod
Stream<List<VoiceParticipantRow>> guildVoiceParticipants(
  Ref ref,
  String guildId,
) {
  final Map<String, List<VoiceState>> byUser = _regularVoiceByUser(
    ref,
    ref.watch(voiceStatesInGuildProvider(guildId)),
    guildId,
  );
  ref.watch(imageHostsProvider);
  final db = ref.watch(fluxerDatabaseProvider);
  final List<String> voiceUserIds = <String>[];
  final List<String> screenshareUserIds = <String>[];
  for (final MapEntry<String, List<VoiceState>> e in byUser.entries) {
    if (e.value.any((VoiceState s) => s.selfStream)) {
      screenshareUserIds.add(e.key);
    } else {
      voiceUserIds.add(e.key);
    }
  }

  if (voiceUserIds.isEmpty && screenshareUserIds.isEmpty) {
    return Stream<List<VoiceParticipantRow>>.value(const []);
  }

  final allUserIds = {...voiceUserIds, ...screenshareUserIds};
  return db.userDao.watchUsersByIds(allUserIds.toList()).map((users) {
    final userMap = {for (final u in users) u.id: u};

    String? avatarUrl(String userId) {
      final user = userMap[userId];
      if (user?.avatar == null) {
        return null;
      }
      return FluxerMediaUrl.userAvatar(userId: user!.id, hash: user.avatar);
    }

    List<String> avatars(List<String> ids) =>
        ids.map(avatarUrl).whereType<String>().take(3).toList();
    return <VoiceParticipantRow>[
      if (voiceUserIds.isNotEmpty)
        VoiceParticipantRow(
          isScreenshare: false,
          avatarUrls: avatars(voiceUserIds),
        ),
      if (screenshareUserIds.isNotEmpty)
        VoiceParticipantRow(
          isScreenshare: true,
          avatarUrls: avatars(screenshareUserIds),
        ),
    ];
  });
}
