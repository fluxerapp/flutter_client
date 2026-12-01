import 'package:flutter/foundation.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/guild_member_response.dart';

@immutable
class StageAudienceEntry {
  const StageAudienceEntry({
    required this.userId,
    required this.voiceState,
    this.member,
  });

  final String userId;
  final VoiceState voiceState;
  final GuildMemberResponse? member;

  String get displayName {
    final String? nick = member?.nick;
    if (nick != null && nick.isNotEmpty) {
      return nick;
    }
    final String? globalName = member?.user.globalName;
    if (globalName != null && globalName.isNotEmpty) {
      return globalName;
    }
    return member?.user.username ?? userId;
  }
}

@immutable
class StageAudienceList {
  const StageAudienceList({
    required this.guildId,
    required this.channelId,
    required this.count,
    required this.items,
  });

  final String guildId;
  final String channelId;
  final int count;
  final List<StageAudienceEntry?> items;

  StageAudienceEntry? entryAt(int index) =>
      index < items.length ? items[index] : null;
}

typedef StageAudienceRanges = List<(int, int)>;
