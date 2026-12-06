import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';

@immutable
class StageAudienceRow {
  const StageAudienceRow({
    required this.userId,
    required this.connectionId,
    required this.role,
    this.moderator = false,
    this.nick,
    this.memberAvatar,
    this.username,
    this.globalName,
    this.userAvatar,
    this.avatarColor,
  });

  final String userId;
  final String connectionId;
  final StageRole role;
  final bool moderator;
  final String? nick;
  final String? memberAvatar;
  final String? username;
  final String? globalName;
  final String? userAvatar;
  final int? avatarColor;

  StageAudienceRow copyWith({StageRole? role}) => StageAudienceRow(
    userId: userId,
    connectionId: connectionId,
    role: role ?? this.role,
    moderator: moderator,
    nick: nick,
    memberAvatar: memberAvatar,
    username: username,
    globalName: globalName,
    userAvatar: userAvatar,
    avatarColor: avatarColor,
  );

  String get displayName {
    for (final String? name in <String?>[nick, globalName, username]) {
      if (name != null && name.isNotEmpty) {
        return name;
      }
    }
    return userId;
  }

  @override
  bool operator ==(Object other) =>
      other is StageAudienceRow &&
      other.userId == userId &&
      other.connectionId == connectionId &&
      other.role == role &&
      other.moderator == moderator &&
      other.nick == nick &&
      other.memberAvatar == memberAvatar &&
      other.username == username &&
      other.globalName == globalName &&
      other.userAvatar == userAvatar &&
      other.avatarColor == avatarColor;

  @override
  int get hashCode => Object.hash(
    userId,
    connectionId,
    role,
    moderator,
    nick,
    memberAvatar,
    username,
    globalName,
    userAvatar,
    avatarColor,
  );
}

@immutable
class StageAudienceList {
  const StageAudienceList({
    required this.guildId,
    required this.channelId,
    required this.count,
    required this.items,
    this.loaded = false,
    this.fresh = false,
  });

  final String guildId;
  final String channelId;
  final int count;
  final List<StageAudienceRow?> items;
  final bool loaded;
  final bool fresh;

  StageAudienceRow? rowAt(int index) =>
      index >= 0 && index < items.length ? items[index] : null;

  StageAudienceList copyWith({bool? fresh}) => StageAudienceList(
    guildId: guildId,
    channelId: channelId,
    count: count,
    items: items,
    loaded: loaded,
    fresh: fresh ?? this.fresh,
  );
}

typedef StageAudienceRanges = List<(int, int)>;
