import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/gateway/stage_channel_index.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_voice_provider.g.dart';

Map<String, List<VoiceState>> _groupVoiceByUserInGuild(
  List<VoiceState> voiceStates,
  String guildId,
) {
  final Map<String, List<VoiceState>> byUser = <String, List<VoiceState>>{};
  for (final VoiceState vs in voiceStates) {
    if (vs.guildId != guildId || vs.channelId == null) {
      continue;
    }
    byUser.putIfAbsent(vs.userId, () => <VoiceState>[]).add(vs);
  }
  return byUser;
}

List<VoiceState> _outsideStages(
  List<VoiceState> sessions,
  StageChannelIndex stageIndex,
) => <VoiceState>[
  for (final VoiceState s in sessions)
    if (!stageIndex.isStage(s.channelId)) s,
];

enum VoiceActivityType { none, voice, screenshare, video, stage }

class VoiceParticipantRow {
  const VoiceParticipantRow({
    required this.isScreenshare,
    required this.avatarUrls,
    this.isStage = false,
  });

  final bool isScreenshare;
  final bool isStage;
  final List<String> avatarUrls;
}

@riverpod
VoiceActivityType guildVoiceActivity(Ref ref, String guildId) {
  final List<VoiceState> voiceStates = ref.watch(
    voiceStatesInGuildProvider(guildId),
  );
  final Map<String, List<VoiceState>> byUser = _groupVoiceByUserInGuild(
    voiceStates,
    guildId,
  );
  final StageChannelIndex stageIndex = ref.read(
    stageChannelIndexProvider(readAccountUserId(ref)),
  );
  VoiceActivityType activity = VoiceActivityType.none;
  for (final List<VoiceState> sessions in byUser.values) {
    final List<VoiceState> regular = _outsideStages(sessions, stageIndex);
    final VoiceActivityType user = regular.length < sessions.length
        ? VoiceActivityType.stage
        : regular.any((VoiceState s) => s.selfVideo)
        ? VoiceActivityType.video
        : regular.any((VoiceState s) => s.selfStream)
        ? VoiceActivityType.screenshare
        : VoiceActivityType.voice;
    if (user == VoiceActivityType.stage) {
      return user;
    }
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
  final List<VoiceState> voiceStates = ref.watch(
    voiceStatesInGuildProvider(guildId),
  );
  final db = ref.watch(fluxerDatabaseProvider);

  final StageChannelIndex stageIndex = ref.read(
    stageChannelIndexProvider(readAccountUserId(ref)),
  );
  final List<String> voiceUserIds = <String>[];
  final List<String> stageUserIds = <String>[];
  final List<String> screenshareUserIds = <String>[];
  for (final MapEntry<String, List<VoiceState>> e in _groupVoiceByUserInGuild(
    voiceStates,
    guildId,
  ).entries) {
    final String userId = e.key;
    final List<VoiceState> regular = _outsideStages(e.value, stageIndex);
    if (regular.isEmpty) {
      stageUserIds.add(userId);
    } else if (regular.any((VoiceState s) => s.selfStream)) {
      screenshareUserIds.add(userId);
    } else {
      voiceUserIds.add(userId);
    }
  }

  if (voiceUserIds.isEmpty &&
      stageUserIds.isEmpty &&
      screenshareUserIds.isEmpty) {
    return Stream<List<VoiceParticipantRow>>.value(const []);
  }

  final allUserIds = {...voiceUserIds, ...stageUserIds, ...screenshareUserIds};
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
      if (stageUserIds.isNotEmpty)
        VoiceParticipantRow(
          isScreenshare: false,
          isStage: true,
          avatarUrls: avatars(stageUserIds),
        ),
      if (screenshareUserIds.isNotEmpty)
        VoiceParticipantRow(
          isScreenshare: true,
          avatarUrls: avatars(screenshareUserIds),
        ),
    ];
  });
}
