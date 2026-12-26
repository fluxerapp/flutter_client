import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/ready_guild_parser.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show isThreadChannelType;
import 'package:fluxer_app/features/guilds/data/local_cleanup.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

class GuildHandler {
  GuildHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<void> handleRoleUpsert(String guildId, GuildRoleResponse role) async {
    await _gateway.database.roleDao.upsertRoles([roleFromSdk(role, guildId)]);
    _gateway.messageMentionContextCache?.invalidateGuild(guildId);
    _ctx.emit(() => _gateway.onGuildPermissionsChanged?.call(guildId));
  }

  Future<void> handleRoleUpdateBulk(GuildRoleUpdateBulkEvent event) async {
    await _gateway.database.roleDao.upsertRoles(
      event.roles.map((r) => roleFromSdk(r, event.guildId)).toList(),
    );
    _gateway.messageMentionContextCache?.invalidateGuild(event.guildId);
    _ctx.emit(() => _gateway.onGuildPermissionsChanged?.call(event.guildId));
  }

  Future<void> handleGuildCreate(
    GuildCreateData guild, {
    required bool synced,
  }) async {
    final guildId = guild.guild.id;
    if (guild.shouldTreatAsUnavailable) {
      await handleGuildDelete(
        GuildDeleteEvent(guildId: guildId, unavailable: true),
      );
      return;
    }
    final int availabilityGeneration = _bumpGuildAvailability(guildId);
    final List<GuildMemberResponse> members = guildMembersWithVoiceStates(
      guild.members,
      guild.voiceStates,
    );

    final ({List<String> channelIds, Set<String> roleGuildIds})
    pruned = await _gateway.database.transaction(() async {
      await _gateway.database.guildDao.upsertServer(
        guildFromSdk(
          guild.guild,
          memberCount: guild.memberCount,
          onlineCount: guild.onlineCount,
        ),
      );

      final channelCompanions = <db.ChannelsCompanion>[];
      for (final channel in guild.channels) {
        final channelGuildId = channel.guildId;
        if (channelGuildId != null) {
          channelCompanions.add(channelFromSdk(channel, channelGuildId));
        }
      }
      final List<db.ThreadMembersCompanion> joined =
          <db.ThreadMembersCompanion>[];
      final Set<String> listedThreadIds = <String>{};
      for (final ChannelResponse thread
          in guild.threads ?? const <ChannelResponse>[]) {
        if (!isThreadChannelType(thread.type.json ?? -1)) {
          continue;
        }
        channelCompanions.add(channelFromSdk(thread, guildId));
        listedThreadIds.add(thread.id);
        final ThreadMemberResponse? member = thread.member;
        if (member != null) {
          joined.add(
            threadMemberFromSdk(member, threadId: thread.id, guildId: guildId),
          );
        }
      }
      await _gateway.database.channelDao.upsertChannelsMerged(
        channelCompanions,
      );
      forgetThreads(
        await _gateway.database.threadDao.reconcileJoined(
          guildId,
          joined,
          listedIds: listedThreadIds,
        ),
        guildId: guildId,
      );

      await _gateway.database.roleDao.upsertRoles(
        guild.roles.map((r) => roleFromSdk(r, guildId)).toList(),
      );
      final ({List<String> channelIds, Set<String> roleGuildIds}) pruned =
          await pruneGuildSnapshots(
            channelIdsByGuildId: <String, Set<String>>{
              guildId: <String>{
                for (final db.ChannelsCompanion channel in channelCompanions)
                  channel.id.value,
              },
            },
            roleIdsByGuildId: <String, Set<String>>{
              guildId: <String>{
                for (final GuildRoleResponse role in guild.roles) role.id,
              },
            },
          );

      if (members.isNotEmpty) {
        await _gateway.database.userDao.upsertUsersIfChanged([
          for (final member in members) userFromPartialSdk(member.user),
        ]);
        await _gateway.database.memberDao.upsertGuildMembersIfChanged(guildId, [
          for (final member in members)
            memberCompanionFromSdk(member, guildId: guildId),
        ]);
      }

      await _gateway.database.guildEmojiDao.replaceForGuild(
        guildId,
        guild.emojis
            .map(
              (e) => db.GuildEmojisCompanion.insert(
                id: e.id,
                guildId: guildId,
                name: e.name,
                animated: Value(e.animated),
              ),
            )
            .toList(),
      );

      await _gateway.database.guildStickerDao.replaceForGuild(
        guildId,
        guild.stickers
            .map(
              (s) => db.GuildStickersCompanion.insert(
                id: s.id,
                guildId: guildId,
                name: s.name,
                description: Value(s.description),
                tagsJson: Value(jsonEncode(s.tags)),
                animated: Value(s.animated),
              ),
            )
            .toList(),
      );
      return pruned;
    });
    forgetPrunedChannels(pruned.channelIds);
    _gateway.messageMentionContextCache?.invalidateGuild(guildId);
    if (_ctx.guildAvailabilityGenerations[guildId] == availabilityGeneration) {
      _ctx.emit(() => _gateway.onGuildAvailable?.call(guildId, synced: synced));
      final bool? degraded = guild.degraded;
      if (!synced || degraded != null) {
        _ctx.emit(
          () => _gateway.onGuildDegradedChanged?.call(
            guildId,
            degraded: degraded ?? false,
          ),
        );
      }
    }
    _ctx.emit(() => _gateway.onGuildPermissionsChanged?.call(guildId));
    _gateway.stageChannelIndex?.replaceGuild(guildId, guild.channels);
    _ctx.emit(() => _gateway.onStageGuildCreate?.call(guild));
    final List<VoiceState> guildVoiceStates =
        _gateway.stageChannelIndex?.filterStored(
          guild.voiceStates,
          _ctx.selfUserId,
        ) ??
        guild.voiceStates;
    _ctx.emit(
      () =>
          _gateway.onGuildVoiceStatesSnapshot?.call(guildId, guildVoiceStates),
    );
    _ctx.emit(
      () => _gateway.onGuildThreadsActive?.call(
        guildId,
        active: guild.threads != null,
      ),
    );
  }

  Future<({List<String> channelIds, Set<String> roleGuildIds})>
  pruneGuildSnapshots({
    required Map<String, Set<String>> channelIdsByGuildId,
    required Map<String, Set<String>> roleIdsByGuildId,
  }) async {
    final List<String> channelIds = await _gateway.database.channelDao
        .deleteGuildChannelsNotIn(channelIdsByGuildId);
    final List<String> threadIds = <String>[
      for (final String channelId in channelIds)
        ...await _gateway.database.threadDao.deleteThreadsForParent(channelId),
    ];
    final List<String> removedIds = <String>[...channelIds, ...threadIds];
    await _gateway.database.messageDao.deleteMessagesForChannels(channelIds);
    await _gateway.database.readStateDao.deleteReadStatesForChannels(
      channelIds,
    );
    await _gateway.database.composerDraftDao.deleteDraftsForChannels(
      removedIds,
    );
    await _gateway.database.notificationDao.deleteMentionRowsForChannels(
      removedIds,
    );
    return (
      channelIds: removedIds,
      roleGuildIds: await _gateway.database.roleDao.deleteGuildRolesNotIn(
        roleIdsByGuildId,
      ),
    );
  }

  void forgetPrunedChannels(List<String> channelIds) {
    for (final String channelId in channelIds) {
      _gateway.readStateWriteBatcher?.discard(channelId);
      _gateway.messageMentionContextCache?.invalidateChannel(channelId);
      _ctx.emit(() => _gateway.onChannelDelete?.call(channelId));
    }
  }

  void forgetThreads(List<String> channelIds, {required String guildId}) {
    for (final String channelId in channelIds) {
      _gateway.readStateWriteBatcher?.discard(channelId);
      _gateway.messageMentionContextCache?.invalidateChannel(channelId);
    }
    if (channelIds.isNotEmpty) {
      _gateway.messageMentionContextCache?.invalidateGuild(guildId);
    }
  }

  void forgetGuildChannels(String guildId, List<String> channelIds) {
    for (final String channelId in channelIds) {
      _gateway.readStateWriteBatcher?.discard(channelId);
      _gateway.messageMentionContextCache?.invalidateChannel(channelId);
    }
    _gateway.messageMentionContextCache?.invalidateGuild(guildId);
  }

  Future<void> handleGuildUpdate(GuildUpdateEvent event) async {
    await _gateway.database.guildDao.upsertServer(
      guildFromSdk(event.guild.guild),
    );
    _ctx.emit(() => _gateway.onStageGuildUpdate?.call(event.guild.guild));
    _ctx.emit(
      () => _gateway.onGuildPermissionsChanged?.call(event.guild.guild.id),
    );
  }

  Future<void> handleRoleDelete(GuildRoleDeleteEvent event) async {
    await _gateway.database.transaction(() async {
      await _gateway.database.roleDao.deleteRole(event.roleId);
      await _gateway.database.memberDao.removeRoleFromGuildMembers(
        event.guildId,
        event.roleId,
      );
      await _gateway.database.channelDao.removeRoleOverwrites(
        event.guildId,
        event.roleId,
      );
    });
    _gateway.messageMentionContextCache?.invalidateGuild(event.guildId);
    _ctx.emit(() => _gateway.onGuildPermissionsChanged?.call(event.guildId));
  }

  Future<void> handleGuildCountsUpdate(GuildCountsUpdateEvent event) async {
    if (event.counts.isEmpty) {
      return;
    }
    await _gateway.database.guildDao.updateServerCountsBulk(
      event.counts
          .map(
            (GuildCountEntry count) => (
              id: count.guildId,
              memberCount: count.memberCount,
              onlineCount: count.onlineCount,
            ),
          )
          .toList(),
    );
    _ctx.emit(() => _gateway.onGuildCountsUpdate?.call(event));
  }

  int _bumpGuildAvailability(String guildId) =>
      _ctx.guildAvailabilityGenerations[guildId] =
          (_ctx.guildAvailabilityGenerations[guildId] ?? 0) + 1;

  Future<void> handleGuildDelete(GuildDeleteEvent event) async {
    final String guildId = event.guildId;
    _bumpGuildAvailability(guildId);
    _ctx.emit(
      () => _gateway.onGuildAvailabilityChanged?.call(
        guildId,
        unavailable: event.unavailable,
        unavailableHidden: event.unavailableHidden,
      ),
    );
    _ctx.emit(
      () => _gateway.onGuildVoiceEnded?.call(
        guildId,
        unavailable: event.unavailable,
      ),
    );
    _gateway.stageChannelIndex?.dropGuild(guildId);
    _ctx.emit(() => _gateway.onStageGuildDelete?.call(guildId));
    _ctx.emit(
      () => _gateway.onGuildDegradedChanged?.call(guildId, degraded: false),
    );
    if (!event.unavailable) {
      _ctx.emit(
        () => _gateway.onGuildThreadsActive?.call(guildId, active: false),
      );
      await removeGuildLocally(guildId);
      return;
    }
    final List<String> channelIds = await clearGuildContentButKeepServer(
      _gateway.database,
      guildId,
    );
    forgetGuildChannels(guildId, channelIds);
    _ctx.emit(
      () => _gateway.onGuildPermissionsEvict?.call(guildId, channelIds),
    );
  }

  Future<void> removeGuildLocally(String guildId) async {
    final List<String> channelIds = await removeGuildFromLocalDb(
      _gateway.database,
      guildId,
    );
    forgetGuildChannels(guildId, channelIds);
    _ctx.emit(
      () => _gateway.onGuildPermissionsEvict?.call(guildId, channelIds),
    );
    _ctx.emit(() => _gateway.onGuildRemove?.call(guildId));
  }

  Future<void> handleGuildEmojisUpdate(GuildEmojisUpdateEvent event) async {
    await _gateway.database.guildEmojiDao.replaceForGuild(
      event.guildId,
      event.emojis
          .map(
            (e) => db.GuildEmojisCompanion.insert(
              id: e.id,
              guildId: event.guildId,
              name: e.name,
              animated: Value(e.animated),
            ),
          )
          .toList(),
    );
  }

  Future<void> handleGuildStickersUpdate(GuildStickersUpdateEvent event) async {
    await _gateway.database.guildStickerDao.replaceForGuild(
      event.guildId,
      event.stickers
          .map(
            (s) => db.GuildStickersCompanion.insert(
              id: s.id,
              guildId: event.guildId,
              name: s.name,
              description: Value(s.description),
              tagsJson: Value(jsonEncode(s.tags)),
              animated: Value(s.animated),
            ),
          )
          .toList(),
    );
  }
}
