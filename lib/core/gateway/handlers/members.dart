import 'dart:async';

import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/presence_store.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

String? presenceCustomStatusFromMap(Map<String, dynamic> presence) {
  final Map<String, dynamic>? customStatusMap =
      presence['custom_status'] as Map<String, dynamic>?;
  return serializeCustomStatusMap(customStatusMap);
}

UserPartialResponse? _presenceUserFromMap(Map<String, dynamic> presence) {
  final Map<String, dynamic>? user = presence['user'] as Map<String, dynamic>?;
  if (user == null || user['username'] == null) {
    return null;
  }
  try {
    return UserPartialResponse.fromJson(user);
  } on Object {
    return null;
  }
}

class MemberHandler {
  MemberHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  void handleTypingStart(TypingStartEvent event) {
    hydrateEmbeddedMember(event.guildId, event.member);
    _ctx.emit(
      () => _gateway.onTypingStart?.call(event.channelId, event.userId),
    );
  }

  void hydrateEmbeddedMember(String? guildId, GuildMemberResponse? member) {
    if (guildId != null && member != null) {
      unawaited(hydrateMemberIfMissing(guildId, member));
    }
  }

  void hydrateMentionMembers(
    String? guildId,
    List<GuildMemberResponse> members,
  ) {
    for (final GuildMemberResponse member in members) {
      hydrateEmbeddedMember(guildId, member);
    }
  }

  Future<void> hydrateMemberIfMissing(
    String guildId,
    GuildMemberResponse member,
  ) async {
    final existing = await _gateway.database.memberDao.getMemberByUserId(
      member.user.id,
      guildId,
    );
    if (existing != null) {
      return;
    }
    await handleMemberUpsert(guildId, member);
  }

  void handlePresenceUpdate(PresenceUpdateEvent event) {
    final UserPartialResponse? user = event.user;
    _ctx.presenceUpdateBatcher.enqueue(
      userId: event.userId,
      status: event.status,
      customStatus: event.customStatus,
      mobile: event.mobile,
      user: user == null ? null : userFromPartialSdk(user),
    );
  }

  Future<void> handleMemberUpsert(
    String guildId,
    GuildMemberResponse member,
  ) async {
    _ctx.emit(
      () =>
          _gateway.onGuildMembersSeen?.call(guildId, <String>[member.user.id]),
    );
    await _gateway.database.transaction(() async {
      await _gateway.database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
        userFromPartialSdk(member.user),
      ]);
      await _gateway.database.memberDao.upsertGuildMembersIfChanged(
        guildId,
        <db.MembersCompanion>[memberCompanionFromSdk(member, guildId: guildId)],
      );
    });
  }

  Future<void> handleMemberRemove(GuildMemberRemoveEvent event) async {
    if (event.userId == _ctx.selfUserId) {
      await _ctx.guilds.removeGuildLocally(event.guildId);
      return;
    }
    await _gateway.database.memberDao.deleteMember(event.userId, event.guildId);
  }

  Future<void> handleMembersChunk(GuildMembersChunkEvent event) async {
    final List<String> userIds = <String>[
      for (final GuildMemberResponse member in event.members) member.user.id,
    ];
    final List<TransientPresenceRecord> presenceUpdates =
        _presenceUpdatesFromChunk(event.presences);
    if (event.members.isNotEmpty || presenceUpdates.isNotEmpty) {
      await upsertGuildMembersFromSdk(
        _gateway.database,
        event.guildId,
        event.members,
        presenceUpdates: presenceUpdates,
      );
    }
    _ctx.emit(() {
      _gateway.onGuildMembersSeen?.call(event.guildId, userIds);
      _gateway.onMembersChunk?.call(
        event.guildId,
        userIds,
        chunkCount: event.chunkCount,
        nonce: event.nonce,
      );
      final String? selfUserId = _ctx.selfUserId;
      if (selfUserId != null && userIds.contains(selfUserId)) {
        _gateway.onGuildPermissionsChanged?.call(event.guildId);
      }
    });
  }

  List<TransientPresenceRecord> _presenceUpdatesFromChunk(
    List<Map<String, dynamic>>? presences,
  ) => <TransientPresenceRecord>[
    for (final Map<String, dynamic> presence
        in presences ?? const <Map<String, dynamic>>[])
      if ((presence['user'] as Map<String, dynamic>?)?['id']
          case final String userId)
        if (presence['status'] case final String status)
          (userId: userId, status: status),
  ];

  void handlePresenceUpdateBulk(PresenceUpdateBulkEvent event) {
    final users = <db.UsersCompanion>[];
    final updates = <PresenceUpdateRecord>[];
    for (final p in event.presences) {
      final userId = (p['user'] as Map<String, dynamic>?)?['id'] as String?;
      final status = p['status'] as String?;
      if (userId != null && status != null) {
        final UserPartialResponse? user = _presenceUserFromMap(p);
        if (user != null) {
          users.add(userFromPartialSdk(user));
        }
        updates.add((
          userId: userId,
          status: status,
          customStatus: presenceCustomStatusFromMap(p),
          mobile: p['mobile'] as bool? ?? false,
        ));
      }
    }
    presenceStoreFor(_gateway.database).applyAll(updates);
    if (users.isNotEmpty) {
      unawaited(_gateway.database.userDao.upsertUsersIfChanged(users));
    }
  }
}
