import 'dart:async';

import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/callbacks.dart';
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/message_mention_context_cache.dart';
import 'package:fluxer_app/core/gateway/stage_channel_index.dart';
import 'package:fluxer_app/core/observability/fluxer_observability.dart';
import 'package:fluxer_app/core/permissions/thread_permissions.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/data/ack_batcher.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/chat/data/message_write_batcher.dart';
import 'package:fluxer_app/features/chat/data/reaction_write_batcher.dart';
import 'package:fluxer_app/features/notifications/data/mention_feed_write_batcher.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_type.dart' as sdk_channel_type;

export 'package:fluxer_app/core/gateway/callbacks.dart';

class GatewayEventHandler {
  GatewayEventHandler({
    required this.database,
    this.readStateRepository,
    this.readStateWriteBatcher,
    this.ackBatcher,
    this.messageMentionContextCache,
    this.messageWriteBatcher,
    this.channelLastMessageIndex,
    this.stageChannelIndex,
    this.mentionFeedWriteBatcher,
    this.resolveMentionFilters,
    this.reactionWriteBatcher,
    this.currentUserId,
    this.isAutoAckActive,
    this.isAtLiveTail,
    this.loadedTailBehindServer,
    this.onReady,
    this.onResumed,
    this.onTypingStart,
    this.onTypingClear,
    this.onVoiceStateUpdate,
    this.onVoiceStatesBulk,
    this.onPassiveVoiceStates,
    this.onGuildVoiceStatesSnapshot,
    this.onGuildVoiceEnded,
    this.onVoiceServerUpdate,
    this.onVoiceServerP2pUpdate,
    this.onVoiceServerFluxerUpdate,
    this.onStreamCreate,
    this.onStreamServerUpdate,
    this.onStreamDelete,
    this.onVoiceSignal,
    this.onStageChannelsReady,
    this.onStageGuildCreate,
    this.onStageGuildUpdate,
    this.onStageGuildDelete,
    this.onStageChannelDelete,
    this.onStageChannelCreate,
    this.onStageVoiceStateNoted,
    this.onStageInstanceUpsert,
    this.onStageInstanceDelete,
    this.onStageCounts,
    this.onStageAudienceListUpdate,
    this.onStageVoiceStatesSync,
    this.onVoiceJoinQueued,
    this.onGatewayError,
    this.onCallCreate,
    this.onCallUpdate,
    this.onCallDelete,
    this.onInviteCreate,
    this.onInviteDelete,
    this.onGuildPermissionsChanged,
    this.onGuildPermissionsEvict,
    this.onGuildRemove,
    this.onThreadGuildsReady,
    this.onGuildThreadsActive,
    this.onChannelPermissionChanged,
    this.onChannelDelete,
    this.onPermissionsClearAll,
    this.onMessageCreate,
    this.onMessageUpdate,
    this.onMessageDelete,
    this.onMessageDeleteBulk,
    this.onMessageReactionChange,
    this.onMessagePollChange,
    this.onPollOwnVotes,
    this.onPollAnswerlessVotes,
    this.onOwnMessageCreated,
    this.onMessageAcked,
    this.onRelationshipsChanged,
    this.onAuthSessionChange,
    this.onAuthSessionIdHashChanged,
    this.onStaticClientSessionId,
    this.onConnectionsUpdate,
    this.onWebauthnCredentialsUpdate,
    this.onUserSettingsHydrate,
    this.onCurrentUserUpdate,
    this.onSessionChanging,
    this.isCacheOwnedBy,
    this.onUnavailableGuildsReady,
    this.onGuildAvailabilityChanged,
    this.onGuildAvailable,
    this.onMembersChunk,
    this.onGuildMembersSeen,
    this.onMemberListUpdate,
    this.onGuildCountsUpdate,
    this.onChannelMemberCountsUpdate,
    this.onGuildBanAdd,
    this.onGuildBanRemove,
    this.onWebhooksUpdate,
    this.onEntranceSoundPlay,
    this.onSoundboardEvent,
    this.resolveParentThreadActor,
    this.openChannelIds,
    this.onThreadMemberListUpdate,
    this.onForumUnreads,
    this.onGuildChannelUpdated,
    this.onOperatorPassUpdate,
    this.onFavoritesReady,
    this.onFavoriteItemCreate,
    this.onFavoriteItemsChange,
    this.onFavoriteItemDelete,
    this.onFavoritesStateUpdate,
    this.onSavedMessageItemCreate,
    this.onSavedMessageItemUpdate,
    this.onSavedMessageItemDelete,
    this.resolveCurrentUserId,
    this.onGuildDegradedChanged,
  }) {
    final ReactionWriteBatcher? batcher = reactionWriteBatcher;
    if (batcher == null) {
      return;
    }
    batcher.onFlush =
        (String channelId, String messageId, String reactionsJson) {
          _ctx.emit(
            () => onMessageReactionChange?.call(
              channelId,
              messageId,
              reactionsJson: reactionsJson,
            ),
          );
        };
  }

  final db.FluxerDatabase database;

  final ReadStateRepository? readStateRepository;

  final ReadStateWriteBatcher? readStateWriteBatcher;

  final AckBatcher? ackBatcher;

  final MessageMentionContextCache? messageMentionContextCache;

  final MessageWriteBatcher? messageWriteBatcher;

  final ChannelLastMessageIndex? channelLastMessageIndex;

  final StageChannelIndex? stageChannelIndex;

  final MentionFeedWriteBatcher? mentionFeedWriteBatcher;

  final MentionFilters Function()? resolveMentionFilters;

  final ReactionWriteBatcher? reactionWriteBatcher;

  final String? currentUserId;

  final bool Function(String channelId)? isAutoAckActive;

  final bool Function(String channelId)? isAtLiveTail;

  final bool Function({
    required String channelId,
    required String messageId,
    required String? previousChannelLastMessageId,
  })?
  loadedTailBehindServer;

  final ReadyCallback? onReady;

  final ReadyCallback? onResumed;

  final TypingCallback? onTypingStart;

  final TypingCallback? onTypingClear;

  final VoiceStateCallback? onVoiceStateUpdate;

  final VoiceBulkCallback? onVoiceStatesBulk;

  final VoiceBulkCallback? onPassiveVoiceStates;

  final GuildVoiceStatesSnapshotCallback? onGuildVoiceStatesSnapshot;

  final void Function(String guildId, {required bool unavailable})?
  onGuildVoiceEnded;

  final VoiceServerUpdateCallback? onVoiceServerUpdate;

  final VoiceServerP2pUpdateCallback? onVoiceServerP2pUpdate;
  final VoiceServerFluxerUpdateCallback? onVoiceServerFluxerUpdate;
  final StreamCreateCallback? onStreamCreate;
  final StreamServerUpdateCallback? onStreamServerUpdate;
  final StreamDeleteCallback? onStreamDelete;

  final VoiceSignalCallback? onVoiceSignal;

  final StageChannelsReadyCallback? onStageChannelsReady;

  final StageGuildCreateCallback? onStageGuildCreate;

  final StageGuildUpdateCallback? onStageGuildUpdate;

  final GuildCallback? onStageGuildDelete;

  final GuildCallback? onStageChannelDelete;

  final GuildCallback? onStageChannelCreate;

  final VoiceStateCallback? onStageVoiceStateNoted;

  final StageInstanceCallback? onStageInstanceUpsert;

  final StageInstanceCallback? onStageInstanceDelete;

  final StageCountsCallback? onStageCounts;

  final StageAudienceListUpdateCallback? onStageAudienceListUpdate;

  final StageVoiceStatesSyncCallback? onStageVoiceStatesSync;

  final VoiceJoinQueuedCallback? onVoiceJoinQueued;

  final GatewayErrorCallback? onGatewayError;

  final CallCreateCallback? onCallCreate;

  final CallUpdateCallback? onCallUpdate;

  final ChannelCallback? onCallDelete;

  final InviteCreateCallback? onInviteCreate;

  final InviteDeleteCallback? onInviteDelete;

  final GuildCallback? onGuildPermissionsChanged;

  final GuildEvictCallback? onGuildPermissionsEvict;

  final GuildCallback? onGuildRemove;

  final ThreadGuildsReadyCallback? onThreadGuildsReady;

  final GuildThreadsActiveCallback? onGuildThreadsActive;

  final ChannelCallback? onChannelPermissionChanged;

  final ChannelCallback? onChannelDelete;

  final void Function()? onPermissionsClearAll;

  final MessageCreateCallback? onMessageCreate;

  final MessageUpdateCallback? onMessageUpdate;

  final MessageDeleteCallback? onMessageDelete;

  final MessageDeleteBulkCallback? onMessageDeleteBulk;

  final MessageReactionChangeCallback? onMessageReactionChange;

  final MessagePollChangeCallback? onMessagePollChange;

  final PollOwnVotesCallback? onPollOwnVotes;

  final PollAnswerlessVotesCallback? onPollAnswerlessVotes;

  final void Function(String channelId, DateTime sentAt)? onOwnMessageCreated;

  final void Function(String channelId, {required bool manual})? onMessageAcked;

  final void Function()? onRelationshipsChanged;

  final AuthSessionChangeCallback? onAuthSessionChange;

  final void Function(String? idHash)? onAuthSessionIdHashChanged;

  final void Function(String? sessionId)? onStaticClientSessionId;

  final ConnectionsUpdateCallback? onConnectionsUpdate;

  final WebauthnCredentialsUpdateCallback? onWebauthnCredentialsUpdate;

  final UserSettingsHydrateCallback? onUserSettingsHydrate;

  final CurrentUserUpdateCallback? onCurrentUserUpdate;

  final SessionChangingCallback? onSessionChanging;

  final Future<bool> Function(String userId)? isCacheOwnedBy;

  final UnavailableGuildsReadyCallback? onUnavailableGuildsReady;

  final GuildAvailabilityChangedCallback? onGuildAvailabilityChanged;

  final GuildAvailableCallback? onGuildAvailable;

  final GuildMembersChunkCallback? onMembersChunk;

  final GuildMembersSeenCallback? onGuildMembersSeen;

  final GuildMemberListUpdateCallback? onMemberListUpdate;

  final GuildCountsUpdateCallback? onGuildCountsUpdate;

  final ChannelMemberCountsUpdateCallback? onChannelMemberCountsUpdate;

  final GuildBanCallback? onGuildBanAdd;

  final GuildBanCallback? onGuildBanRemove;

  final WebhooksUpdateCallback? onWebhooksUpdate;

  final EntranceSoundPlayCallback? onEntranceSoundPlay;

  final SoundboardEventCallback? onSoundboardEvent;

  final ThreadActor? Function(String guildId, String parentId)?
  resolveParentThreadActor;

  final Set<String> Function()? openChannelIds;

  final ThreadMemberListUpdateCallback? onThreadMemberListUpdate;

  final ForumUnreadsCallback? onForumUnreads;

  final ChannelCallback? onGuildChannelUpdated;

  final OperatorPassUpdateCallback? onOperatorPassUpdate;

  final FavoritesReadyCallback? onFavoritesReady;

  final FavoriteItemCreateCallback? onFavoriteItemCreate;

  final FavoriteItemsChangeCallback? onFavoriteItemsChange;

  final FavoriteItemDeleteCallback? onFavoriteItemDelete;

  final FavoritesStateUpdateCallback? onFavoritesStateUpdate;

  final SavedMessageItemCallback? onSavedMessageItemCreate;

  final SavedMessageItemCallback? onSavedMessageItemUpdate;

  final SavedMessageItemDeleteCallback? onSavedMessageItemDelete;

  final String? Function()? resolveCurrentUserId;

  final GuildDegradedCallback? onGuildDegradedChanged;

  void dispose() {
    _ctx.disposed = true;
    _ctx.presenceUpdateBatcher.dispose();
  }

  Future<void> handle(GatewayEvent event) async {
    if (_ctx.disposed) {
      return;
    }
    switch (event) {
      case ReadyEvent():
        await FluxerObservability.instance.traceAsync(
          'gateway.ready.apply',
          () => _ctx.ready.handleReady(event),
        );
      case ResumedEvent():
        talker.info('[Gateway] RESUMED');
        _ctx.emit(onResumed ?? onReady);
      case MessageCreateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_CREATE: ${event.message.channelId}',
          ),
        );
        await _ctx.messages.handleMessageCreate(event);
      case MessageUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] MESSAGE_UPDATE: ${event.message.id}'),
        );
        await _ctx.messages.handleMessageUpdate(event);
      case MessageDeleteEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] MESSAGE_DELETE: ${event.messageId}'),
        );
        await _ctx.messages.handleMessageDelete(event);
      case TypingStartEvent():
        _ctx.members.handleTypingStart(event);
      case PresenceUpdateEvent():
        _ctx.members.handlePresenceUpdate(event);
      case GuildMemberAddEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBER_ADD: ${event.member.user.id}'
            ' → ${event.guildId}',
          ),
        );
        await _ctx.members.handleMemberUpsert(event.guildId, event.member);
        if (event.member.user.id == _ctx.selfUserId) {
          _ctx.emit(() => onGuildPermissionsChanged?.call(event.guildId));
        }
      case GuildMemberUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBER_UPDATE: ${event.member.user.id}'
            ' → ${event.guildId}',
          ),
        );
        await _ctx.members.handleMemberUpsert(event.guildId, event.member);
        if (event.member.user.id == _ctx.selfUserId) {
          messageMentionContextCache?.invalidateGuild(event.guildId);
          _ctx.emit(() => onGuildPermissionsChanged?.call(event.guildId));
        }
      case GuildMemberRemoveEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBER_REMOVE: ${event.userId}'
            ' → ${event.guildId}',
          ),
        );
        await _ctx.members.handleMemberRemove(event);
      case ChannelCreateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_CREATE: ${event.channel.id}'),
        );
        await _ctx.channels.handleChannelUpsert(event.channel);
        if (event.channel.type ==
            sdk_channel_type.ChannelType.guildStageVoice) {
          _ctx.emit(() => onStageChannelCreate?.call(event.channel.id));
        }
      case ChannelUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_UPDATE: ${event.channel.id}'),
        );
        await _ctx.channels.handleChannelUpsert(event.channel);
      case ChannelDeleteEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_DELETE: ${event.channelId}'),
        );
        await _ctx.channels.handleChannelDelete(event);
      case MessageReactionAddEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_ADD: ${event.messageId}',
          ),
        );
        await _ctx.reactions.handleReactionAdd(event);
      case MessageReactionRemoveEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_REMOVE: ${event.messageId}',
          ),
        );
        await _ctx.reactions.handleReactionRemove(event);
      case MessageReactionRemoveAllEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_REMOVE_ALL: ${event.messageId}',
          ),
        );
        await _ctx.reactions.handleReactionRemoveAll(event);
      case MessageReactionRemoveEmojiEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_REMOVE_EMOJI: ${event.messageId}',
          ),
        );
        await _ctx.reactions.handleReactionRemoveEmoji(event);
      case GuildCreateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_CREATE: ${event.guild.guild.id}'),
        );
        await _ctx.guilds.handleGuildCreate(event.guild, synced: false);
      case GuildUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_UPDATE: ${event.guild.guild.id}'),
        );
        await _ctx.guilds.handleGuildUpdate(event);
      case GuildDeleteEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_DELETE: ${event.guildId}'),
        );
        await _ctx.guilds.handleGuildDelete(event);
      case RelationshipAddEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] RELATIONSHIP_ADD: ${event.relationship.user.id}',
          ),
        );
        await _ctx.user.handleRelationshipUpsert(event.relationship);
      case RelationshipUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] RELATIONSHIP_UPDATE: ${event.relationship.user.id}',
          ),
        );
        await _ctx.user.handleRelationshipUpsert(event.relationship);
      case RelationshipRemoveEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] RELATIONSHIP_REMOVE: ${event.userId}'),
        );
        await _ctx.user.handleRelationshipRemove(event);
      case UserUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] USER_UPDATE: ${event.user.id}'),
        );
        await _ctx.user.handleUserUpdate(event);
      case MessageDeleteBulkEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_DELETE_BULK: ${event.ids.length} messages',
          ),
        );
        await _ctx.messages.handleMessageDeleteBulk(event);
      case MessageAckEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] MESSAGE_ACK: ${event.channelId}'),
        );
        await _ctx.readState.handleMessageAck(event);
      case MessageReactionAddManyEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_ADD_MANY: ${event.messageId}',
          ),
        );
        await _ctx.reactions.handleReactionAddMany(event);
      case MessagePollVoteAddEvent(
        :final channelId,
        :final messageId,
        :final vote,
      ):
        await _ctx.reactions.handlePollVotes(
          channelId,
          messageId,
          <GatewayPollVote>[vote],
          isAdd: true,
        );
      case MessagePollVoteRemoveEvent(
        :final channelId,
        :final messageId,
        :final vote,
      ):
        await _ctx.reactions.handlePollVotes(
          channelId,
          messageId,
          <GatewayPollVote>[vote],
          isAdd: false,
        );
      case MessagePollVoteAddManyEvent(
        :final channelId,
        :final messageId,
        :final votes,
      ):
        await _ctx.reactions.handlePollVotes(
          channelId,
          messageId,
          votes,
          isAdd: true,
        );
      case MessagePollVoteRemoveManyEvent(
        :final channelId,
        :final messageId,
        :final votes,
      ):
        await _ctx.reactions.handlePollVotes(
          channelId,
          messageId,
          votes,
          isAdd: false,
        );
      case MessagePollOwnVotesUpdateEvent(
        :final channelId,
        :final messageId,
        :final answerIds,
      ):
        _ctx.emit(() => onPollOwnVotes?.call(channelId, messageId, answerIds));
      case ChannelUpdateBulkEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_UPDATE_BULK: ${event.channels.length} channels',
          ),
        );
        await _ctx.channels.handleChannelUpdateBulk(event.channels);
      case ChannelPinsUpdateEvent():
        logGatewayDebug(
          () =>
              talker.debug('[Gateway] CHANNEL_PINS_UPDATE: ${event.channelId}'),
        );
        await database.channelDao.updateLastPinTimestamp(
          event.channelId,
          event.lastPinTimestamp,
        );
      case ChannelPinsAckEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_PINS_ACK: ${event.channelId}'),
        );
        await database.readStateDao.updatePinTimestamp(
          event.channelId,
          event.timestamp,
        );
      case ChannelRecipientAddEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_RECIPIENT_ADD: ${event.channelId}',
          ),
        );
        await database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
          userFromPartialSdk(event.user),
        ]);
        await database.dmChannelDao.addRecipientId(
          event.channelId,
          event.user.id,
        );
      case ChannelRecipientRemoveEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_RECIPIENT_REMOVE: ${event.channelId}',
          ),
        );
        if (event.user.id == _ctx.selfUserId) {
          await database.dmChannelDao.deleteDmChannel(event.channelId);
        } else {
          await database.dmChannelDao.removeRecipientId(
            event.channelId,
            event.user.id,
          );
        }
      case PassiveUpdatesEvent():
        await _ctx.readState.handlePassiveUpdates(event);
      case GuildRoleCreateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_ROLE_CREATE: ${event.role.id}'),
        );
        await _ctx.guilds.handleRoleUpsert(event.guildId, event.role);
      case GuildRoleUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_ROLE_UPDATE: ${event.role.id}'),
        );
        await _ctx.guilds.handleRoleUpsert(event.guildId, event.role);
      case GuildRoleDeleteEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_ROLE_DELETE: ${event.roleId}'),
        );
        await _ctx.guilds.handleRoleDelete(event);
      case GuildRoleUpdateBulkEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_ROLE_UPDATE_BULK: ${event.roles.length} roles',
          ),
        );
        await _ctx.guilds.handleRoleUpdateBulk(event);
      case GuildBanAddEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_BAN_ADD: ${event.guildId}'),
        );
        _ctx.emit(() => onGuildBanAdd?.call(event.guildId, event.userId));
      case GuildBanRemoveEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_BAN_REMOVE: ${event.guildId}'),
        );
        _ctx.emit(() => onGuildBanRemove?.call(event.guildId, event.userId));
      case GuildAuditLogEntryCreateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_AUDIT_LOG_ENTRY_CREATE: ${event.guildId}',
          ),
        );
      case RateLimitedEvent():
        talker.warning(
          '[Gateway] RATE_LIMITED: opcode ${event.opcode}, '
          'retry after ${event.retryAfter.inMilliseconds}ms',
        );
      case GuildEmojisUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_EMOJIS_UPDATE: ${event.guildId}'
            ' (${event.emojis.length})',
          ),
        );
        await _ctx.guilds.handleGuildEmojisUpdate(event);
      case GuildStickersUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_STICKERS_UPDATE: ${event.guildId}'
            ' (${event.stickers.length})',
          ),
        );
        await _ctx.guilds.handleGuildStickersUpdate(event);
      case GuildSyncEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_SYNC: ${event.guild.guild.id}'),
        );
        await _ctx.guilds.handleGuildCreate(event.guild, synced: true);
      case GuildMembersChunkEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBERS_CHUNK: ${event.guildId}'
            ' (${event.members.length})',
          ),
        );
        await _ctx.members.handleMembersChunk(event);
      case GuildMemberListUpdateEvent():
        _ctx.emit(() => onMemberListUpdate?.call(event));
      case GuildHealthUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_HEALTH_UPDATE: ${event.guildId}'
            ' degraded=${event.degraded}',
          ),
        );
        if (await database.guildDao.getServerById(event.guildId) != null) {
          _ctx.emit(
            () => onGuildDegradedChanged?.call(
              event.guildId,
              degraded: event.degraded,
            ),
          );
        }
      case GuildCountsUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_COUNTS_UPDATE: ${event.counts.length}',
          ),
        );
        await _ctx.guilds.handleGuildCountsUpdate(event);
      case ChannelMemberCountsUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_MEMBER_COUNTS_UPDATE: ${event.counts.length}',
          ),
        );
        _ctx.emit(() => onChannelMemberCountsUpdate?.call(event));
      case PresenceUpdateBulkEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] PRESENCE_UPDATE_BULK: ${event.presences.length}',
          ),
        );
        _ctx.members.handlePresenceUpdateBulk(event);
      case VoiceStateUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] VOICE_STATE_UPDATE: ${event.state.userId}'
            ' → ${event.state.channelId}',
          ),
        );
        final String? voiceGuildId = event.state.guildId;
        final GuildMemberResponse? voiceMember = event.member;
        if (voiceGuildId != null && voiceMember != null) {
          await _ctx.members.hydrateMemberIfMissing(voiceGuildId, voiceMember);
        }
        final VoiceState rawVoiceState = event.state;
        _ctx.emit(() => onStageVoiceStateNoted?.call(rawVoiceState));
        final VoiceState storedVoiceState = _ctx.stage.storedStageVoiceState(
          event.state,
        );
        _ctx.emit(() => onVoiceStateUpdate?.call(storedVoiceState));
      case final VoiceServerUpdateEvent e:
        talker.info(
          '[Gateway] VOICE_SERVER_UPDATE guildId=${e.guildId} '
          'channelId=${e.channelId}',
        );
        _ctx.emit(() => onVoiceServerUpdate?.call(e));
      case final VoiceServerP2pUpdateEvent e:
        talker.info(
          '[Gateway] VOICE_SERVER_UPDATE p2p guildId=${e.guildId} '
          'channelId=${e.channelId}',
        );
        _ctx.emit(() => onVoiceServerP2pUpdate?.call(e));
      case final VoiceServerFluxerUpdateEvent e:
        talker.info(
          '[Gateway] VOICE_SERVER_UPDATE fluxer_voice guildId=${e.guildId} '
          'channelId=${e.channelId}',
        );
        _ctx.emit(() => onVoiceServerFluxerUpdate?.call(e));
      case final StreamCreateEvent e:
        _ctx.emit(() => onStreamCreate?.call(e));
      case final StreamServerUpdateEvent e:
        _ctx.emit(() => onStreamServerUpdate?.call(e));
      case final StreamDeleteEvent e:
        _ctx.emit(() => onStreamDelete?.call(e));
      case final VoiceSignalEvent e:
        _ctx.emit(() => onVoiceSignal?.call(e));
      case StageInstanceCreateEvent():
        _ctx.emit(() => onStageInstanceUpsert?.call(event.instance));
      case StageInstanceUpdateEvent():
        _ctx.emit(() => onStageInstanceUpsert?.call(event.instance));
      case StageInstanceDeleteEvent():
        _ctx.emit(() => onStageInstanceDelete?.call(event.instance));
      case StageCountsUpdateEvent():
        _ctx.emit(
          () => onStageCounts?.call(event.guildId, <GatewayStageCounts>[
            event.counts,
          ]),
        );
      case StageAudienceListUpdateEvent():
        unawaited(_ctx.stage.cacheStageAudienceUsers(event));
        _ctx.emit(() => onStageAudienceListUpdate?.call(event));
      case StageVoiceStatesSyncEvent():
        _ctx.stage.handleStageVoiceStatesSync(event);
      case VoiceJoinQueuedEvent():
        talker.info(
          '[Gateway] VOICE_JOIN_QUEUED channelId=${event.channelId} '
          'retryAfterMs=${event.retryAfterMs}',
        );
        _ctx.emit(() => onVoiceJoinQueued?.call(event));
      case CallCreateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CALL_CREATE: ${event.channelId}'),
        );
        _ctx.emit(() => onCallCreate?.call(event));
      case CallUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CALL_UPDATE: ${event.channelId}'),
        );
        _ctx.emit(() => onCallUpdate?.call(event));
      case CallDeleteEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] CALL_DELETE: ${event.channelId}'),
        );
        _ctx.emit(() => onCallDelete?.call(event.channelId));
      case EntranceSoundPlayEvent():
        logGatewayDebug(
          () =>
              talker.debug('[Gateway] ENTRANCE_SOUND_PLAY: ${event.channelId}'),
        );
        _ctx.emit(() => onEntranceSoundPlay?.call(event));
      case UserSettingsUpdateEvent():
        logGatewayDebug(() => talker.debug('[Gateway] USER_SETTINGS_UPDATE'));
        await _ctx.user.handleUserSettingsUpdate(event);
      case UserGuildSettingsUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] USER_GUILD_SETTINGS_UPDATE: ${event.guildId}',
          ),
        );
        await _ctx.user.handleUserGuildSettingsUpdate(event);
      case UserPinnedDmsUpdateEvent():
        logGatewayDebug(() => talker.debug('[Gateway] USER_PINNED_DMS_UPDATE'));
        await _ctx.user.handleUserPinnedDmsUpdate(event);
      case UserNoteUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] USER_NOTE_UPDATE: ${event.userId}'),
        );
        await _ctx.user.handleUserNoteUpdate(event);
      case UserConnectionsUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] USER_CONNECTIONS_UPDATE'),
        );
        _ctx.user.handleUserConnectionsUpdate(event);
      case WebauthnCredentialsUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] WEBAUTHN_CREDENTIALS_UPDATE'),
        );
        _ctx.emit(() => onWebauthnCredentialsUpdate?.call(event.credentials));
      case AuthSessionChangeEvent():
        logGatewayDebug(() => talker.debug('[Gateway] AUTH_SESSION_CHANGE'));
        _ctx.emit(() => onAuthSessionChange?.call(event));
        _ctx.emit(
          () => onAuthSessionIdHashChanged?.call(event.newAuthSessionIdHash),
        );
      case InviteCreateEvent():
        logGatewayDebug(() => talker.debug('[Gateway] INVITE_CREATE'));
        _ctx.emit(() => onInviteCreate?.call(event.data));
      case InviteDeleteEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] INVITE_DELETE: ${event.code}'),
        );
        _ctx.emit(() => onInviteDelete?.call(event.code));
      case RecentMentionDeleteEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] RECENT_MENTION_DELETE: ${event.messageId}',
          ),
        );
        await database.notificationDao.deleteMentionRow(event.messageId);
      case WebhooksUpdateEvent():
        logGatewayDebug(
          () => talker.debug('[Gateway] WEBHOOKS_UPDATE: ${event.channelId}'),
        );
        _ctx.emit(() => onWebhooksUpdate?.call(event.guildId, event.channelId));
      case FavoriteItemCreateEvent():
        logGatewayDebug(
          () =>
              talker.debug('[Gateway] FAVORITE_ITEM_CREATE: ${event.item.id}'),
        );
        _ctx.emit(() => onFavoriteItemCreate?.call(event));
      case FavoriteItemUpdateEvent():
        logGatewayDebug(
          () =>
              talker.debug('[Gateway] FAVORITE_ITEM_UPDATE: ${event.item.id}'),
        );
        _ctx.emit(
          () => onFavoriteItemsChange?.call(<FavoriteItemResponse>[
            event.item,
          ], event.version),
        );
      case FavoriteItemsUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] FAVORITE_ITEMS_UPDATE: ${event.items.length}',
          ),
        );
        _ctx.emit(
          () => onFavoriteItemsChange?.call(event.items, event.version),
        );
      case FavoriteItemDeleteEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] FAVORITE_ITEM_DELETE: ${event.itemIds.length}',
          ),
        );
        _ctx.emit(() => onFavoriteItemDelete?.call(event));
      case FavoritesStateUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] FAVORITES_STATE_UPDATE: ${event.state.version}',
          ),
        );
        _ctx.emit(() => onFavoritesStateUpdate?.call(event));
      case SavedMessageItemCreateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] FAVORITE_ITEM_CREATE bookmark: ${event.item.id}',
          ),
        );
        await database.savedMessageDao.addSavedMessage(
          event.item.source.messageId,
        );
        _ctx.emit(() => onSavedMessageItemCreate?.call(event.item));
      case SavedMessageItemUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] FAVORITE_ITEM_UPDATE bookmark: ${event.item.id}',
          ),
        );
        _ctx.emit(() => onSavedMessageItemUpdate?.call(event.item));
      case SavedMessageItemDeleteEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] FAVORITE_ITEM_DELETE bookmarks: ${event.itemIds.length}',
          ),
        );
        if (event.resync) {
          await database.savedMessageDao.clearAll();
        } else if (event.messageIds.isNotEmpty) {
          await database.savedMessageDao.removeSavedMessages(event.messageIds);
        }
        _ctx.emit(() => onSavedMessageItemDelete?.call(event));
      case SessionsReplaceEvent():
        logGatewayDebug(() => talker.debug('[Gateway] SESSIONS_REPLACE'));
      case OperatorPassUpdateEvent():
        logGatewayDebug(
          () => talker.debug(
            '[Gateway] OPERATOR_PASS_UPDATE: ${event.passes.count}',
          ),
        );
        _ctx.emit(() => onOperatorPassUpdate?.call(event.passes));
      case ThreadCreateEvent():
        await _ctx.channels.handleThreadUpsert(
          event.channel,
          newlyCreated: event.newlyCreated,
        );
      case ThreadUpdateEvent():
        await _ctx.channels.handleThreadUpsert(
          event.channel,
          newlyCreated: false,
        );
      case ThreadDeleteEvent():
        await _ctx.channels.handleThreadDelete(event);
      case ThreadListSyncEvent():
        await _ctx.channels.handleThreadListSync(event);
      case ThreadMemberUpdateEvent():
        await _ctx.channels.handleThreadMemberUpdate(event);
      case ThreadMembersUpdateEvent():
        await _ctx.channels.handleThreadMembersUpdate(event);
      case ThreadMemberListUpdateEvent():
        _ctx.emit(() => onThreadMemberListUpdate?.call(event));
      case ForumUnreadsEvent():
        _ctx.emit(() => onForumUnreads?.call(event));
      case final GatewayErrorEvent e:
        talker.warning('[Gateway] Error: [${e.code}] ${e.message}');
        _ctx.emit(() => onGatewayError?.call(e));
      case GuildSoundboardSoundUpsertEvent() ||
          GuildSoundboardSoundDeleteEvent() ||
          SoundboardSoundsEvent() ||
          VoiceChannelEffectSendEvent() ||
          SavedMessageCreateEvent() ||
          SavedMessageDeleteEvent() ||
          FavoriteMemeCreateEvent() ||
          FavoriteMemeUpdateEvent() ||
          FavoriteMemeDeleteEvent():
        break;
      case UnknownGatewayEvent():
        if (event.parseError != null) {
          talker.warning(
            '[Gateway] Failed to parse ${event.eventType}: ${event.parseError}',
          );
        } else {
          logGatewayDebug(
            () => talker.debug('[Gateway] Unknown event: ${event.eventType}'),
          );
        }
    }
    _ctx.emit(() => onSoundboardEvent?.call(event));
  }

  late final HandlerContext _ctx = HandlerContext(this);
}
