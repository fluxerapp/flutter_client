import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/handlers/members.dart';
import 'package:fluxer_app/core/gateway/handlers/user.dart';
import 'package:fluxer_app/core/gateway/presence_store.dart';
import 'package:fluxer_app/core/gateway/ready_guild_parser.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/data/read_state_persist.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/guilds/data/local_cleanup.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

const int _cachedMessagesKeptPerChannel = 100;

Map<String, List<T>> _withoutEmptyLists<T>(Map<String, List<T>> lists) =>
    <String, List<T>>{
      for (final MapEntry<String, List<T>> entry in lists.entries)
        if (entry.value.isNotEmpty) entry.key: entry.value,
    };

class ReadyHandler {
  ReadyHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  Future<void> handleReady(ReadyEvent event) async {
    final String? expectedUserId = _gateway.resolveCurrentUserId?.call();
    if (expectedUserId != null && expectedUserId != event.user.id) {
      throw StateError(
        'READY for ${event.user.id} does not match account $expectedUserId',
      );
    }
    _ctx.presenceUpdateBatcher.discardPendingPresences();
    final Stopwatch readyStopwatch = Stopwatch()..start();
    final bool isSameUserReconnect =
        _ctx.hasCommittedReady &&
        _ctx.lastReadyUserId != null &&
        _ctx.lastReadyUserId == event.user.id;
    final bool diffAgainstCache =
        isSameUserReconnect ||
        (!_ctx.hasCommittedReady &&
            await (_gateway.isCacheOwnedBy?.call(event.user.id) ??
                Future.value(false)));
    final bool shouldFullWipe = !diffAgainstCache;
    final String readyMode = shouldFullWipe
        ? 'full'
        : (isSameUserReconnect ? 'incremental' : 'cache');
    if (!isSameUserReconnect) {
      _ctx.emit(_gateway.onSessionChanging);
    }
    _gateway.stageChannelIndex?.clear();
    for (final GuildCreateData guild in event.guilds) {
      _gateway.stageChannelIndex?.replaceGuild(guild.guild.id, guild.channels);
    }
    talker.info(
      '[Gateway] READY received (session: ${event.sessionId}),'
      ' guilds: ${event.guilds.length}'
      ', unavailable: ${event.unavailableGuilds.length}'
      ', DMs: ${event.privateChannels.length}'
      ', relationships: ${event.relationships.length}'
      ', presences: ${event.presences.length}'
      ', readStates: ${event.readStates.length}'
      ', dropped: ${event.droppedItems}'
      ', user: ${event.user.id}'
      ', mode: $readyMode',
    );

    _ctx.sessionUserId = event.user.id;
    _ctx.emit(
      () => _gateway.onAuthSessionIdHashChanged?.call(event.authSessionIdHash),
    );

    final readStatesByChannelId = <String, GatewayReadState>{
      for (final readState in event.readStates) readState.id: readState,
    };
    final Map<String, List<String>> prunedGuilds = <String, List<String>>{};
    final List<String> prunedChannelIds = <String>[];

    _gateway.readStateWriteBatcher?.clearAll();

    var clearsMs = 0;
    var guildsMs = 0;
    var fanoutMs = 0;
    var accountDataMs = 0;
    var readstatesMs = 0;
    var settingsMs = 0;

    final bool keepCachedMessages =
        shouldFullWipe &&
        await _gateway.database.userSettingsDao.getSettings(event.user.id) !=
            null;
    final bool trimCachedMessages =
        keepCachedMessages || (diffAgainstCache && !isSameUserReconnect);
    final Set<String> localGuildIdsBeforeReady = diffAgainstCache
        ? (await _gateway.database.guildDao.getServers())
              .map((row) => row.id)
              .toSet()
        : const <String>{};

    final Stopwatch parsePhase = Stopwatch()..start();
    final ReadyGuildRows readyRows = readyGuildRowsFor(event);
    guildsMs = parsePhase.elapsedMilliseconds;
    await _gateway.database.transaction(() async {
      final Stopwatch phase = Stopwatch()..start();
      if (shouldFullWipe) {
        await _gateway.database.userDao.clearAll();
        await _gateway.database.guildDao.clearAll();
        await _gateway.database.channelDao.clearAll();
        await _gateway.database.dmChannelDao.clearAll();
        await _gateway.database.memberDao.clearAll();
        await _gateway.database.roleDao.clearAll();
        await _gateway.database.relationshipDao.clearAll();
        await _gateway.database.readStateDao.clearAll();
        await _gateway.database.userSettingsDao.clearAll();
        await _gateway.database.userGuildSettingsDao.clearAll();
        await _gateway.database.userNotesDao.clearAll();
        await _gateway.database.pinnedDmsDao.clearAll();
        await _gateway.database.favoriteMemesDao.clearAll();
        await _gateway.database.rtcRegionsDao.clearAll();
        await _gateway.database.guildEmojiDao.clearAll();
        await _gateway.database.guildStickerDao.clearAll();
        if (!keepCachedMessages) {
          await _gateway.database.messageDao.clearAll();
          await _gateway.database.notificationDao.clearMentionFeed();
        }
        await _gateway.database.threadDao.clearAll();
      }
      clearsMs = phase.elapsedMilliseconds;

      final List<PresenceUpdateRecord> readyPresences = <PresenceUpdateRecord>[
        (
          userId: event.user.id,
          status: event.userSettings?.status ?? 'online',
          customStatus: serializeCustomStatus(event.userSettings?.customStatus),
          mobile: isFluxerNativeMobileOs,
        ),
      ];
      await _gateway.database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
        db.UsersCompanion.insert(
          id: event.user.id,
          username: event.user.username,
          discriminator: Value(event.user.discriminator),
          globalName: Value(event.user.globalName),
          avatar: Value(event.user.avatar),
          avatarColor: Value(event.user.avatarColor),
          mentionFlags: Value(
            readMentionReplyFlags(
              mentionReplyFlags: event.user.mentionReplyFlags,
              mentionFlags: event.user.mentionFlags,
            ),
          ),
          bot: Value(event.user.bot ?? false),
          system: Value(event.user.system ?? false),
          memberSince: Value(dateTimeFromUserSnowflakeOrNull(event.user.id)),
          bio: Value(event.user.bio),
          pronouns: Value(event.user.pronouns),
          accentColor: Value(event.user.accentColor),
          banner: Value(event.user.banner),
          premiumBadgeHidden: Value(event.user.premiumBadgeHidden),
          premiumBadgeMasked: Value(event.user.premiumBadgeMasked),
          premiumBadgeTimestampHidden: Value(
            event.user.premiumBadgeTimestampHidden,
          ),
          premiumBadgeSequenceHidden: Value(
            event.user.premiumBadgeSequenceHidden,
          ),
          operatorPassBadgeHidden: Value(event.user.operatorPassBadgeHidden),
          operatorPassBadgeTimestampHidden: Value(
            event.user.operatorPassBadgeTimestampHidden,
          ),
          operatorPassBadgeCountHidden: Value(
            event.user.operatorPassBadgeCountHidden,
          ),
          hiddenProfileBadgesJson: Value(
            jsonEncode(event.user.hiddenProfileBadges),
          ),
        ),
      ]);

      if (readyRows.cachedUsers.isNotEmpty) {
        await _gateway.database.userDao.upsertUsers(readyRows.cachedUsers);
      }

      if (readyRows.servers.isNotEmpty) {
        phase
          ..reset()
          ..start();
        await _gateway.database.guildDao.upsertServers(readyRows.servers);
        if (readyRows.channels.isNotEmpty) {
          await _gateway.database.channelDao.upsertChannelsMerged(
            readyRows.channels,
            authoritativeTails: true,
          );
        }
        if (readyRows.roles.isNotEmpty) {
          await _gateway.database.roleDao.upsertRoles(readyRows.roles);
        }
        if (readyRows.memberUsers.isNotEmpty) {
          await _gateway.database.userDao.upsertUsers(readyRows.memberUsers);
        }
        if (readyRows.members.isNotEmpty) {
          await _gateway.database.memberDao.upsertMembers(readyRows.members);
        }
        final Map<String, List<String>> staleThreadIds = await _gateway
            .database
            .threadDao
            .reconcileJoinedForGuilds(readyRows.joinedThreads);
        for (final MapEntry<String, List<String>> entry
            in staleThreadIds.entries) {
          _ctx.guilds.forgetThreads(entry.value, guildId: entry.key);
        }
        await _gateway.database.guildEmojiDao.replaceForGuilds(
          diffAgainstCache
              ? readyRows.emojis
              : _withoutEmptyLists(readyRows.emojis),
        );
        await _gateway.database.guildStickerDao.replaceForGuilds(
          diffAgainstCache
              ? readyRows.stickers
              : _withoutEmptyLists(readyRows.stickers),
        );

        if (diffAgainstCache) {
          prunedChannelIds.addAll(
            (await _ctx.guilds.pruneGuildSnapshots(
              channelIdsByGuildId: readyRows.channelIdsByGuildId,
              roleIdsByGuildId: readyRows.roleIdsByGuildId,
            )).channelIds,
          );
        }

        fanoutMs = phase.elapsedMilliseconds;
      }

      if (diffAgainstCache) {
        final readyGuildIds = <String>{
          for (final GuildCreateData guild in event.guilds) guild.guild.id,
          for (final ReadyUnavailableGuild guild in event.unavailableGuilds)
            guild.id,
        };
        final Set<String> localIdsNow =
            (await _gateway.database.guildDao.getServers())
                .map((row) => row.id)
                .toSet();
        prunedGuilds.addAll(
          await removeGuildsNotInLocalDb(
            _gateway.database,
            guildIdsKeptAfterMembershipSync(
              apiGuildIds: readyGuildIds,
              localGuildIdsBeforeFetch: localGuildIdsBeforeReady,
              localGuildIdsAfterUpsert: localIdsNow,
            ),
          ),
        );
      }

      phase
        ..reset()
        ..start();
      if (event.privateChannels.isNotEmpty) {
        final dmCompanions = <db.DmChannelsCompanion>[];
        final recipientUsers = <db.UsersCompanion>[];
        for (final ch in event.privateChannels) {
          final companion = dmChannelCompanionFromChannelResponse(
            ch,
            unreadCount: readStatesByChannelId[ch.id]?.mentionCount ?? 0,
          );
          if (companion == null) {
            continue;
          }
          for (final r in dmRecipientUsersFromChannelResponse(ch)) {
            recipientUsers.add(userFromPartialSdk(r));
          }
          dmCompanions.add(companion);
        }
        if (recipientUsers.isNotEmpty) {
          await _gateway.database.userDao.upsertUsers(recipientUsers);
        }
        if (dmCompanions.isNotEmpty) {
          await _gateway.database.dmChannelDao.upsertDmChannels(dmCompanions);
        }
      }
      await _gateway.database.dmChannelDao.upsertDmChannels([
        buildPersonalNotesDmCompanion(userId: event.user.id),
      ]);
      if (diffAgainstCache) {
        final List<String> closedDmIds = await _gateway.database.dmChannelDao
            .deleteDmChannelsNotIn(<String>{
              event.user.id,
              for (final ChannelResponse ch in event.privateChannels) ch.id,
            });
        await _gateway.database.messageDao.deleteMessagesForChannels(
          closedDmIds,
        );
        prunedChannelIds.addAll(closedDmIds);
      }

      final relUsers = <db.UsersCompanion>[];
      final relCompanions = <db.RelationshipsCompanion>[];
      for (final rel in event.relationships) {
        relUsers.add(userFromPartialSdk(rel.user));
        relCompanions.add(
          db.RelationshipsCompanion.insert(
            userId: rel.user.id,
            type: rel.type.json ?? 1,
            nickname: Value(rel.nickname),
            since: Value(rel.since),
          ),
        );
      }
      if (relUsers.isNotEmpty) {
        await _gateway.database.userDao.upsertUsers(relUsers);
      }
      await _gateway.database.relationshipDao.replaceAll(relCompanions);

      for (final p in event.presences) {
        final userId = (p['user'] as Map<String, dynamic>?)?['id'] as String?;
        final status = p['status'] as String?;
        if (userId != null && status != null) {
          readyPresences.add((
            userId: userId,
            status: status,
            customStatus: presenceCustomStatusFromMap(p),
            mobile: p['mobile'] as bool? ?? false,
          ));
        }
      }
      presenceStoreFor(_gateway.database).replaceAll(readyPresences);

      accountDataMs = phase.elapsedMilliseconds;

      phase
        ..reset()
        ..start();
      await _persistReadStates(event);

      readstatesMs = phase.elapsedMilliseconds;

      phase
        ..reset()
        ..start();
      await _persistAccountSettings(event);

      await _gateway.database.threadDao.pruneArchived(now: DateTime.now());

      if (trimCachedMessages) {
        await _gateway.database.messageDao.deleteMessagesOutsideKnownChannels();
        await _gateway.database.messageDao.keepNewestMessagesPerChannel(
          _cachedMessagesKeptPerChannel,
        );
      }

      settingsMs = phase.elapsedMilliseconds;
    });
    if (trimCachedMessages) {
      unawaited(
        _gateway.database
            .customStatement('PRAGMA optimize')
            .catchError(
              (Object e, StackTrace st) =>
                  talker.warning('[Gateway] PRAGMA optimize failed', e, st),
            ),
      );
    }

    final Stopwatch postPhase = Stopwatch()..start();
    _ctx.lastReadyUserId = event.user.id;
    _ctx.hasCommittedReady = true;
    final hydratedSettings = event.userSettings;
    final List<WebAuthnCredentialResponse>? webauthnCredentials =
        event.webauthnCredentials;
    _ctx.guilds.forgetPrunedChannels(prunedChannelIds);
    for (final MapEntry<String, List<String>> pruned in prunedGuilds.entries) {
      _ctx.guilds.forgetGuildChannels(pruned.key, pruned.value);
    }
    _ctx.emit(_gateway.onPermissionsClearAll);
    for (final MapEntry<String, List<String>> pruned in prunedGuilds.entries) {
      _ctx.emit(
        () => _gateway.onGuildPermissionsEvict?.call(pruned.key, pruned.value),
      );
    }
    _ctx.emit(() {
      if (hydratedSettings != null) {
        _gateway.onUserSettingsHydrate?.call(hydratedSettings);
      }
      if (webauthnCredentials != null) {
        _gateway.onWebauthnCredentialsUpdate?.call(webauthnCredentials);
      }
      _gateway.onUnavailableGuildsReady?.call(
        event.unavailableGuilds,
        event.guilds,
      );
      _gateway.onThreadGuildsReady?.call(
        <String>{
          for (final GuildCreateData guild in event.guilds)
            if (guild.threads != null) guild.guild.id,
        },
        <String>{
          for (final ReadyUnavailableGuild guild in event.unavailableGuilds)
            guild.id,
        },
      );
      _gateway.onStageChannelsReady?.call(
        supported: event.stageChannels,
        guilds: event.guilds,
      );
      _gateway.onFavoritesReady?.call(event.favorites);
      _gateway.onReady?.call();
      final List<VoiceState> readyVoiceStates =
          _gateway.stageChannelIndex?.filterStored(
            readyRows.voiceStates,
            _ctx.selfUserId,
          ) ??
          readyRows.voiceStates;
      if (readyVoiceStates.isNotEmpty) {
        _gateway.onVoiceStatesBulk?.call(readyVoiceStates);
      }
    });
    final int postMs = postPhase.elapsedMilliseconds;

    talker
      ..info(
        '[Gateway] READY transaction committed successfully in '
        '${readyStopwatch.elapsedMilliseconds}ms',
      )
      ..info(
        '[Gateway] READY split: '
        'guilds=${guildsMs}ms clears=${clearsMs}ms fanout=${fanoutMs}ms '
        'accountData=${accountDataMs}ms readstates=${readstatesMs}ms '
        'settings=${settingsMs}ms post=${postMs}ms '
        'total=${readyStopwatch.elapsedMilliseconds}ms '
        'guildCount=${event.guilds.length + event.unavailableGuilds.length}',
      );
  }

  Future<void> _persistReadStates(ReadyEvent event) async {
    if (event.readStates.isNotEmpty) {
      final Map<String, db.ReadState> existingByChannelId =
          <String, db.ReadState>{
            for (final db.ReadState row
                in await _gateway.database.readStateDao.getReadStates())
              row.channelId: row,
          };
      final List<db.ReadStatesCompanion> changedReadStates =
          <db.ReadStatesCompanion>[];
      for (final rs in event.readStates) {
        final db.ReadState? existing = existingByChannelId[rs.id];
        final manualMark = existing?.manual ?? false;
        final keepManual =
            manualMark &&
            compareSnowflakeIds(rs.lastMessageId, existing?.lastMessageId) <= 0;
        final String? sticky = keepManual
            ? existing?.stickyUnreadMessageId
            : null;
        final String? outstandingAck = keepManual
            ? null
            : _gateway.ackBatcher?.outstandingAck(rs.id);
        final bool localAckAhead =
            compareSnowflakeIds(outstandingAck, rs.lastMessageId) > 0;
        final String? lastMessageId = localAckAhead
            ? outstandingAck
            : rs.lastMessageId;
        final int mentionCount = localAckAhead ? 0 : rs.mentionCount;
        final db.ReadStatesCompanion companion = db.ReadStatesCompanion(
          channelId: Value(rs.id),
          lastMessageId: Value(lastMessageId),
          mentionCount: Value(mentionCount),
          lastPinTimestamp: Value(rs.lastPinTimestamp),
          manual: Value(keepManual),
          stickyUnreadMessageId: Value(sticky),
          version: Value(rs.version),
          flags: Value(rs.flags),
        );
        if (!readStateCompanionMatchesPersisted(existing, companion)) {
          changedReadStates.add(companion);
        }
        _gateway.readStateWriteBatcher?.adoptPersisted(
          channelId: rs.id,
          lastMessageId: lastMessageId,
          mentionCount: mentionCount,
          manual: keepManual,
          stickyUnreadMessageId: sticky,
          lastPinTimestamp: rs.lastPinTimestamp,
          version: rs.version,
          flags: rs.flags,
        );
        existingByChannelId[rs.id] = db.ReadState(
          channelId: rs.id,
          lastMessageId: lastMessageId,
          mentionCount: mentionCount,
          lastPinTimestamp: rs.lastPinTimestamp,
          manual: keepManual,
          stickyUnreadMessageId: sticky,
          version: rs.version,
          flags: rs.flags,
        );
      }
      await _gateway.database.readStateDao.upsertReadStates(changedReadStates);
    }
  }

  Future<void> _persistAccountSettings(ReadyEvent event) async {
    final userSettings = event.userSettings;
    if (userSettings != null) {
      await _gateway.database.userSettingsDao.upsertSettings(
        db.UserSettingsTableCompanion(
          userId: Value(event.user.id),
          data: Value(jsonEncode(userSettings.toJson())),
        ),
      );
    }

    final guildSettings = event.userGuildSettings;
    if (guildSettings != null) {
      await _gateway.database.userGuildSettingsDao.clearAll();
      await _gateway.database.userGuildSettingsDao
          .upsertAll(<db.UserGuildSettingsTableCompanion>[
            for (final gs in guildSettings)
              db.UserGuildSettingsTableCompanion(
                guildId: Value(gs.guildId ?? '@me'),
                data: Value(jsonEncode(gs.toJson())),
              ),
          ]);
    }

    final notes = event.notes;
    if (notes != null) {
      await _gateway.database.userNotesDao.replaceAll(
        notes.entries
            .map(
              (e) => db.UserNotesTableCompanion(
                targetUserId: Value(e.key),
                content: Value(e.value),
              ),
            )
            .toList(),
      );
    }

    final pinnedDms = event.pinnedDms;
    if (pinnedDms != null) {
      final companions = <db.PinnedDmsTableCompanion>[
        for (var i = 0; i < pinnedDms.length; i++)
          db.PinnedDmsTableCompanion(
            channelId: Value(pinnedDms[i]),
            position: Value(i),
          ),
      ];
      await _gateway.database.pinnedDmsDao.replaceAll(companions);
    }

    final favoriteMemes = event.favoriteMemes;
    if (favoriteMemes != null) {
      await _gateway.database.favoriteMemesDao.replaceAll(
        favoriteMemeCompanions(favoriteMemes),
      );
    }

    final rtcRegions = event.rtcRegions;
    if (rtcRegions != null) {
      await _gateway.database.rtcRegionsDao.clearAll();
      await _gateway.database.batch((Batch b) {
        for (final region in rtcRegions) {
          final id = region['id'] as String?;
          if (id == null) {
            continue;
          }
          b.insert(
            _gateway.database.rtcRegionsTable,
            db.RtcRegionsTableCompanion(
              id: Value(id),
              data: Value(jsonEncode(region)),
            ),
            mode: InsertMode.insertOrReplace,
          );
        }
      });
    }
  }
}
