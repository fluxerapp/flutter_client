import 'package:fluxer_app/features/channels/domain/channel.dart' show Channel;
import 'package:fluxer_dart/export.dart';

class GuildAuditLogChange {
  final String key;
  final Object? oldValue;
  final Object? newValue;

  const GuildAuditLogChange({required this.key, this.oldValue, this.newValue});
}

class GuildAuditLogEntryOptions {
  final String? channelId;
  final num? count;
  final String? messageId;
  final num? membersRemoved;
  final String? roleName;
  final String? inviterId;
  final num? maxAge;
  final bool? temporary;
  final num? uses;
  final bool? selfAssignable;

  const GuildAuditLogEntryOptions({
    this.channelId,
    this.count,
    this.messageId,
    this.membersRemoved,
    this.roleName,
    this.inviterId,
    this.maxAge,
    this.temporary,
    this.uses,
    this.selfAssignable,
  });
}

class GuildAuditLogEntry {
  final String id;
  final AuditLogActionType actionType;
  final String? userId;
  final String? targetId;
  final String? reason;
  final GuildAuditLogEntryOptions? options;
  final List<GuildAuditLogChange> changes;
  final DateTime? createdAt;

  const GuildAuditLogEntry({
    required this.id,
    required this.actionType,
    this.userId,
    this.targetId,
    this.reason,
    this.options,
    this.changes = const <GuildAuditLogChange>[],
    this.createdAt,
  });
}

class GuildAuditLogUser {
  final String id;
  final String username;
  final String? globalName;
  final String? avatarHash;
  final int? avatarColor;
  final bool isBot;
  final String? avatarUrl;

  const GuildAuditLogUser({
    required this.id,
    required this.username,
    this.globalName,
    this.avatarHash,
    this.avatarColor,
    this.isBot = false,
    this.avatarUrl,
  });
}

class GuildAuditLogPage {
  final List<GuildAuditLogEntry> entries;
  final Map<String, GuildAuditLogUser> users;
  final Map<String, Channel> threads;

  const GuildAuditLogPage({
    required this.entries,
    required this.users,
    this.threads = const <String, Channel>{},
  });
}
