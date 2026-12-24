import 'dart:async';

import 'package:drift/drift.dart' show BooleanExpressionOperators;
import 'package:flutter/foundation.dart' show listEquals;
import 'package:fluxer_app/core/database/drift_stream_utils.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as database;
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/stage/tile_color.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'channel_participants_provider.g.dart';

const String kVoiceDmParticipantsKeyPrefix = 'private|';

String voiceDmChannelParticipantsFamilyKey(String channelId) =>
    '$kVoiceDmParticipantsKeyPrefix$channelId';

String voiceChannelParticipantsFamilyKey(String guildId, String channelId) {
  return '$guildId|$channelId';
}

String? voiceGuildIdFromParticipantsKey(String guildChannelKey) {
  if (guildChannelKey.startsWith(kVoiceDmParticipantsKeyPrefix)) {
    return null;
  }
  final int sep = guildChannelKey.indexOf('|');
  if (sep <= 0) {
    return null;
  }
  return guildChannelKey.substring(0, sep);
}

String voiceParticipantUserIdsKey(Set<String> userIds) {
  if (userIds.isEmpty) {
    return '';
  }
  final List<String> sorted = userIds.toList()..sort();
  return sorted.join(',');
}

String voiceGuildMembersKey(String guildId, Set<String> userIds) {
  return '$guildId|${voiceParticipantUserIdsKey(userIds)}';
}

String voiceSidebarVoiceFlagsKey({
  required String guildId,
  required String channelId,
  required String userId,
}) {
  return '$guildId|$channelId|$userId';
}

class _ParticipantCache {
  final Map<String, database.User> users = <String, database.User>{};
  final Map<(String, String), database.Member> members =
      <(String, String), database.Member>{};
  Map<String, String?> friendNicknames = const <String, String?>{};
}

final Expando<_ParticipantCache> _participantCaches =
    Expando<_ParticipantCache>();

_ParticipantCache _participantCacheFor(database.FluxerDatabase db) =>
    _participantCaches[db] ??= _ParticipantCache();

_ParticipantCache _participantCacheOf(Ref ref) =>
    _participantCacheFor(ref.read(fluxerDatabaseProvider));

void clearVoiceParticipantUsersCache(Ref ref) {
  _participantCaches[ref.read(fluxerDatabaseProvider)] = null;
  ref
    ..invalidate(friendNicknamesLoaderProvider)
    ..invalidate(voiceParticipantUsersLoaderProvider)
    ..invalidate(voiceGuildMembersLoaderProvider);
}

Future<Map<String, database.User>> prefetchVoiceParticipantUsers(
  Ref ref,
  Set<String> userIds,
) {
  return _resolveVoiceParticipantUsers(ref, userIds);
}

void prefetchVoiceParticipantsForChannel(
  Ref ref, {
  required String? guildId,
  required String channelId,
}) {
  final Map<String, VoiceState> map = ref.read(
    voiceStatesMapProvider(readAccountUserId(ref)),
  );
  final Set<String> ids = <String>{};
  for (final VoiceState vs in map.values) {
    if (vs.channelId != channelId) {
      continue;
    }
    if (guildId == null || guildId.isEmpty) {
      if (vs.guildId != null && vs.guildId!.isNotEmpty) {
        continue;
      }
    } else if (vs.guildId != guildId) {
      continue;
    }
    ids.add(vs.userId);
  }
  if (ids.isEmpty) {
    return;
  }
  unawaited(prefetchVoiceParticipantUsers(ref, ids));
  if (guildId != null && guildId.isNotEmpty) {
    unawaited(
      ref.read(
        voiceGuildMembersLoaderProvider(
          voiceGuildMembersKey(guildId, ids),
        ).future,
      ),
    );
  }
  unawaited(ref.read(friendNicknamesLoaderProvider.future));
}

Future<Map<String, database.User>> _resolveVoiceParticipantUsers(
  Ref ref,
  Set<String> userIds,
) async {
  if (userIds.isEmpty) {
    return const <String, database.User>{};
  }
  final Map<String, database.User> cached = _participantCacheOf(ref).users;
  final List<String> missing = userIds
      .where((String id) => !cached.containsKey(id))
      .toList();
  if (missing.isNotEmpty) {
    final database.FluxerDatabase db = ref.read(fluxerDatabaseProvider);
    final List<database.User> rows = await db.userDao.getUsersByIds(missing);
    for (final database.User user in rows) {
      cached[user.id] = user;
    }
  }
  return cached;
}

List<VoiceState> _voiceStatesForGuildChannelKey(
  Ref ref,
  String guildChannelKey,
) {
  if (guildChannelKey.startsWith(kVoiceDmParticipantsKeyPrefix)) {
    final String channelId = guildChannelKey.substring(
      kVoiceDmParticipantsKeyPrefix.length,
    );
    return ref.watch(voiceStatesInPrivateChannelProvider(channelId));
  }
  final int sep = guildChannelKey.indexOf('|');
  if (sep < 0 || sep == guildChannelKey.length - 1) {
    return const <VoiceState>[];
  }
  final String guildId = guildChannelKey.substring(0, sep);
  final String channelId = guildChannelKey.substring(sep + 1);
  return ref.watch(voiceStatesInChannelProvider(guildId, channelId));
}

Map<String, database.User> _cachedUsersForIds(Ref ref, Set<String> userIds) {
  final Map<String, database.User> cached = _participantCacheOf(ref).users;
  final Map<String, database.User> byId = <String, database.User>{};
  for (final String userId in userIds) {
    final database.User? user = cached[userId];
    if (user != null) {
      byId[userId] = user;
    }
  }
  return byId;
}

VoiceChannelParticipantData connectingSelfVoiceParticipant({
  required String currentUserId,
  required String channelId,
  String? guildId,
  String? connectionId,
  database.User? user,
}) {
  return VoiceChannelParticipantData(
    userId: currentUserId,
    user: user,
    voice: VoiceState(
      userId: currentUserId,
      channelId: channelId,
      guildId: guildId == null || guildId.isEmpty ? null : guildId,
      connectionId: connectionId,
    ),
  );
}

List<VoiceChannelParticipantData> voiceParticipantsWithSelfProfile({
  required List<VoiceChannelParticipantData> participants,
  required String? currentUserId,
  required database.User? selfUser,
}) {
  if (currentUserId == null || selfUser == null) {
    return participants;
  }
  return participants
      .map(
        (VoiceChannelParticipantData participant) =>
            participant.userId == currentUserId && participant.user == null
            ? VoiceChannelParticipantData(
                userId: participant.userId,
                voice: participant.voice,
                user: selfUser,
              )
            : participant,
      )
      .toList();
}

class VoiceChannelParticipantData {
  const VoiceChannelParticipantData({
    required this.userId,
    required this.voice,
    this.user,
  });

  final String userId;
  final database.User? user;
  final VoiceState voice;
}

class VoiceSidebarParticipant {
  const VoiceSidebarParticipant({
    required this.userId,
    required this.displayName,
    required this.avatarUrl,
    required this.primaryVoice,
    this.avatarColor,
    this.tileColor,
  });

  final String userId;
  final String displayName;
  final String? avatarUrl;
  final VoiceState primaryVoice;
  final int? avatarColor;
  final int? tileColor;
}

class VoiceSidebarVoiceFlags {
  const VoiceSidebarVoiceFlags({
    required this.selfMute,
    required this.selfDeaf,
    required this.selfVideo,
    required this.selfStream,
    required this.guildMute,
    required this.guildDeaf,
  });

  final bool selfMute;
  final bool selfDeaf;
  final bool selfVideo;
  final bool selfStream;
  final bool guildMute;
  final bool guildDeaf;
}

String _displayNameForSort(
  String userId,
  Map<String, database.User> byId,
  Map<String, String?> nicknameByUserId,
) {
  final database.User? u = byId[userId];
  if (u == null) {
    return userId;
  }
  return resolveDisplayName(
    friendNickname: nicknameByUserId[userId],
    globalName: u.globalName,
    username: u.username,
  );
}

int _compareVoiceStateForSort(
  VoiceState a,
  VoiceState b,
  Map<String, database.User> byId,
  Map<String, String?> nicknameByUserId,
) {
  final String nameA = _displayNameForSort(a.userId, byId, nicknameByUserId);
  final String nameB = _displayNameForSort(b.userId, byId, nicknameByUserId);
  final int byName = nameA.toLowerCase().compareTo(nameB.toLowerCase());
  if (byName != 0) {
    return byName;
  }
  final String keyA = a.connectionId ?? a.sessionId ?? '';
  final String keyB = b.connectionId ?? b.sessionId ?? '';
  return keyA.compareTo(keyB);
}

@Riverpod(keepAlive: true)
Future<void> friendNicknamesLoader(Ref ref) async {
  final database.FluxerDatabase db = ref.read(fluxerDatabaseProvider);
  _participantCacheOf(ref).friendNicknames = await db.relationshipDao
      .getNicknamesByUserId();
}

@riverpod
Stream<int> voiceParticipantUsersLoader(Ref ref, String userIdsKey) {
  if (userIdsKey.isEmpty) {
    return Stream<int>.value(0);
  }
  int revision = 0;
  final database.FluxerDatabase db = ref.read(fluxerDatabaseProvider);
  return db.userDao.watchUsersByIds(userIdsKey.split(',')).map((
    List<database.User> rows,
  ) {
    final Map<String, database.User> cached = _participantCacheFor(db).users;
    for (final database.User user in rows) {
      cached[user.id] = user;
    }
    return ++revision;
  });
}

@riverpod
Future<void> voiceGuildMembersLoader(Ref ref, String guildMembersKey) async {
  final int sep = guildMembersKey.indexOf('|');
  if (sep < 0) {
    return;
  }
  final String guildId = guildMembersKey.substring(0, sep);
  final String userIdsKey = guildMembersKey.substring(sep + 1);
  if (userIdsKey.isEmpty) {
    return;
  }
  final List<String> userIds = userIdsKey.split(',');
  final database.FluxerDatabase db = ref.read(fluxerDatabaseProvider);
  final StreamSubscription<List<database.Member>> changes =
      (db.select(db.members)..where(
            (database.$MembersTable m) =>
                m.guildId.equals(guildId) & m.userId.isIn(userIds),
          ))
          .watch()
          .distinct(listEquals)
          .suppressDriftCancellation
          .skip(1)
          .listen((_) => ref.invalidateSelf());
  ref.onDispose(changes.cancel);
  final List<database.Member> memberRows = await db.memberDao
      .getMembersByUserIds(guildId, userIds);
  final _ParticipantCache cache = _participantCacheFor(db);
  for (final database.Member member in memberRows) {
    cache.members[(guildId, member.userId)] = member;
  }
}

@riverpod
String voiceChannelGridStructure(Ref ref, String guildChannelKey) {
  final List<VoiceState> inChannel = _voiceStatesForGuildChannelKey(
    ref,
    guildChannelKey,
  );
  final List<String> parts = <String>[];
  for (final VoiceState vs in inChannel) {
    final String identity = voiceParticipantIdentity(vs);
    parts.add('${vs.userId}|$identity|${vs.selfVideo}|${vs.selfStream}');
  }
  parts.sort();
  return parts.join(';');
}

@riverpod
List<VoiceChannelParticipantData> voiceChannelParticipants(
  Ref ref,
  String guildChannelKey,
) {
  final List<VoiceState> inChannel = _voiceStatesForGuildChannelKey(
    ref,
    guildChannelKey,
  );
  if (inChannel.isEmpty) {
    return const <VoiceChannelParticipantData>[];
  }
  final Set<String> userIds = inChannel.map((VoiceState v) => v.userId).toSet();
  final String userIdsKey = voiceParticipantUserIdsKey(userIds);
  ref
    ..watch(voiceParticipantUsersLoaderProvider(userIdsKey))
    ..watch(friendNicknamesLoaderProvider);
  final Map<String, String?> nicknameByUserId = _participantCacheOf(
    ref,
  ).friendNicknames;
  final Map<String, database.User> byId = _cachedUsersForIds(ref, userIds);
  final List<VoiceState> sortedInChannel = List<VoiceState>.of(inChannel)
    ..sort(
      (VoiceState a, VoiceState b) =>
          _compareVoiceStateForSort(a, b, byId, nicknameByUserId),
    );
  return sortedInChannel
      .map(
        (VoiceState vs) => VoiceChannelParticipantData(
          userId: vs.userId,
          voice: vs,
          user: byId[vs.userId],
        ),
      )
      .toList();
}

List<VoiceChannelParticipantData> uniqueVoiceChannelParticipants(
  List<VoiceChannelParticipantData> participants,
) {
  final Map<String, VoiceChannelParticipantData> byUserId =
      <String, VoiceChannelParticipantData>{};
  for (final VoiceChannelParticipantData participant in participants) {
    byUserId.putIfAbsent(participant.userId, () => participant);
  }
  return byUserId.values.toList();
}

class _VoiceSidebarAgg {
  bool selfMute = false;
  bool selfDeaf = false;
  bool selfVideo = false;
  bool selfStream = false;
  bool guildMute = false;
  bool guildDeaf = false;
}

_VoiceSidebarAgg _aggregateVoiceForUser(
  List<VoiceState> states,
  String userId,
) {
  final _VoiceSidebarAgg agg = _VoiceSidebarAgg();
  for (final VoiceState vs in states) {
    if (vs.userId != userId) {
      continue;
    }
    agg
      ..selfMute |= vs.selfMute
      ..selfDeaf |= vs.selfDeaf
      ..selfVideo |= vs.selfVideo
      ..selfStream |= vs.selfStream
      ..guildMute |= vs.mute || vs.suppress
      ..guildDeaf |= vs.deaf;
  }
  return agg;
}

@riverpod
VoiceSidebarVoiceFlags voiceSidebarVoiceFlags(Ref ref, String flagsKey) {
  final int firstSep = flagsKey.indexOf('|');
  final int secondSep = flagsKey.indexOf('|', firstSep + 1);
  if (firstSep < 0 || secondSep < 0) {
    return const VoiceSidebarVoiceFlags(
      selfMute: false,
      selfDeaf: false,
      selfVideo: false,
      selfStream: false,
      guildMute: false,
      guildDeaf: false,
    );
  }
  final String guildId = flagsKey.substring(0, firstSep);
  final String channelId = flagsKey.substring(firstSep + 1, secondSep);
  final String userId = flagsKey.substring(secondSep + 1);
  final List<VoiceState> inChannel = ref.watch(
    voiceStatesInChannelProvider(guildId, channelId),
  );
  final _VoiceSidebarAgg agg = _aggregateVoiceForUser(inChannel, userId);
  return VoiceSidebarVoiceFlags(
    selfMute: agg.selfMute,
    selfDeaf: agg.selfDeaf,
    selfVideo: agg.selfVideo,
    selfStream: agg.selfStream,
    guildMute: agg.guildMute,
    guildDeaf: agg.guildDeaf,
  );
}

@riverpod
List<VoiceSidebarParticipant> voiceChannelSidebarParticipants(
  Ref ref,
  String guildChannelKey,
) {
  final int sep = guildChannelKey.indexOf('|');
  if (sep < 0 || sep == guildChannelKey.length - 1) {
    return const <VoiceSidebarParticipant>[];
  }
  final String guildId = guildChannelKey.substring(0, sep);
  final String channelId = guildChannelKey.substring(sep + 1);
  final List<VoiceState> inChannel = ref.watch(
    voiceStatesInChannelProvider(guildId, channelId),
  );
  if (inChannel.isEmpty) {
    return const <VoiceSidebarParticipant>[];
  }
  final Map<String, VoiceState> primaryVoiceByUserId = <String, VoiceState>{};
  for (final VoiceState voiceState in inChannel) {
    primaryVoiceByUserId.putIfAbsent(voiceState.userId, () => voiceState);
  }
  final Set<String> userIds = primaryVoiceByUserId.keys.toSet();
  final String userIdsKey = voiceParticipantUserIdsKey(userIds);
  final String guildMembersKey = voiceGuildMembersKey(guildId, userIds);
  ref
    ..watch(voiceParticipantUsersLoaderProvider(userIdsKey))
    ..watch(voiceGuildMembersLoaderProvider(guildMembersKey))
    ..watch(friendNicknamesLoaderProvider);
  final Map<String, database.User> usersById = _cachedUsersForIds(ref, userIds);
  final Map<(String, String), database.Member> members = _participantCacheOf(
    ref,
  ).members;
  final Map<String, database.Member> membersByUserId =
      <String, database.Member>{
        for (final String userId in userIds)
          if (members[(guildId, userId)] case final database.Member member)
            userId: member,
      };
  final Map<String, String?> nicknameByUserId = _participantCacheOf(
    ref,
  ).friendNicknames;
  final List<VoiceSidebarParticipant> out = <VoiceSidebarParticipant>[];
  for (final String userId in userIds) {
    final database.User? user = usersById[userId];
    if (user == null) {
      continue;
    }
    final database.Member? member = membersByUserId[userId];
    final GuildUserDisplay display = resolveGuildUserDisplayFromRows(
      user: user,
      member: member,
      guildId: guildId,
      friendNickname: nicknameByUserId[userId],
    );
    out.add(
      VoiceSidebarParticipant(
        userId: userId,
        displayName: display.displayName,
        avatarUrl: display.avatarUrl,
        primaryVoice: primaryVoiceByUserId[userId]!,
        avatarColor: user.avatarColor,
        tileColor: stageTileColor(
          userId: userId,
          avatarColor: user.avatarColor,
          avatar: user.avatar,
          accentColor: user.accentColor,
        ),
      ),
    );
  }
  out.sort((VoiceSidebarParticipant a, VoiceSidebarParticipant b) {
    final int byName = a.displayName.toLowerCase().compareTo(
      b.displayName.toLowerCase(),
    );
    if (byName != 0) {
      return byName;
    }
    return a.userId.compareTo(b.userId);
  });
  return out;
}
