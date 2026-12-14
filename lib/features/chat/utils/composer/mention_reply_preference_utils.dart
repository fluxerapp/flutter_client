import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_dart/export.dart';

abstract final class MentionReplyFlags {
  static const int preferMention = 1 << 0;
  static const int preferNoMention = 1 << 1;
  static const int noWarning = 1 << 2;
}

class MentionReplyRule {
  const MentionReplyRule({required this.defaultMention, required this.strict});

  factory MentionReplyRule.fromFlags(int flags) {
    final bool? defaultMention = (flags & MentionReplyFlags.preferMention) != 0
        ? true
        : (flags & MentionReplyFlags.preferNoMention) != 0
        ? false
        : null;
    return MentionReplyRule(
      defaultMention: defaultMention,
      strict:
          defaultMention != null && (flags & MentionReplyFlags.noWarning) == 0,
    );
  }

  final bool? defaultMention;
  final bool strict;

  bool conflictsWith({required bool mentioning}) =>
      strict && mentioning != defaultMention;
}

int resolveMentionReplyFlags({
  required int? memberMentionFlags,
  required int? userMentionFlags,
}) {
  if (memberMentionFlags != null && memberMentionFlags != 0) {
    return memberMentionFlags;
  }
  return userMentionFlags ?? 0;
}

bool getDefaultReplyMention({
  required bool isOwnMessage,
  required String? guildId,
  required int flags,
}) {
  if (isOwnMessage || guildId == null || guildId.isEmpty) {
    return false;
  }
  return MentionReplyRule.fromFlags(flags).defaultMention ?? true;
}

MentionReplyPreferences mentionReplyPreferenceFromFlags(int? flags) {
  if (flags == null) {
    return MentionReplyPreferences.noPreference;
  }
  final MentionReplyPreferences preference = MentionReplyPreferences.fromJson(
    flags,
  );
  return preference == MentionReplyPreferences.$unknown
      ? MentionReplyPreferences.noPreference
      : preference;
}

Future<int> resolveMentionReplyFlagsFromDb({
  required db.FluxerDatabase database,
  required String authorId,
  required String? guildId,
}) async {
  int? memberMentionFlags;
  if (guildId != null && guildId.isNotEmpty) {
    final db.Member? member = await database.memberDao.getMemberByUserId(
      authorId,
      guildId,
    );
    memberMentionFlags = member?.mentionFlags;
  }
  final db.User? user = await database.userDao.getUserById(authorId);
  return resolveMentionReplyFlags(
    memberMentionFlags: memberMentionFlags,
    userMentionFlags: user?.mentionFlags,
  );
}
