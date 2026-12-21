import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/permissions/thread_permissions.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show isThreadChannelType, isThreadOnlyChannelType;
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

class ChannelHandler {
  ChannelHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<void> handleChannelUpsert(ChannelResponse channel) async {
    _gateway.stageChannelIndex?.upsertChannel(channel);
    final guildId = channel.guildId;
    if (guildId != null) {
      await _gateway.database.channelDao.upsertChannel(
        channelFromSdk(channel, guildId),
      );
      _ctx.messages.invalidateMentionCacheForChannel(
        channel.id,
        guildId: guildId,
      );
      _ctx.emit(() => _gateway.onChannelPermissionChanged?.call(channel.id));
      for (final db.Channel thread
          in await _gateway.database.threadDao.getThreadsForParent(
            channel.id,
          )) {
        _ctx.emit(() => _gateway.onChannelPermissionChanged?.call(thread.id));
      }
      _ctx.emit(() => _gateway.onGuildChannelUpdated?.call(channel.id));
      return;
    }
    await _upsertPrivateChannel(channel);
  }

  Future<void> _upsertPrivateChannel(ChannelResponse channel) async {
    final companion = dmChannelCompanionFromChannelResponse(channel);
    if (companion == null) {
      return;
    }
    _ctx.messages.invalidateMentionCacheForChannel(channel.id);
    await _gateway.database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
      for (final r in dmRecipientUsersFromChannelResponse(channel))
        userFromPartialSdk(r),
    ]);
    await _gateway.database.dmChannelDao.upsertDmChannels([companion]);
  }

  Future<void> handleChannelUpdateBulk(List<ChannelResponse> channels) async {
    final List<db.ChannelsCompanion> guildChannels = <db.ChannelsCompanion>[];
    final Set<String> guildIds = <String>{};
    for (final ChannelResponse channel in channels) {
      _gateway.stageChannelIndex?.upsertChannel(channel);
      final String? guildId = channel.guildId;
      if (guildId == null) {
        await _upsertPrivateChannel(channel);
        continue;
      }
      guildChannels.add(channelFromSdk(channel, guildId));
      guildIds.add(guildId);
    }
    if (guildChannels.isEmpty) {
      return;
    }
    await _gateway.database.channelDao.upsertChannelsMerged(guildChannels);
    for (final db.ChannelsCompanion channel in guildChannels) {
      _gateway.messageMentionContextCache?.invalidateChannel(channel.id.value);
    }
    for (final String guildId in guildIds) {
      _gateway.messageMentionContextCache?.invalidateGuild(guildId);
      _ctx.emit(() => _gateway.onGuildPermissionsChanged?.call(guildId));
    }
    for (final db.ChannelsCompanion channel in guildChannels) {
      _ctx.emit(() => _gateway.onGuildChannelUpdated?.call(channel.id.value));
    }
  }

  Future<void> handleChannelDelete(ChannelDeleteEvent event) async {
    final String channelId = event.channelId;
    final List<String> channelIds = <String>[channelId];
    _ctx.messages.invalidateMentionCacheForChannel(
      channelId,
      guildId: event.guildId,
    );
    if (event.guildId != null) {
      _gateway.readStateWriteBatcher?.discard(channelId);
    }
    await _gateway.database.transaction(() async {
      await _gateway.database.messageDao.deleteMessagesForChannel(channelId);
      await _gateway.database.composerDraftDao.deleteDraftsForChannels(
        channelIds,
      );
      await _gateway.database.notificationDao.deleteMentionRowsForChannels(
        channelIds,
      );
      if (event.guildId != null) {
        await _gateway.database.readStateDao.deleteReadState(channelId);
      }
      await _gateway.database.channelDao.deleteChannel(channelId);
      await _gateway.database.dmChannelDao.deleteDmChannel(channelId);
    });
    _ctx.emit(() => _gateway.onChannelDelete?.call(channelId));
    _gateway.stageChannelIndex?.removeChannel(channelId);
    _ctx.emit(() => _gateway.onStageChannelDelete?.call(channelId));
    await _deleteThreadsForParent(channelId);
  }

  Future<void> _deleteThreadsForParent(String parentId) async {
    final List<String> threadIds = await _gateway.database.transaction(
      () async {
        final List<String> ids = await _gateway.database.threadDao
            .deleteThreadsForParent(parentId);
        await _gateway.database.composerDraftDao.deleteDraftsForChannels(ids);
        await _gateway.database.notificationDao.deleteMentionRowsForChannels(
          ids,
        );
        return ids;
      },
    );
    for (final String threadId in threadIds) {
      _gateway.readStateWriteBatcher?.discard(threadId);
      _gateway.messageMentionContextCache?.invalidateChannel(threadId);
      _ctx.emit(() => _gateway.onChannelDelete?.call(threadId));
    }
  }

  Future<void> handleThreadUpsert(
    ChannelResponse thread, {
    required bool newlyCreated,
  }) async {
    final String? guildId = thread.guildId;
    if (guildId == null || !isThreadChannelType(thread.type.json ?? -1)) {
      return;
    }
    await _gateway.database.transaction(() async {
      await _gateway.database.channelDao.upsertChannel(
        channelFromSdk(thread, guildId),
      );
      final ThreadMemberResponse? member = thread.member;
      if (member != null) {
        await _gateway.database.threadDao.upsertMember(
          threadMemberFromSdk(member, threadId: thread.id, guildId: guildId),
        );
      }
      final String? parentId = thread.parentId;
      if (parentId != null) {
        await _gateway.database.messageDao.updateThreadJson(
          messageId: thread.id,
          channelId: parentId,
          json: jsonEncode(thread.toJson()),
        );
      }
      if (newlyCreated && parentId != null) {
        final db.Channel? parent = await _gateway.database.channelDao
            .getChannelById(parentId);
        if (parent != null &&
            isThreadOnlyChannelType(parent.type) &&
            compareSnowflakeIds(thread.id, parent.lastMessageId) > 0) {
          await _gateway.database.channelDao.setLastMessageId(
            parentId,
            thread.id,
          );
          _gateway.channelLastMessageIndex?.applyBatch(<String, String>{
            parentId: thread.id,
          });
        }
      }
    });
    _ctx.messages.invalidateMentionCacheForChannel(thread.id, guildId: guildId);
    _ctx.emit(() => _gateway.onChannelPermissionChanged?.call(thread.id));
  }

  Future<void> handleThreadDelete(ThreadDeleteEvent event) async {
    await _gateway.database.messageDao.updateThreadJson(
      messageId: event.id,
      channelId: event.parentId,
      json: null,
    );
    await _removeThreadLocally(event.id);
  }

  Future<void> _removeThreadLocally(String threadId) async {
    await _gateway.database.transaction(() async {
      await _gateway.database.messageDao.deleteMessagesForChannel(threadId);
      await _gateway.database.composerDraftDao.deleteDraftsForChannels(<String>[
        threadId,
      ]);
      await _gateway.database.notificationDao.deleteMentionRowsForChannels(
        <String>[threadId],
      );
      await _gateway.database.channelDao.deleteChannel(threadId);
      await _gateway.database.threadDao.deleteMember(threadId);
      await _gateway.database.readStateDao.markThreadReadStates(<String>[
        threadId,
      ]);
    });
    _gateway.readStateWriteBatcher?.discard(threadId);
    _ctx.messages.invalidateMentionCacheForChannel(threadId);
    _ctx.emit(() => _gateway.onChannelDelete?.call(threadId));
  }

  Future<void> handleThreadListSync(ThreadListSyncEvent event) async {
    final String guildId = event.guildId;
    final String? selfUserId = _ctx.selfUserId;
    final Set<String> openIds =
        _gateway.openChannelIds?.call() ?? const <String>{};
    await _gateway.database.threadDao.replaceActiveForParents(
      guildId: guildId,
      parentIds: event.channelIds,
      keepIds: openIds,
      threads: <db.ChannelsCompanion>[
        for (final ChannelResponse thread in event.threads)
          if (isThreadChannelType(thread.type.json ?? -1))
            channelFromSdk(thread, guildId),
      ],
      members: <db.ThreadMembersCompanion>[
        for (final ThreadMemberResponse member in event.members)
          if (member.id != null &&
              (member.userId == null || member.userId == selfUserId))
            threadMemberFromSdk(member, threadId: member.id!, guildId: guildId),
      ],
    );
    _gateway.messageMentionContextCache?.invalidateGuild(guildId);
    _ctx.emit(() => _gateway.onGuildPermissionsChanged?.call(guildId));
  }

  Future<void> handleThreadMemberUpdate(ThreadMemberUpdateEvent event) async {
    final String? threadId = event.member.id;
    if (threadId == null) {
      return;
    }
    await _gateway.database.threadDao.upsertMember(
      threadMemberFromSdk(
        event.member,
        threadId: threadId,
        guildId: event.guildId,
      ),
    );
  }

  Future<void> handleThreadMembersUpdate(ThreadMembersUpdateEvent event) async {
    final String? selfUserId = _ctx.selfUserId;
    await _gateway.database.threadDao.setMemberCount(
      event.id,
      event.memberCount,
    );
    for (final ThreadMemberEntry member
        in event.addedMembers ?? const <ThreadMemberEntry>[]) {
      if (member.userId != selfUserId) {
        continue;
      }
      await _gateway.database.threadDao.upsertMember(
        db.ThreadMembersCompanion.insert(
          threadId: event.id,
          guildId: event.guildId,
          joinTimestamp: Value(member.joinTimestamp),
          flags: Value(member.flags),
        ),
      );
    }
    final bool removedSelf =
        selfUserId != null &&
        (event.removedMemberIds?.contains(selfUserId) ?? false);
    if (!removedSelf) {
      return;
    }
    await _gateway.database.threadDao.deleteMember(event.id);
    final db.Channel? thread = await _gateway.database.channelDao
        .getChannelById(event.id);
    final String? parentId = thread?.parentId;
    if (thread != null &&
        thread.type == 12 &&
        !(parentId != null &&
            await _isParentThreadModerator(
              event.guildId,
              parentId,
              selfUserId,
            ))) {
      await _removeThreadLocally(event.id);
    }
  }

  Future<bool> _isParentThreadModerator(
    String guildId,
    String parentId,
    String userId,
  ) async {
    final ThreadActor? actor = _gateway.resolveParentThreadActor?.call(
      guildId,
      parentId,
    );
    if (actor == null) {
      return false;
    }
    final db.Member? member = await _gateway.database.memberDao
        .getMemberByUserId(userId, guildId);
    final DateTime? until = member?.communicationDisabledUntil;
    return isThreadModeratorFor(
      ThreadActor(
        permissions: actor.permissions,
        isOwner: actor.isOwner,
        timedOut: until != null && until.isAfter(DateTime.now()),
      ),
    );
  }
}
