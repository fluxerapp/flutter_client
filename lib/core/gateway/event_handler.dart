import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/core/gateway/message_mention_context_cache.dart';
import 'package:fluxer_app/core/gateway/presence_store.dart';
import 'package:fluxer_app/core/gateway/presence_update_batcher.dart';
import 'package:fluxer_app/core/gateway/ready_guild_parser.dart';
import 'package:fluxer_app/core/gateway/stage_channel_index.dart';
import 'package:fluxer_app/core/observability/fluxer_observability.dart';
import 'package:fluxer_app/core/permissions/thread_permissions.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/ack_batcher.dart';
import 'package:fluxer_app/features/channels/data/read_state_decisions.dart';
import 'package:fluxer_app/features/channels/data/read_state_persist.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/data/read_state_write_batcher.dart';
import 'package:fluxer_app/features/channels/data/unread_settings_resolver.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show isGuildTextBasedChannel, isThreadChannelType, isThreadOnlyChannelType;
import 'package:fluxer_app/features/channels/utils/quiet_stage_message.dart';
import 'package:fluxer_app/features/chat/data/message_write_batcher.dart';
import 'package:fluxer_app/features/chat/data/reaction_delta_utils.dart';
import 'package:fluxer_app/features/chat/data/reaction_write_batcher.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/guilds/data/local_cleanup.dart';
import 'package:fluxer_app/features/guilds/utils/notification_resolution.dart';
import 'package:fluxer_app/features/notifications/data/mention_feed_write_batcher.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_type.dart' as sdk_channel_type;

const int _messageTypeThreadStarter = 21;
const int _cachedMessagesKeptPerChannel = 100;

void _logGatewayDebug(void Function() log) {
  assert(() {
    log();
    return true;
  }(), 'gateway debug logging');
}

typedef TypingCallback = void Function(String channelId, String userId);
typedef VoiceStateCallback = void Function(VoiceState state);
typedef VoiceBulkCallback = void Function(List<VoiceState> states);
typedef GuildVoiceStatesSnapshotCallback =
    void Function(String guildId, List<VoiceState> states);
typedef ThreadGuildsReadyCallback =
    void Function(Set<String> activeGuildIds, Set<String> unavailableGuildIds);
typedef GuildThreadsActiveCallback =
    void Function(String guildId, {required bool active});
typedef CallCreateCallback = void Function(CallCreateEvent event);
typedef CallUpdateCallback = void Function(CallUpdateEvent event);
typedef ChannelCallback = void Function(String channelId);
typedef SavedMessageCreateCallback = void Function(Message message);
typedef SavedMessageDeleteCallback = void Function(String messageId);
typedef InviteCreateCallback = void Function(Map<String, dynamic> data);
typedef InviteDeleteCallback = void Function(String code);
typedef ReadyCallback = void Function();
typedef GuildCallback = void Function(String guildId);
typedef MessageCreateCallback = void Function(MessageCreateDispatch dispatch);
typedef MessageUpdateCallback =
    void Function(
      MessageUpdateEvent event, {
      required bool mentionsCurrentUser,
    });
typedef MessageDeleteCallback = void Function(MessageDeleteEvent event);
typedef MessageDeleteBulkCallback = void Function(MessageDeleteBulkEvent event);
typedef MessagePollChangeCallback =
    void Function(String channelId, String messageId, MessagePoll poll);
typedef PollOwnVotesCallback =
    void Function(String channelId, String messageId, List<int> answerIds);
typedef MessageReactionChangeCallback =
    void Function(String channelId, String messageId, {String? reactionsJson});
typedef ConnectionsUpdateCallback =
    void Function(List<ConnectionResponse> connections);
typedef WebauthnCredentialsUpdateCallback =
    void Function(List<WebAuthnCredentialResponse> credentials);
typedef UserSettingsHydrateCallback =
    void Function(UserSettingsResponse settings);
typedef CurrentUserUpdateCallback = void Function(UserPrivateResponse user);
typedef SessionChangingCallback = void Function();
typedef UnavailableGuildsReadyCallback =
    void Function(
      List<ReadyUnavailableGuild> unavailableGuilds,
      List<GuildCreateData> guilds,
    );
typedef GuildAvailabilityChangedCallback =
    void Function(
      String guildId, {
      required bool unavailable,
      bool unavailableHidden,
    });
typedef GuildAvailableCallback =
    void Function(String guildId, {required bool synced});
typedef GuildDegradedCallback =
    void Function(String guildId, {required bool degraded});
typedef GuildEvictCallback =
    void Function(String guildId, List<String> channelIds);
typedef OperatorPassUpdateCallback =
    void Function(OperatorPassPassesResponse passes);
typedef GuildMembersChunkCallback =
    void Function(
      String guildId,
      List<String> userIds, {
      required int chunkCount,
      String? nonce,
    });
typedef GuildMembersSeenCallback =
    void Function(String guildId, List<String> userIds);
typedef GuildMemberListUpdateCallback =
    void Function(GuildMemberListUpdateEvent event);
typedef GuildCountsUpdateCallback = void Function(GuildCountsUpdateEvent event);
typedef ChannelMemberCountsUpdateCallback =
    void Function(ChannelMemberCountsUpdateEvent event);
typedef GuildBanCallback = void Function(String guildId, String userId);
typedef WebhooksUpdateCallback =
    void Function(String guildId, String channelId);
typedef EntranceSoundPlayCallback = void Function(EntranceSoundPlayEvent event);
typedef AuthSessionChangeCallback = void Function(AuthSessionChangeEvent event);
typedef VoiceServerUpdateCallback = void Function(VoiceServerUpdateEvent event);
typedef VoiceServerP2pUpdateCallback =
    void Function(VoiceServerP2pUpdateEvent event);
typedef VoiceSignalCallback = void Function(VoiceSignalEvent event);
typedef GatewayErrorCallback = void Function(GatewayErrorEvent event);
typedef ThreadMemberListUpdateCallback =
    void Function(ThreadMemberListUpdateEvent event);
typedef ForumUnreadsCallback = void Function(ForumUnreadsEvent event);
typedef StageChannelsReadyCallback =
    void Function({
      required bool supported,
      required List<GuildCreateData> guilds,
    });
typedef StageGuildCreateCallback = void Function(GuildCreateData guild);
typedef StageGuildUpdateCallback = void Function(GuildResponse guild);
typedef StageInstanceCallback = void Function(GatewayStageInstance instance);
typedef StageCountsCallback =
    void Function(String guildId, List<GatewayStageCounts> counts);
typedef StageAudienceListUpdateCallback =
    void Function(StageAudienceListUpdateEvent event);
typedef VoiceJoinQueuedCallback = void Function(VoiceJoinQueuedEvent event);
typedef StageVoiceStatesSyncCallback =
    void Function(String guildId, String channelId, List<VoiceState> states);

String? _presenceCustomStatusFromMap(Map<String, dynamic> presence) {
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
    this.onSavedMessageCreate,
    this.onSavedMessageDelete,
    this.onPermissionsClearAll,
    this.onMessageCreate,
    this.onMessageUpdate,
    this.onMessageDelete,
    this.onMessageDeleteBulk,
    this.onMessageReactionChange,
    this.onMessagePollChange,
    this.onPollOwnVotes,
    this.onOwnMessageCreated,
    this.onMessageAcked,
    this.onRelationshipsChanged,
    this.onAuthSessionChange,
    this.onAuthSessionIdHashChanged,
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
    this.resolveParentThreadActor,
    this.openChannelId,
    this.onThreadMemberListUpdate,
    this.onForumUnreads,
    this.onGuildChannelUpdated,
    this.onOperatorPassUpdate,
    this.resolveCurrentUserId,
    this.onGuildDegradedChanged,
  }) {
    final ReactionWriteBatcher? batcher = reactionWriteBatcher;
    if (batcher == null) {
      return;
    }
    batcher.onFlush =
        (String channelId, String messageId, String reactionsJson) {
          _emit(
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
  final GuildCallback? onGuildVoiceEnded;
  final VoiceServerUpdateCallback? onVoiceServerUpdate;
  final VoiceServerP2pUpdateCallback? onVoiceServerP2pUpdate;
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
  final SavedMessageCreateCallback? onSavedMessageCreate;
  final SavedMessageDeleteCallback? onSavedMessageDelete;
  final void Function()? onPermissionsClearAll;
  final MessageCreateCallback? onMessageCreate;
  final MessageUpdateCallback? onMessageUpdate;
  final MessageDeleteCallback? onMessageDelete;
  final MessageDeleteBulkCallback? onMessageDeleteBulk;
  final MessageReactionChangeCallback? onMessageReactionChange;
  final MessagePollChangeCallback? onMessagePollChange;
  final PollOwnVotesCallback? onPollOwnVotes;
  final void Function(String channelId, DateTime sentAt)? onOwnMessageCreated;
  final void Function(String channelId, {required bool manual})? onMessageAcked;
  final void Function()? onRelationshipsChanged;
  final AuthSessionChangeCallback? onAuthSessionChange;
  final void Function(String? idHash)? onAuthSessionIdHashChanged;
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
  final ThreadActor? Function(String guildId, String parentId)?
  resolveParentThreadActor;
  final String? Function()? openChannelId;
  final ThreadMemberListUpdateCallback? onThreadMemberListUpdate;
  final ForumUnreadsCallback? onForumUnreads;
  final ChannelCallback? onGuildChannelUpdated;
  final OperatorPassUpdateCallback? onOperatorPassUpdate;
  final String? Function()? resolveCurrentUserId;
  final GuildDegradedCallback? onGuildDegradedChanged;

  late final PresenceUpdateBatcher _presenceUpdateBatcher =
      PresenceUpdateBatcher(database: database, currentUserId: currentUserId);

  String? _currentUserId;
  String? _lastReadyUserId;
  bool _hasCommittedReady = false;
  bool _disposed = false;
  final Map<String, int> _guildAvailabilityGenerations = <String, int>{};

  String? get _selfUserId => _currentUserId ?? currentUserId;

  void dispose() {
    _disposed = true;
    _presenceUpdateBatcher.dispose();
  }

  void _emit(void Function()? callback) {
    if (_disposed) {
      return;
    }
    try {
      callback?.call();
    } on Object catch (error, stackTrace) {
      talker.error('[Gateway] Event listener failed', error, stackTrace);
    }
  }

  Future<void> handle(GatewayEvent event) async {
    if (_disposed) {
      return;
    }
    switch (event) {
      case ReadyEvent():
        await FluxerObservability.instance.traceAsync(
          'gateway.ready.apply',
          () => _handleReady(event),
        );
      case ResumedEvent():
        talker.info('[Gateway] RESUMED');
        _emit(onResumed ?? onReady);
      case MessageCreateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_CREATE: ${event.message.channelId}',
          ),
        );
        await _handleMessageCreate(event);
      case MessageUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] MESSAGE_UPDATE: ${event.message.id}'),
        );
        await _handleMessageUpdate(event);
      case MessageDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] MESSAGE_DELETE: ${event.messageId}'),
        );
        await _handleMessageDelete(event);
      case TypingStartEvent():
        _handleTypingStart(event);
      case PresenceUpdateEvent():
        _handlePresenceUpdate(event);
      case GuildMemberAddEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBER_ADD: ${event.member.user.id}'
            ' → ${event.guildId}',
          ),
        );
        await _handleMemberUpsert(event.guildId, event.member);
        if (event.member.user.id == _selfUserId) {
          _emit(() => onGuildPermissionsChanged?.call(event.guildId));
        }
      case GuildMemberUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBER_UPDATE: ${event.member.user.id}'
            ' → ${event.guildId}',
          ),
        );
        await _handleMemberUpsert(event.guildId, event.member);
        if (event.member.user.id == _selfUserId) {
          messageMentionContextCache?.invalidateGuild(event.guildId);
          _emit(() => onGuildPermissionsChanged?.call(event.guildId));
        }
      case GuildMemberRemoveEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBER_REMOVE: ${event.userId}'
            ' → ${event.guildId}',
          ),
        );
        await _handleMemberRemove(event);
      case ChannelCreateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_CREATE: ${event.channel.id}'),
        );
        await _handleChannelUpsert(event.channel);
        if (event.channel.type ==
            sdk_channel_type.ChannelType.guildStageVoice) {
          _emit(() => onStageChannelCreate?.call(event.channel.id));
        }
      case ChannelUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_UPDATE: ${event.channel.id}'),
        );
        await _handleChannelUpsert(event.channel);
      case ChannelDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_DELETE: ${event.channelId}'),
        );
        await _handleChannelDelete(event);
      case MessageReactionAddEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_ADD: ${event.messageId}',
          ),
        );
        await _handleReactionAdd(event);
      case MessageReactionRemoveEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_REMOVE: ${event.messageId}',
          ),
        );
        await _handleReactionRemove(event);
      case MessageReactionRemoveAllEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_REMOVE_ALL: ${event.messageId}',
          ),
        );
        await _handleReactionRemoveAll(event);
      case MessageReactionRemoveEmojiEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_REMOVE_EMOJI: ${event.messageId}',
          ),
        );
        await _handleReactionRemoveEmoji(event);
      case GuildCreateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_CREATE: ${event.guild.guild.id}'),
        );
        await _handleGuildCreate(event.guild, synced: false);
      case GuildUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_UPDATE: ${event.guild.guild.id}'),
        );
        await _handleGuildUpdate(event);
      case GuildDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_DELETE: ${event.guildId}'),
        );
        await _handleGuildDelete(event);
      case RelationshipAddEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] RELATIONSHIP_ADD: ${event.relationship.user.id}',
          ),
        );
        await _handleRelationshipUpsert(event.relationship);
      case RelationshipUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] RELATIONSHIP_UPDATE: ${event.relationship.user.id}',
          ),
        );
        await _handleRelationshipUpsert(event.relationship);
      case RelationshipRemoveEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] RELATIONSHIP_REMOVE: ${event.userId}'),
        );
        await _handleRelationshipRemove(event);
      case UserUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] USER_UPDATE: ${event.user.id}'),
        );
        await _handleUserUpdate(event);
      case MessageDeleteBulkEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_DELETE_BULK: ${event.ids.length} messages',
          ),
        );
        await _handleMessageDeleteBulk(event);
      case MessageAckEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] MESSAGE_ACK: ${event.channelId}'),
        );
        await _handleMessageAck(event);
      case MessageReactionAddManyEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] MESSAGE_REACTION_ADD_MANY: ${event.messageId}',
          ),
        );
        await _handleReactionAddMany(event);
      case MessagePollVoteAddEvent(
        :final channelId,
        :final messageId,
        :final vote,
      ):
        await _handlePollVotes(channelId, messageId, <GatewayPollVote>[
          vote,
        ], isAdd: true);
      case MessagePollVoteRemoveEvent(
        :final channelId,
        :final messageId,
        :final vote,
      ):
        await _handlePollVotes(channelId, messageId, <GatewayPollVote>[
          vote,
        ], isAdd: false);
      case MessagePollVoteAddManyEvent(
        :final channelId,
        :final messageId,
        :final votes,
      ):
        await _handlePollVotes(channelId, messageId, votes, isAdd: true);
      case MessagePollVoteRemoveManyEvent(
        :final channelId,
        :final messageId,
        :final votes,
      ):
        await _handlePollVotes(channelId, messageId, votes, isAdd: false);
      case MessagePollOwnVotesUpdateEvent(
        :final channelId,
        :final messageId,
        :final answerIds,
      ):
        _emit(() => onPollOwnVotes?.call(channelId, messageId, answerIds));
      case ChannelUpdateBulkEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_UPDATE_BULK: ${event.channels.length} channels',
          ),
        );
        await _handleChannelUpdateBulk(event.channels);
      case ChannelPinsUpdateEvent():
        _logGatewayDebug(
          () =>
              talker.debug('[Gateway] CHANNEL_PINS_UPDATE: ${event.channelId}'),
        );
        await database.channelDao.updateLastPinTimestamp(
          event.channelId,
          event.lastPinTimestamp,
        );
      case ChannelPinsAckEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CHANNEL_PINS_ACK: ${event.channelId}'),
        );
        await database.readStateDao.updatePinTimestamp(
          event.channelId,
          event.timestamp,
        );
      case ChannelRecipientAddEvent():
        _logGatewayDebug(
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
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_RECIPIENT_REMOVE: ${event.channelId}',
          ),
        );
        if (event.user.id == _selfUserId) {
          await database.dmChannelDao.deleteDmChannel(event.channelId);
        } else {
          await database.dmChannelDao.removeRecipientId(
            event.channelId,
            event.user.id,
          );
        }
      case PassiveUpdatesEvent():
        await _handlePassiveUpdates(event);
      case GuildRoleCreateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_ROLE_CREATE: ${event.role.id}'),
        );
        await _handleRoleUpsert(event.guildId, event.role);
      case GuildRoleUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_ROLE_UPDATE: ${event.role.id}'),
        );
        await _handleRoleUpsert(event.guildId, event.role);
      case GuildRoleDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_ROLE_DELETE: ${event.roleId}'),
        );
        await _handleRoleDelete(event);
      case GuildRoleUpdateBulkEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_ROLE_UPDATE_BULK: ${event.roles.length} roles',
          ),
        );
        await _handleRoleUpdateBulk(event);
      case GuildBanAddEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_BAN_ADD: ${event.guildId}'),
        );
        _emit(() => onGuildBanAdd?.call(event.guildId, event.userId));
      case GuildBanRemoveEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_BAN_REMOVE: ${event.guildId}'),
        );
        _emit(() => onGuildBanRemove?.call(event.guildId, event.userId));
      case GuildEmojisUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_EMOJIS_UPDATE: ${event.guildId}'
            ' (${event.emojis.length})',
          ),
        );
        await _handleGuildEmojisUpdate(event);
      case GuildStickersUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_STICKERS_UPDATE: ${event.guildId}'
            ' (${event.stickers.length})',
          ),
        );
        await _handleGuildStickersUpdate(event);
      case GuildSyncEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] GUILD_SYNC: ${event.guild.guild.id}'),
        );
        await _handleGuildCreate(event.guild, synced: true);
      case GuildMembersChunkEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_MEMBERS_CHUNK: ${event.guildId}'
            ' (${event.members.length})',
          ),
        );
        await _handleMembersChunk(event);
      case GuildMemberListUpdateEvent():
        _emit(() => onMemberListUpdate?.call(event));
      case GuildHealthUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_HEALTH_UPDATE: ${event.guildId}'
            ' degraded=${event.degraded}',
          ),
        );
        if (await database.guildDao.getServerById(event.guildId) != null) {
          _emit(
            () => onGuildDegradedChanged?.call(
              event.guildId,
              degraded: event.degraded,
            ),
          );
        }
      case GuildCountsUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] GUILD_COUNTS_UPDATE: ${event.counts.length}',
          ),
        );
        await _handleGuildCountsUpdate(event);
      case ChannelMemberCountsUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] CHANNEL_MEMBER_COUNTS_UPDATE: ${event.counts.length}',
          ),
        );
        _emit(() => onChannelMemberCountsUpdate?.call(event));
      case PresenceUpdateBulkEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] PRESENCE_UPDATE_BULK: ${event.presences.length}',
          ),
        );
        _handlePresenceUpdateBulk(event);
      case VoiceStateUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] VOICE_STATE_UPDATE: ${event.state.userId}'
            ' → ${event.state.channelId}',
          ),
        );
        final String? voiceGuildId = event.state.guildId;
        final GuildMemberResponse? voiceMember = event.member;
        if (voiceGuildId != null && voiceMember != null) {
          await _hydrateMemberIfMissing(voiceGuildId, voiceMember);
        }
        final VoiceState rawVoiceState = event.state;
        _emit(() => onStageVoiceStateNoted?.call(rawVoiceState));
        final VoiceState storedVoiceState = _storedStageVoiceState(event.state);
        _emit(() => onVoiceStateUpdate?.call(storedVoiceState));
      case final VoiceServerUpdateEvent e:
        talker.info(
          '[Gateway] VOICE_SERVER_UPDATE guildId=${e.guildId} '
          'channelId=${e.channelId}',
        );
        _emit(() => onVoiceServerUpdate?.call(e));
      case final VoiceServerP2pUpdateEvent e:
        talker.info(
          '[Gateway] VOICE_SERVER_UPDATE p2p guildId=${e.guildId} '
          'channelId=${e.channelId}',
        );
        _emit(() => onVoiceServerP2pUpdate?.call(e));
      case final VoiceSignalEvent e:
        _emit(() => onVoiceSignal?.call(e));
      case StageInstanceCreateEvent():
        _emit(() => onStageInstanceUpsert?.call(event.instance));
      case StageInstanceUpdateEvent():
        _emit(() => onStageInstanceUpsert?.call(event.instance));
      case StageInstanceDeleteEvent():
        _emit(() => onStageInstanceDelete?.call(event.instance));
      case StageCountsUpdateEvent():
        _emit(
          () => onStageCounts?.call(event.guildId, <GatewayStageCounts>[
            event.counts,
          ]),
        );
      case StageAudienceListUpdateEvent():
        unawaited(_cacheStageAudienceUsers(event));
        _emit(() => onStageAudienceListUpdate?.call(event));
      case StageVoiceStatesSyncEvent():
        _handleStageVoiceStatesSync(event);
      case VoiceJoinQueuedEvent():
        talker.info(
          '[Gateway] VOICE_JOIN_QUEUED channelId=${event.channelId} '
          'retryAfterMs=${event.retryAfterMs}',
        );
        _emit(() => onVoiceJoinQueued?.call(event));
      case CallCreateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CALL_CREATE: ${event.channelId}'),
        );
        _emit(() => onCallCreate?.call(event));
      case CallUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CALL_UPDATE: ${event.channelId}'),
        );
        _emit(() => onCallUpdate?.call(event));
      case CallDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] CALL_DELETE: ${event.channelId}'),
        );
        _emit(() => onCallDelete?.call(event.channelId));
      case EntranceSoundPlayEvent():
        _logGatewayDebug(
          () =>
              talker.debug('[Gateway] ENTRANCE_SOUND_PLAY: ${event.channelId}'),
        );
        _emit(() => onEntranceSoundPlay?.call(event));
      case UserSettingsUpdateEvent():
        _logGatewayDebug(() => talker.debug('[Gateway] USER_SETTINGS_UPDATE'));
        await _handleUserSettingsUpdate(event);
      case UserGuildSettingsUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] USER_GUILD_SETTINGS_UPDATE: ${event.guildId}',
          ),
        );
        await _handleUserGuildSettingsUpdate(event);
      case UserPinnedDmsUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] USER_PINNED_DMS_UPDATE'),
        );
        await _handleUserPinnedDmsUpdate(event);
      case UserNoteUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] USER_NOTE_UPDATE: ${event.userId}'),
        );
        await _handleUserNoteUpdate(event);
      case UserConnectionsUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] USER_CONNECTIONS_UPDATE'),
        );
        _handleUserConnectionsUpdate(event);
      case WebauthnCredentialsUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] WEBAUTHN_CREDENTIALS_UPDATE'),
        );
        _emit(() => onWebauthnCredentialsUpdate?.call(event.credentials));
      case AuthSessionChangeEvent():
        _logGatewayDebug(() => talker.debug('[Gateway] AUTH_SESSION_CHANGE'));
        _emit(() => onAuthSessionChange?.call(event));
        _emit(
          () => onAuthSessionIdHashChanged?.call(event.newAuthSessionIdHash),
        );
      case InviteCreateEvent():
        _logGatewayDebug(() => talker.debug('[Gateway] INVITE_CREATE'));
        _emit(() => onInviteCreate?.call(event.data));
      case InviteDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] INVITE_DELETE: ${event.code}'),
        );
        _emit(() => onInviteDelete?.call(event.code));
      case SavedMessageCreateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] SAVED_MESSAGE_CREATE: ${event.message.id}',
          ),
        );
        await _handleSavedMessageCreate(event);
      case SavedMessageDeleteEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] SAVED_MESSAGE_DELETE: ${event.messageId}',
          ),
        );
        await database.savedMessageDao.removeSavedMessage(event.messageId);
        _emit(() => onSavedMessageDelete?.call(event.messageId));
      case RecentMentionDeleteEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] RECENT_MENTION_DELETE: ${event.messageId}',
          ),
        );
        await database.notificationDao.deleteMentionRow(event.messageId);
      case WebhooksUpdateEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] WEBHOOKS_UPDATE: ${event.channelId}'),
        );
        _emit(() => onWebhooksUpdate?.call(event.guildId, event.channelId));
      case FavoriteMemeCreateEvent():
        _logGatewayDebug(() => talker.debug('[Gateway] FAVORITE_MEME_CREATE'));
        await _upsertFavoriteMeme(event.data);
      case FavoriteMemeUpdateEvent():
        _logGatewayDebug(() => talker.debug('[Gateway] FAVORITE_MEME_UPDATE'));
        await _upsertFavoriteMeme(event.data);
      case FavoriteMemeDeleteEvent():
        _logGatewayDebug(
          () => talker.debug('[Gateway] FAVORITE_MEME_DELETE: ${event.id}'),
        );
        await _handleFavoriteMemeDelete(event);
      case SessionsReplaceEvent():
        _logGatewayDebug(() => talker.debug('[Gateway] SESSIONS_REPLACE'));
      case OperatorPassUpdateEvent():
        _logGatewayDebug(
          () => talker.debug(
            '[Gateway] OPERATOR_PASS_UPDATE: ${event.passes.count}',
          ),
        );
        _emit(() => onOperatorPassUpdate?.call(event.passes));
      case ThreadCreateEvent():
        await _handleThreadUpsert(
          event.channel,
          newlyCreated: event.newlyCreated,
        );
      case ThreadUpdateEvent():
        await _handleThreadUpsert(event.channel, newlyCreated: false);
      case ThreadDeleteEvent():
        await _handleThreadDelete(event);
      case ThreadListSyncEvent():
        await _handleThreadListSync(event);
      case ThreadMemberUpdateEvent():
        await _handleThreadMemberUpdate(event);
      case ThreadMembersUpdateEvent():
        await _handleThreadMembersUpdate(event);
      case ThreadMemberListUpdateEvent():
        _emit(() => onThreadMemberListUpdate?.call(event));
      case ForumUnreadsEvent():
        _emit(() => onForumUnreads?.call(event));
      case final GatewayErrorEvent e:
        talker.warning('[Gateway] Error: [${e.code}] ${e.message}');
        _emit(() => onGatewayError?.call(e));
      case UnknownGatewayEvent():
        if (event.parseError != null) {
          talker.warning(
            '[Gateway] Failed to parse ${event.eventType}: ${event.parseError}',
          );
        } else {
          _logGatewayDebug(
            () => talker.debug('[Gateway] Unknown event: ${event.eventType}'),
          );
        }
    }
  }

  Future<void> _handleReady(ReadyEvent event) async {
    final String? expectedUserId = resolveCurrentUserId?.call();
    if (expectedUserId != null && expectedUserId != event.user.id) {
      throw StateError(
        'READY for ${event.user.id} does not match account $expectedUserId',
      );
    }
    final Stopwatch readyStopwatch = Stopwatch()..start();
    final bool isSameUserReconnect =
        _hasCommittedReady &&
        _lastReadyUserId != null &&
        _lastReadyUserId == event.user.id;
    final bool diffAgainstCache =
        isSameUserReconnect ||
        (!_hasCommittedReady &&
            await (isCacheOwnedBy?.call(event.user.id) ?? Future.value(false)));
    final bool shouldFullWipe = !diffAgainstCache;
    final String readyMode = shouldFullWipe
        ? 'full'
        : (isSameUserReconnect ? 'incremental' : 'cache');
    if (!isSameUserReconnect) {
      _emit(onSessionChanging);
    }
    stageChannelIndex?.clear();
    for (final GuildCreateData guild in event.guilds) {
      stageChannelIndex?.replaceGuild(guild.guild.id, guild.channels);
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

    _currentUserId = event.user.id;
    _emit(() => onAuthSessionIdHashChanged?.call(event.authSessionIdHash));

    final readStatesByChannelId = <String, GatewayReadState>{
      for (final readState in event.readStates) readState.id: readState,
    };
    final Map<String, List<String>> prunedGuilds = <String, List<String>>{};
    final List<String> prunedChannelIds = <String>[];

    readStateWriteBatcher?.clearAll();

    var clearsMs = 0;
    var guildsMs = 0;
    var fanoutMs = 0;
    var accountDataMs = 0;
    var readstatesMs = 0;
    var settingsMs = 0;

    final userSettings = event.userSettings;

    final bool keepCachedMessages =
        shouldFullWipe &&
        await database.userSettingsDao.getSettings(event.user.id) != null;
    final bool trimCachedMessages =
        keepCachedMessages || (diffAgainstCache && !isSameUserReconnect);
    final Set<String> localGuildIdsBeforeReady = diffAgainstCache
        ? (await database.guildDao.getServers()).map((row) => row.id).toSet()
        : const <String>{};

    final Stopwatch parsePhase = Stopwatch()..start();
    final ReadyGuildRows readyRows = readyGuildRowsFor(event);
    guildsMs = parsePhase.elapsedMilliseconds;
    await database.transaction(() async {
      final Stopwatch phase = Stopwatch()..start();
      if (shouldFullWipe) {
        await database.userDao.clearAll();
        await database.guildDao.clearAll();
        await database.channelDao.clearAll();
        await database.dmChannelDao.clearAll();
        await database.memberDao.clearAll();
        await database.roleDao.clearAll();
        await database.relationshipDao.clearAll();
        await database.readStateDao.clearAll();
        await database.userSettingsDao.clearAll();
        await database.userGuildSettingsDao.clearAll();
        await database.userNotesDao.clearAll();
        await database.pinnedDmsDao.clearAll();
        await database.favoriteMemesDao.clearAll();
        await database.rtcRegionsDao.clearAll();
        await database.guildEmojiDao.clearAll();
        await database.guildStickerDao.clearAll();
        if (!keepCachedMessages) {
          await database.messageDao.clearAll();
          await database.notificationDao.clearMentionFeed();
        }
        await database.threadDao.clearAll();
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
      await database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
        db.UsersCompanion.insert(
          id: event.user.id,
          username: event.user.username,
          discriminator: Value(event.user.discriminator),
          globalName: Value(event.user.globalName),
          avatar: Value(event.user.avatar),
          avatarColor: Value(event.user.avatarColor),
          mentionFlags: Value(event.user.mentionFlags?.json),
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
        await database.userDao.upsertUsers(readyRows.cachedUsers);
      }

      if (readyRows.servers.isNotEmpty) {
        phase
          ..reset()
          ..start();
        await database.guildDao.upsertServers(readyRows.servers);
        if (readyRows.channels.isNotEmpty) {
          await database.channelDao.upsertChannelsMerged(
            readyRows.channels,
            authoritativeTails: true,
          );
        }
        if (readyRows.roles.isNotEmpty) {
          await database.roleDao.upsertRoles(readyRows.roles);
        }
        if (readyRows.memberUsers.isNotEmpty) {
          await database.userDao.upsertUsers(readyRows.memberUsers);
        }
        if (readyRows.members.isNotEmpty) {
          await database.memberDao.upsertMembers(readyRows.members);
        }
        final Map<String, List<String>> staleThreadIds = await database
            .threadDao
            .reconcileJoinedForGuilds(readyRows.joinedThreads);
        for (final MapEntry<String, List<String>> entry
            in staleThreadIds.entries) {
          _forgetThreads(entry.value, guildId: entry.key);
        }
        await database.guildEmojiDao.replaceForGuilds(
          diffAgainstCache
              ? readyRows.emojis
              : _withoutEmptyLists(readyRows.emojis),
        );
        await database.guildStickerDao.replaceForGuilds(
          diffAgainstCache
              ? readyRows.stickers
              : _withoutEmptyLists(readyRows.stickers),
        );

        if (diffAgainstCache) {
          prunedChannelIds.addAll(
            (await _pruneGuildSnapshots(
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
        final Set<String> localIdsNow = (await database.guildDao.getServers())
            .map((row) => row.id)
            .toSet();
        prunedGuilds.addAll(
          await removeGuildsNotInLocalDb(
            database,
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
          await database.userDao.upsertUsers(recipientUsers);
        }
        if (dmCompanions.isNotEmpty) {
          await database.dmChannelDao.upsertDmChannels(dmCompanions);
        }
      }
      await database.dmChannelDao.upsertDmChannels([
        buildPersonalNotesDmCompanion(userId: event.user.id),
      ]);
      if (diffAgainstCache) {
        final List<String> closedDmIds = await database.dmChannelDao
            .deleteDmChannelsNotIn(<String>{
              event.user.id,
              for (final ChannelResponse ch in event.privateChannels) ch.id,
            });
        await database.messageDao.deleteMessagesForChannels(closedDmIds);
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
        await database.userDao.upsertUsers(relUsers);
      }
      await database.relationshipDao.replaceAll(relCompanions);

      for (final p in event.presences) {
        final userId = (p['user'] as Map<String, dynamic>?)?['id'] as String?;
        final status = p['status'] as String?;
        if (userId != null && status != null) {
          readyPresences.add((
            userId: userId,
            status: status,
            customStatus: _presenceCustomStatusFromMap(p),
            mobile: p['mobile'] as bool? ?? false,
          ));
        }
      }
      presenceStoreFor(database).replaceAll(readyPresences);

      accountDataMs = phase.elapsedMilliseconds;

      phase
        ..reset()
        ..start();
      if (event.readStates.isNotEmpty) {
        final Map<String, db.ReadState> existingByChannelId =
            <String, db.ReadState>{
              for (final db.ReadState row
                  in await database.readStateDao.getReadStates())
                row.channelId: row,
            };
        final List<db.ReadStatesCompanion> changedReadStates =
            <db.ReadStatesCompanion>[];
        for (final rs in event.readStates) {
          final db.ReadState? existing = existingByChannelId[rs.id];
          final manualMark = existing?.manual ?? false;
          final keepManual =
              manualMark &&
              compareSnowflakeIds(rs.lastMessageId, existing?.lastMessageId) <=
                  0;
          final String? sticky = keepManual
              ? existing?.stickyUnreadMessageId
              : null;
          final String? outstandingAck = keepManual
              ? null
              : ackBatcher?.outstandingAck(rs.id);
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
          readStateWriteBatcher?.adoptPersisted(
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
        await database.readStateDao.upsertReadStates(changedReadStates);
      }

      readstatesMs = phase.elapsedMilliseconds;

      phase
        ..reset()
        ..start();
      if (userSettings != null) {
        await database.userSettingsDao.upsertSettings(
          db.UserSettingsTableCompanion(
            userId: Value(event.user.id),
            data: Value(jsonEncode(userSettings.toJson())),
          ),
        );
      }

      final guildSettings = event.userGuildSettings;
      if (guildSettings != null) {
        await database.userGuildSettingsDao.clearAll();
        await database.userGuildSettingsDao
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
        await database.userNotesDao.replaceAll(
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
        await database.pinnedDmsDao.replaceAll(companions);
      }

      final favoriteMemes = event.favoriteMemes;
      if (favoriteMemes != null) {
        await database.favoriteMemesDao.replaceAll(
          _favoriteMemeCompanions(favoriteMemes),
        );
      }

      final rtcRegions = event.rtcRegions;
      if (rtcRegions != null) {
        await database.rtcRegionsDao.clearAll();
        await database.batch((Batch b) {
          for (final region in rtcRegions) {
            final id = region['id'] as String?;
            if (id == null) {
              continue;
            }
            b.insert(
              database.rtcRegionsTable,
              db.RtcRegionsTableCompanion(
                id: Value(id),
                data: Value(jsonEncode(region)),
              ),
              mode: InsertMode.insertOrReplace,
            );
          }
        });
      }

      await database.threadDao.pruneArchived(now: DateTime.now());

      if (trimCachedMessages) {
        await database.messageDao.deleteMessagesOutsideKnownChannels();
        await database.messageDao.keepNewestMessagesPerChannel(
          _cachedMessagesKeptPerChannel,
        );
      }

      settingsMs = phase.elapsedMilliseconds;
    });
    if (trimCachedMessages) {
      unawaited(
        database
            .customStatement('PRAGMA optimize')
            .catchError(
              (Object e, StackTrace st) =>
                  talker.warning('[Gateway] PRAGMA optimize failed', e, st),
            ),
      );
    }

    final Stopwatch postPhase = Stopwatch()..start();
    _lastReadyUserId = event.user.id;
    _hasCommittedReady = true;
    final hydratedSettings = event.userSettings;
    final List<WebAuthnCredentialResponse>? webauthnCredentials =
        event.webauthnCredentials;
    _forgetPrunedChannels(prunedChannelIds);
    for (final MapEntry<String, List<String>> pruned in prunedGuilds.entries) {
      _forgetGuildChannels(pruned.key, pruned.value);
    }
    _emit(onPermissionsClearAll);
    for (final MapEntry<String, List<String>> pruned in prunedGuilds.entries) {
      _emit(() => onGuildPermissionsEvict?.call(pruned.key, pruned.value));
    }
    _emit(() {
      if (hydratedSettings != null) {
        onUserSettingsHydrate?.call(hydratedSettings);
      }
      if (webauthnCredentials != null) {
        onWebauthnCredentialsUpdate?.call(webauthnCredentials);
      }
      onUnavailableGuildsReady?.call(event.unavailableGuilds, event.guilds);
      onThreadGuildsReady?.call(
        <String>{
          for (final GuildCreateData guild in event.guilds)
            if (guild.threads != null) guild.guild.id,
        },
        <String>{
          for (final ReadyUnavailableGuild guild in event.unavailableGuilds)
            guild.id,
        },
      );
      onStageChannelsReady?.call(
        supported: event.stageChannels,
        guilds: event.guilds,
      );
      onReady?.call();
      final List<VoiceState> readyVoiceStates =
          stageChannelIndex?.filterStored(readyRows.voiceStates, _selfUserId) ??
          readyRows.voiceStates;
      if (readyVoiceStates.isNotEmpty) {
        onVoiceStatesBulk?.call(readyVoiceStates);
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

  Future<void> _handleUserSettingsUpdate(UserSettingsUpdateEvent event) async {
    final userId = _currentUserId;
    if (userId == null) {
      return;
    }
    final existingRow = await database.userSettingsDao.getSettings(userId);
    final existing = existingRow == null
        ? null
        : _tryDecodeJsonObject(existingRow.data);
    final merged = <String, dynamic>{...?existing, ...event.data};
    await database.userSettingsDao.upsertSettings(
      db.UserSettingsTableCompanion(
        userId: Value(userId),
        data: Value(jsonEncode(merged)),
      ),
    );
    presenceStoreFor(database).set(
      userId,
      status: event.settings.status,
      customStatus: serializeCustomStatus(event.settings.customStatus),
      mobile: isFluxerNativeMobileOs,
    );
    UserSettingsResponse hydrated = event.settings;
    if (existing != null) {
      try {
        hydrated = UserSettingsResponse.fromJson(merged);
      } on Object {
        hydrated = event.settings;
      }
    }
    _emit(() => onUserSettingsHydrate?.call(hydrated));
  }

  Future<void> _handleUserGuildSettingsUpdate(
    UserGuildSettingsUpdateEvent event,
  ) async {
    final guildId = _userGuildSettingsStorageId(event.guildId);
    final existingRow = await database.userGuildSettingsDao.getByGuildId(
      guildId,
    );
    final merged = _mergeUserGuildSettingsData(
      guildId: guildId,
      existing: existingRow == null
          ? null
          : _tryDecodeJsonObject(existingRow.data),
      updates: event.data,
    );
    await database.userGuildSettingsDao.upsert(
      db.UserGuildSettingsTableCompanion(
        guildId: Value(guildId),
        data: Value(jsonEncode(merged)),
      ),
    );
    messageMentionContextCache?.invalidateGuild(guildId);
  }

  String _userGuildSettingsStorageId(String? eventGuildId) {
    return eventGuildId == null || eventGuildId.isEmpty ? '@me' : eventGuildId;
  }

  Map<String, dynamic>? _tryDecodeJsonObject(String data) {
    try {
      final decoded = jsonDecode(data);
      return decoded is Map ? decoded.cast<String, dynamic>() : null;
    } on Object {
      return null;
    }
  }

  Map<String, dynamic> _mergeUserGuildSettingsData({
    required String guildId,
    required Map<String, dynamic>? existing,
    required Map<String, dynamic> updates,
  }) {
    final updatesWithoutOverrides = Map<String, dynamic>.from(updates);
    final Object? channelOverridesUpdate =
        updates.containsKey('channel_overrides')
        ? updatesWithoutOverrides.remove('channel_overrides')
        : null;
    final merged = <String, dynamic>{
      ..._defaultUserGuildSettingsData(guildId),
      ...?existing,
      ...updatesWithoutOverrides,
    };
    if (updates.containsKey('channel_overrides')) {
      merged['channel_overrides'] = _normalizeChannelOverrides(
        channelOverridesUpdate,
      );
    }
    merged['guild_id'] = guildId == '@me' ? null : guildId;
    return merged;
  }

  Map<String, dynamic> _defaultUserGuildSettingsData(String guildId) {
    return UserGuildSettingsResponse(
      guildId: guildId == '@me' ? null : guildId,
      messageNotifications: guildId == '@me'
          ? UserNotificationSettings.allMessages
          : UserNotificationSettings.inherit,
      muted: false,
      muteConfig: null,
      mobilePush: true,
      suppressEveryone: false,
      suppressRoles: false,
      hideMutedChannels: false,
      channelOverrides: null,
      version: -1,
    ).toJson();
  }

  Map<String, dynamic>? _normalizeChannelOverrides(Object? raw) {
    if (raw is! Map || raw.isEmpty) {
      return null;
    }
    return <String, dynamic>{
      for (final MapEntry<String, dynamic> entry
          in raw.cast<String, dynamic>().entries)
        entry.key: entry.value is Map
            ? <String, dynamic>{
                ..._defaultChannelOverrideData(),
                ...(entry.value as Map).cast<String, dynamic>(),
              }
            : entry.value,
    };
  }

  Map<String, dynamic> _defaultChannelOverrideData() {
    return const ChannelOverrides(
      collapsed: false,
      messageNotifications: UserNotificationSettingsInput.inherit,
      muted: false,
    ).toJson();
  }

  Future<void> _handleUserNoteUpdate(UserNoteUpdateEvent event) async {
    if (event.note == null || event.note!.isEmpty) {
      await database.userNotesDao.deleteNote(event.userId);
    } else {
      await database.userNotesDao.upsertNote(
        db.UserNotesTableCompanion(
          targetUserId: Value(event.userId),
          content: Value(event.note!),
        ),
      );
    }
  }

  void _handleUserConnectionsUpdate(UserConnectionsUpdateEvent event) {
    final callback = onConnectionsUpdate;
    if (callback == null) {
      return;
    }
    final rawList = event.data['connections'];
    if (rawList is! List) {
      return;
    }
    final connections = <ConnectionResponse>[];
    for (final raw in rawList) {
      if (raw is Map) {
        connections.add(
          ConnectionResponse.fromJson(raw.cast<String, Object?>()),
        );
      }
    }
    callback(connections);
  }

  Future<void> _handleUserPinnedDmsUpdate(
    UserPinnedDmsUpdateEvent event,
  ) async {
    final companions = <db.PinnedDmsTableCompanion>[];
    for (var i = 0; i < event.pinnedDmChannelIds.length; i++) {
      companions.add(
        db.PinnedDmsTableCompanion(
          channelId: Value(event.pinnedDmChannelIds[i]),
          position: Value(i),
        ),
      );
    }
    await database.pinnedDmsDao.replaceAll(companions);
  }

  Future<void> _handleFavoriteMemeDelete(FavoriteMemeDeleteEvent event) async {
    final id = event.id.trim();
    if (id.isEmpty) {
      return;
    }
    await database.favoriteMemesDao.deleteMeme(id);
  }

  Future<void> _upsertFavoriteMeme(Map<String, dynamic> data) async {
    final companion = _favoriteMemeCompanion(data);
    if (companion == null) {
      return;
    }
    await database.favoriteMemesDao.upsert(companion);
  }

  Future<void> _handleMessageCreate(MessageCreateEvent event) async {
    _hydrateEmbeddedMember(event.guildId, event.member);
    _hydrateMentionMembers(event.guildId, event.mentionMembers);
    await _ingestMessageThread(event.message, event.guildId);
    final String channelId = event.message.channelId;
    final int? channelType = event.channelType;
    final String? threadGuildId =
        event.guildId != null &&
            (channelType == null || isThreadChannelType(channelType))
        ? event.guildId
        : null;
    final MessageMentionContextCache? mentionCache = messageMentionContextCache;
    late final MessageMentionContext resolvedMentionCtx;
    late final ChannelResolution channelResolution;
    if (mentionCache != null) {
      resolvedMentionCtx = await mentionCache.contextFor(
        currentUserId: _selfUserId,
        channelId: channelId,
      );
      channelResolution = await mentionCache.resolveChannel(
        channelId,
        unknownGuildId: threadGuildId,
      );
    } else {
      final db.Channel? priorChannel = await database.channelDao.getChannelById(
        channelId,
      );
      final db.DmChannel? priorDm = priorChannel == null
          ? await database.dmChannelDao.getDmChannelById(channelId)
          : null;
      channelResolution = priorChannel != null
          ? ChannelResolution.guild(
              guildStorageId: priorChannel.guildId,
              guildChannel: priorChannel,
            )
          : (priorDm == null && threadGuildId != null)
          ? ChannelResolution.unknownGuildChannel(guildStorageId: threadGuildId)
          : ChannelResolution.private(
              guildStorageId: '@me',
              dmChannel: priorDm,
            );
      resolvedMentionCtx = await buildMessageMentionContext(
        database,
        currentUserId: _selfUserId,
        channelId: channelId,
      );
    }
    final bool unknownThread =
        channelResolution.isGuild && channelResolution.guildChannel == null;
    final MessageMentionContext mentionCtx = unknownThread
        ? unknownThreadMentionContext(resolvedMentionCtx)
        : resolvedMentionCtx;
    final bool mentionsCurrentUser = messageMentionsUser(
      mentionCtx,
      authorId: event.message.author.id,
      mentionedUserIds: event.message.mentions.map((u) => u.id).toList(),
      mentionEveryone: event.message.mentionEveryone,
      mentionRoleIds: event.message.mentionRoles,
    );
    final bool isDm = !channelResolution.isGuild;
    final String? previousChannelLastMessageId = channelResolution.isGuild
        ? channelResolution.guildChannel?.lastMessageId
        : channelResolution.dmChannel?.lastMessageId;
    final String? liveTailPredecessorId = await _currentLastMessageId(
      channelId,
      isDm: isDm,
      fallback: previousChannelLastMessageId,
    );
    final msg = Message.fromSdk(
      event.message,
      currentUserId: _selfUserId,
    ).copyWith(isMentioned: mentionsCurrentUser);

    _emit(() => onTypingClear?.call(msg.channelId, msg.authorId));
    _notifyOwnMessageCreated(event);

    if (event.message.webhookId == null) {
      unawaited(upsertMessageUsersFromSdk(database, event.message));
    }

    final ReadStateIncomingMessageDecision decision =
        await _readStateDecisionForCreatedMessage(
          msg,
          isDm: isDm,
          mentionsCurrentUser: mentionsCurrentUser,
          previousChannelLastMessageId: previousChannelLastMessageId,
          liveTailPredecessorId: liveTailPredecessorId,
          mentionCtx: mentionCtx,
        );
    final bool acknowledgedByGateway =
        decision.kind == ReadStateIncomingMessageKind.ackCurrentUserMessage ||
        decision.kind == ReadStateIncomingMessageKind.ackAutomaticMessage ||
        decision.kind == ReadStateIncomingMessageKind.ackBlockedMessage;

    if (!unknownThread) {
      await _applyReadStateDecisionForCreatedMessage(
        msg,
        isDm: isDm,
        mentionsCurrentUser: mentionsCurrentUser,
        previousChannelLastMessageId: previousChannelLastMessageId,
        decision: decision,
      );
    }

    if (mentionsCurrentUser &&
        !isDm &&
        !acknowledgedByGateway &&
        !mentionCtx.blockedUserIds.contains(msg.authorId) &&
        (resolveMentionFilters?.call() ?? const MentionFilters()).includes(
          inGuild: channelResolution.isGuild,
          mentionsEveryone: event.message.mentionEveryone,
          mentionsRoles: event.message.mentionRoles.isNotEmpty,
        )) {
      if (mentionFeedWriteBatcher != null) {
        mentionFeedWriteBatcher!.enqueue(
          messageId: msg.id,
          channelId: msg.channelId,
        );
      } else {
        await database.notificationDao.prependMentionRow(
          messageId: msg.id,
          channelId: msg.channelId,
        );
      }
    }

    final UserGuildSettingsResponse? guildSettings =
        await _guildSettingsForStorage(channelResolution.guildStorageId);
    final DateTime now = DateTime.now();
    final GuildNotificationContext? guildContext = channelResolution.isGuild
        ? GuildNotificationContext.fromServer(
            await database.guildDao.getServerById(
              channelResolution.guildChannel?.guildId ??
                  channelResolution.guildStorageId,
            ),
          )
        : null;
    final db.Channel? resolvedGuildChannel = channelResolution.guildChannel;
    final bool isThreadMessage =
        unknownThread ||
        (resolvedGuildChannel != null &&
            isThreadChannelType(resolvedGuildChannel.type));
    final db.Channel? threadParent =
        isThreadMessage && resolvedGuildChannel?.parentId != null
        ? await database.channelDao.getChannelById(
            resolvedGuildChannel!.parentId!,
          )
        : null;
    final db.ThreadMember? threadMember = isThreadMessage && !unknownThread
        ? await database.threadDao.getMember(channelId)
        : null;
    final UserNotificationSettings notificationLevel = isThreadMessage
        ? resolveThreadMessageNotifications(
            threadId: channelId,
            parent: threadParent,
            member: threadMember,
            guildSettings: guildSettings,
            guildContext: guildContext,
          )
        : channelResolution.isGuild && resolvedGuildChannel != null
        ? resolveMessageNotifications(
            channel: resolvedGuildChannel,
            guildSettings: guildSettings,
            guildContext: guildContext,
          )
        : resolvePrivateMessageNotifications(
            guildSettings: guildSettings,
            channelId: channelId,
          );
    final bool isChannelMuted = isThreadMessage
        ? isThreadMuted(
            threadId: channelId,
            parent: threadParent,
            member: threadMember,
            guildSettings: guildSettings,
            now: now,
          )
        : channelResolution.isGuild && resolvedGuildChannel != null
        ? isGuildOrCategoryOrChannelMuted(
            channel: resolvedGuildChannel,
            guildSettings: guildSettings,
            now: now,
          )
        : isChannelOverrideMuted(
            guildSettings?.channelOverrides?[channelId],
            now: now,
          );

    _emit(
      () => onMessageCreate?.call(
        MessageCreateDispatch(
          event: event,
          snapshot: MessagePersistSnapshot(
            mentionsCurrentUser: mentionsCurrentUser,
            isDm: isDm,
            acknowledgedByGateway: acknowledgedByGateway,
            notificationLevel: notificationLevel,
            isChannelMuted: isChannelMuted,
            previousChannelLastMessageId: liveTailPredecessorId,
          ),
        ),
      ),
    );

    final db.Channel? threadChannel = channelResolution.guildChannel;
    final bool countsTowardThread =
        threadChannel != null &&
        isThreadChannelType(threadChannel.type) &&
        msg.id != channelId &&
        msg.type != _messageTypeThreadStarter;

    if (messageWriteBatcher != null) {
      messageWriteBatcher!.enqueueMessage(
        companion: msg.toCompanion(),
        channelId: msg.channelId,
        messageId: msg.id,
        countsTowardThread: countsTowardThread,
        previousLastMessageId: liveTailPredecessorId,
        dmUpdate: isDm
            ? DmLastMessageUpdate(
                messageId: msg.id,
                content: msg.content,
                authorId: msg.authorId,
                timestamp: msg.timestamp,
              )
            : null,
      );
    } else {
      if (countsTowardThread) {
        await database.threadDao.bumpMessageCounters(channelId, delta: 1);
      }
      await database.messageDao.upsertMessage(msg.toCompanion());
      await extendMessageSegmentsWithLiveMessages(
        database,
        channelId: msg.channelId,
        messages: <({String id, String? previousLastMessageId})>[
          (id: msg.id, previousLastMessageId: liveTailPredecessorId),
        ],
      );
      await database.channelDao.updateLastMessageId(msg.channelId, msg.id);
      if (isDm) {
        await database.dmChannelDao.updateLastMessage(
          msg.channelId,
          msg.id,
          msg.content,
          msg.authorId,
          msg.timestamp,
        );
      }
    }
  }

  void _notifyOwnMessageCreated(MessageCreateEvent event) {
    if (event.message.webhookId != null ||
        !countsAsOwnMessage(
          authorId: event.message.author.id,
          type: event.message.type.json,
          currentUserId: _selfUserId,
        )) {
      return;
    }
    _emit(
      () => onOwnMessageCreated?.call(
        event.message.channelId,
        event.message.timestamp,
      ),
    );
  }

  Future<UserGuildSettingsResponse?> _guildSettingsForStorage(
    String guildStorageId,
  ) async {
    final row = await database.userGuildSettingsDao.getByGuildId(
      guildStorageId,
    );
    if (row == null) {
      return null;
    }
    return decodeUserGuildSettings(row.data);
  }

  Future<ReadStateIncomingMessageDecision> _readStateDecisionForCreatedMessage(
    Message msg, {
    required bool isDm,
    required bool mentionsCurrentUser,
    required String? previousChannelLastMessageId,
    required String? liveTailPredecessorId,
    required MessageMentionContext mentionCtx,
  }) async {
    final bool isOwnMessage = countsAsOwnMessage(
      authorId: msg.authorId,
      type: msg.type,
      currentUserId: _selfUserId,
    );
    final ReadStateWriteBatcher? batcher = readStateWriteBatcher;
    final ReadStateAckCursor? cursor = batcher == null
        ? null
        : (batcher.peekCursor(msg.channelId) ??
              await batcher.ensureCursor(msg.channelId));
    final db.ReadState? readState = cursor == null
        ? await database.readStateDao.getReadState(msg.channelId)
        : null;
    final String? ackMessageId =
        cursor?.lastMessageId ?? readState?.lastMessageId;
    final readStateKnown = ackMessageId != null;
    final manual = cursor?.manual ?? readState?.manual ?? false;
    final int mentionCount =
        cursor?.mentionCount ?? readState?.mentionCount ?? 0;
    final authorBlocked =
        !isOwnMessage && mentionCtx.blockedUserIds.contains(msg.authorId);
    final hadUnread =
        readStateKnown &&
        compareSnowflakeIds(ackMessageId, previousChannelLastMessageId) < 0;
    final hadUnreadOrMentions =
        mentionCount > 0 ||
        hadUnread ||
        (readStateWriteBatcher?.hasPendingUnread(msg.channelId) ?? false);
    final bool loadedTailCurrent =
        !(loadedTailBehindServer?.call(
              channelId: msg.channelId,
              messageId: msg.id,
              previousChannelLastMessageId: liveTailPredecessorId,
            ) ??
            false);
    final autoAckActive =
        !_disposed &&
        !manual &&
        loadedTailCurrent &&
        (isAutoAckActive?.call(msg.channelId) ?? false);
    final bool liveTail =
        loadedTailCurrent && (isAtLiveTail?.call(msg.channelId) ?? true);
    return resolveReadStateIncomingMessageDecision(
      ReadStateIncomingMessageInput(
        isCurrentUserAuthor: isOwnMessage,
        automaticAckEnabled: autoAckActive,
        isAtBottom: liveTail,
        authorBlocked: authorBlocked,
        hadUnreadOrMentions: hadUnreadOrMentions,
        readStateKnown: readStateKnown,
        messageId: msg.id,
        ackMessageId: ackMessageId,
        previousLastMessageId: previousChannelLastMessageId,
        quiet: isQuietStageMessage(
          type: msg.type,
          mentionEveryone: msg.mentionEveryone,
        ),
      ),
    );
  }

  Future<void> _applyReadStateDecisionForCreatedMessage(
    Message msg, {
    required bool isDm,
    required bool mentionsCurrentUser,
    required String? previousChannelLastMessageId,
    required ReadStateIncomingMessageDecision decision,
  }) async {
    switch (decision.kind) {
      case ReadStateIncomingMessageKind.ackCurrentUserMessage:
        ackBatcher?.cancelIfCovered(msg.channelId, msg.id);
        await _enqueueOrAckReadState(
          channelId: msg.channelId,
          messageId: msg.id,
          clearSticky: true,
          markDmRead: false,
        );
        await readStateWriteBatcher?.flushAck(msg.channelId);
        return;
      case ReadStateIncomingMessageKind.ackAutomaticMessage:
      case ReadStateIncomingMessageKind.ackBlockedMessage:
      case ReadStateIncomingMessageKind.ackQuietMessage:
        await _enqueueOrAckReadState(
          channelId: msg.channelId,
          messageId: msg.id,
          clearSticky: false,
          markDmRead: isDm,
        );
        ackBatcher?.queue(
          channelId: msg.channelId,
          messageId: msg.id,
          immediate: false,
          hadMentions: false,
        );
        return;
      case ReadStateIncomingMessageKind.ignoreBlockedMessage:
      case ReadStateIncomingMessageKind.ignoreQuietMessage:
      case ReadStateIncomingMessageKind.coveredByAck:
        return;
      case ReadStateIncomingMessageKind.recordUnread:
        if (readStateWriteBatcher != null) {
          final shouldMention = isDm
              ? !await _isDmMuted(msg.channelId)
              : mentionsCurrentUser;
          final String? seedAckCandidate =
              (decision.initializeUnknownReadState && !isDm)
              ? (previousChannelLastMessageId ??
                    snowflakeAtPreviousMillisecond(msg.id))
              : null;
          readStateWriteBatcher!.enqueueUnread(
            channelId: msg.channelId,
            messageId: msg.id,
            shouldMention: shouldMention,
            isDm: isDm,
            seedAckCandidate: seedAckCandidate,
          );
        } else {
          final readState = await database.readStateDao.getReadState(
            msg.channelId,
          );
          await _recordUnreadForCreatedMessage(
            msg,
            isDm: isDm,
            existing: readState,
            mentionsCurrentUser: mentionsCurrentUser,
            seedAck: decision.initializeUnknownReadState,
            previousChannelLastMessageId: previousChannelLastMessageId,
          );
        }
        return;
    }
  }

  Future<void> _enqueueOrAckReadState({
    required String channelId,
    required String messageId,
    required bool clearSticky,
    required bool markDmRead,
  }) async {
    if (readStateWriteBatcher != null) {
      readStateWriteBatcher!.enqueueAck(
        channelId: channelId,
        messageId: messageId,
        clearSticky: clearSticky,
      );
      return;
    }
    final existing = await database.readStateDao.getReadState(channelId);
    await _ackReadStateForCreatedMessage(
      channelId: channelId,
      messageId: messageId,
      existing: existing,
      clearSticky: clearSticky,
      markDmRead: markDmRead,
    );
  }

  Future<void> _ackReadStateForCreatedMessage({
    required String channelId,
    required String messageId,
    required db.ReadState? existing,
    required bool clearSticky,
    required bool markDmRead,
  }) async {
    await upsertReadStateIfChanged(
      database,
      db.ReadStatesCompanion(
        channelId: Value(channelId),
        lastMessageId: Value(messageId),
        mentionCount: const Value(0),
        lastPinTimestamp: Value(existing?.lastPinTimestamp),
        manual: const Value(false),
        stickyUnreadMessageId: clearSticky
            ? const Value(null)
            : Value(existing?.stickyUnreadMessageId),
        version: Value(existing?.version),
      ),
    );
    if (markDmRead) {
      await database.dmChannelDao.markAsRead(channelId);
    }
  }

  Future<void> _recordUnreadForCreatedMessage(
    Message msg, {
    required bool isDm,
    required db.ReadState? existing,
    required bool mentionsCurrentUser,
    required bool seedAck,
    required String? previousChannelLastMessageId,
  }) async {
    final shouldMention = isDm
        ? !await _isDmMuted(msg.channelId)
        : mentionsCurrentUser;
    final String? ackMessageId = (seedAck && !isDm)
        ? (previousChannelLastMessageId ??
              snowflakeAtPreviousMillisecond(msg.id))
        : existing?.lastMessageId;
    final mentionCount =
        (existing?.mentionCount ?? 0) + (shouldMention ? 1 : 0);
    final bool readStateChanged =
        existing == null ||
        existing.lastMessageId != ackMessageId ||
        shouldMention;
    if (readStateChanged) {
      await upsertReadStateIfChanged(
        database,
        db.ReadStatesCompanion(
          channelId: Value(msg.channelId),
          lastMessageId: Value(ackMessageId),
          mentionCount: Value(mentionCount),
          lastPinTimestamp: Value(existing?.lastPinTimestamp),
          manual: Value(existing?.manual ?? false),
          stickyUnreadMessageId: Value(existing?.stickyUnreadMessageId),
          version: Value(existing?.version),
        ),
      );
    }
    if (isDm) {
      await database.dmChannelDao.incrementUnreadCount(msg.channelId);
    }
  }

  Future<String?> _currentLastMessageId(
    String channelId, {
    required bool isDm,
    required String? fallback,
  }) async {
    final String? stored = isDm
        ? (await database.dmChannelDao.getDmChannelById(
            channelId,
          ))?.lastMessageId
        : (await database.channelDao.getChannelById(channelId))?.lastMessageId;
    String? newest = fallback;
    for (final String? candidate in <String?>[
      stored,
      channelLastMessageIndex?.lastMessageIdFor(channelId),
    ]) {
      if (candidate != null &&
          candidate.isNotEmpty &&
          compareSnowflakeIds(candidate, newest) > 0) {
        newest = candidate;
      }
    }
    return newest;
  }

  Future<bool> _isDmMuted(String channelId) async {
    final settingsRow = await database.userGuildSettingsDao.getByGuildId('@me');
    final settings = settingsRow == null
        ? null
        : decodeUserGuildSettings(settingsRow.data);
    return isChannelOverrideMuted(
      settings?.channelOverrides?[channelId],
      now: DateTime.now(),
    );
  }

  Future<void> _handleSavedMessageCreate(SavedMessageCreateEvent event) async {
    final Message msg = Message.fromSdk(
      event.message,
      currentUserId: _selfUserId,
    );
    if (event.message.webhookId == null) {
      unawaited(upsertMessageUsersFromSdk(database, event.message));
    }
    await database.transaction(() async {
      await database.messageDao.upsertMessage(msg.toCompanion());
      await database.savedMessageDao.addSavedMessage(event.message.id);
    });
    _emit(() => onSavedMessageCreate?.call(msg));
  }

  Future<void> _handleMessageUpdate(MessageUpdateEvent event) async {
    _hydrateEmbeddedMember(event.guildId, event.member);
    _hydrateMentionMembers(event.guildId, event.mentionMembers);
    await _ingestMessageThread(event.message, event.guildId);
    final msg = Message.fromSdk(event.message, currentUserId: _selfUserId);
    final MessageMentionContextCache? mentionCache = messageMentionContextCache;
    final MessageMentionContext mentionCtx = mentionCache != null
        ? await mentionCache.contextFor(
            currentUserId: _selfUserId,
            channelId: event.message.channelId,
          )
        : await buildMessageMentionContext(
            database,
            currentUserId: _selfUserId,
            channelId: event.message.channelId,
          );
    final bool mentionsCurrentUser = messageMentionsUser(
      mentionCtx,
      authorId: event.message.author.id,
      mentionedUserIds: event.message.mentions.map((u) => u.id).toList(),
      mentionEveryone: event.message.mentionEveryone,
      mentionRoleIds: event.message.mentionRoles,
    );
    if (event.message.webhookId == null) {
      unawaited(upsertMessageUsersFromSdk(database, event.message));
    }
    db.MessagesCompanion companion = msg
        .copyWith(isMentioned: mentionsCurrentUser)
        .toCompanion()
        .copyWith(reactionsJson: const Value.absent());
    if (msg.replyToId == null) {
      companion = companion.copyWith(replyToId: const Value.absent());
    }
    if (msg.messageReference == null) {
      companion = companion.copyWith(
        messageReferenceJson: const Value.absent(),
      );
    }
    if (msg.call == null) {
      companion = companion.copyWith(callJson: const Value.absent());
    }
    if (msg.editedTimestamp == null) {
      companion = companion.copyWith(editedTimestamp: const Value.absent());
    }
    final MessagePoll? incomingPoll = msg.poll;
    final MessagePoll? mergedPoll = incomingPoll == null
        ? null
        : await _writePoll(
            msg.channelId,
            msg.id,
            (MessagePoll current) => current.mergeUpdate(incomingPoll),
          );
    if (incomingPoll == null || mergedPoll != null) {
      companion = companion.copyWith(pollJson: const Value.absent());
    }
    final db.MessagesCompanion stored = msg.threadJson == null
        ? companion.copyWith(threadJson: const Value.absent())
        : companion;
    if (!(messageWriteBatcher?.mergePendingUpdate(stored) ?? false)) {
      await database.messageDao.upsertMessage(stored);
    }
    final db.DmChannel? dm = event.guildId == null
        ? await database.dmChannelDao.getDmChannelById(msg.channelId)
        : null;
    if (dm != null && dm.lastMessageId == msg.id) {
      await database.dmChannelDao.updateLastMessage(
        msg.channelId,
        msg.id,
        msg.content,
        msg.authorId,
        msg.timestamp,
      );
    }
    _emit(
      () => onMessageUpdate?.call(
        event,
        mentionsCurrentUser: mentionsCurrentUser,
      ),
    );
    final MessagePoll? poll = mergedPoll ?? incomingPoll;
    if (poll != null) {
      _emit(() => onMessagePollChange?.call(msg.channelId, msg.id, poll));
    }
  }

  List<String> _idsNotDroppedFromBatcher(
    String channelId,
    List<String> messageIds,
  ) {
    final Set<String> dropped =
        messageWriteBatcher?.dropPending(channelId, messageIds) ??
        const <String>{};
    if (dropped.isEmpty) {
      return messageIds;
    }
    return <String>[
      for (final String id in messageIds)
        if (!dropped.contains(id)) id,
    ];
  }

  Future<void> _lowerThreadMessageCount({
    required String? guildId,
    required String channelId,
    required List<String> messageIds,
  }) async {
    if (guildId == null) {
      return;
    }
    final int counted = messageIds.where((String id) => id != channelId).length;
    if (counted == 0) {
      return;
    }
    final db.Channel? thread = await database.channelDao.getChannelById(
      channelId,
    );
    if (thread != null && isThreadChannelType(thread.type)) {
      await database.threadDao.bumpMessageCounters(channelId, delta: -counted);
    }
  }

  Future<void> _handleMessageDelete(MessageDeleteEvent event) async {
    await _lowerThreadMessageCount(
      guildId: event.guildId,
      channelId: event.channelId,
      messageIds: _idsNotDroppedFromBatcher(event.channelId, <String>[
        event.messageId,
      ]),
    );
    await _deleteMessages(
      channelId: event.channelId,
      messageIds: [event.messageId],
    );
    _emit(() => onMessageDelete?.call(event));
  }

  Future<void> _deleteMessages({
    required String channelId,
    required List<String> messageIds,
  }) async {
    if (messageIds.isEmpty) {
      return;
    }
    messageWriteBatcher?.dropPending(channelId, messageIds);
    await messageWriteBatcher?.settle(channelId, messageIds);

    unawaited(
      PushNotificationClear.removeMessages(channelId, messageIds).catchError(
        (Object error, StackTrace stackTrace) => talker.warning(
          '[Gateway] Could not clear notifications for deleted messages',
          error,
          stackTrace,
        ),
      ),
    );
    await database.transaction(() async {
      await database.notificationDao.deleteMentionRows(messageIds);
      await database.savedMessageDao.removeSavedMessages(messageIds);
      await database.messageDao.deleteMessages(channelId, messageIds);
    });

    final repository = readStateRepository;
    if (repository != null) {
      await repository.reconcileAfterMessageDelete(
        channelId: channelId,
        deletedMessageIds: messageIds,
      );
      final ChannelLastMessageIndex? index = channelLastMessageIndex;
      if (index != null &&
          messageIds.contains(index.lastMessageIdFor(channelId))) {
        final db.Channel? row = await database.channelDao.getChannelById(
          channelId,
        );
        if (row != null) {
          index.setLastMessageId(channelId, row.lastMessageId);
        }
      }
    }
  }

  void _handleTypingStart(TypingStartEvent event) {
    _hydrateEmbeddedMember(event.guildId, event.member);
    _emit(() => onTypingStart?.call(event.channelId, event.userId));
  }

  void _hydrateEmbeddedMember(String? guildId, GuildMemberResponse? member) {
    if (guildId != null && member != null) {
      unawaited(_hydrateMemberIfMissing(guildId, member));
    }
  }

  void _hydrateMentionMembers(
    String? guildId,
    List<GuildMemberResponse> members,
  ) {
    for (final GuildMemberResponse member in members) {
      _hydrateEmbeddedMember(guildId, member);
    }
  }

  Future<void> _ingestMessageThread(
    MessageResponseSchema message,
    String? guildId,
  ) async {
    final ThreadChannelResponse? thread = message.thread;
    final String? threadGuildId = thread?.guildId ?? guildId;
    if (thread == null || threadGuildId == null) {
      return;
    }
    final ChannelResponse channel;
    try {
      channel = ChannelResponse.fromJson(<String, Object?>{
        ...jsonDecode(jsonEncode(thread.toJson())) as Map<String, Object?>,
        'guild_id': threadGuildId,
      });
    } on Object catch (error) {
      talker.warning(
        '[Gateway] Unreadable message thread ${thread.id}: $error',
      );
      return;
    }
    await _handleThreadUpsert(channel, newlyCreated: false);
  }

  Future<void> _hydrateMemberIfMissing(
    String guildId,
    GuildMemberResponse member,
  ) async {
    final existing = await database.memberDao.getMemberByUserId(
      member.user.id,
      guildId,
    );
    if (existing != null) {
      return;
    }
    await _handleMemberUpsert(guildId, member);
  }

  void _handlePresenceUpdate(PresenceUpdateEvent event) {
    final UserPartialResponse? user = event.user;
    _presenceUpdateBatcher.enqueue(
      userId: event.userId,
      status: event.status,
      customStatus: event.customStatus,
      mobile: event.mobile,
      user: user == null ? null : userFromPartialSdk(user),
    );
  }

  Future<void> _handleMemberUpsert(
    String guildId,
    GuildMemberResponse member,
  ) async {
    _emit(() => onGuildMembersSeen?.call(guildId, <String>[member.user.id]));
    await database.transaction(() async {
      await database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
        userFromPartialSdk(member.user),
      ]);
      await database.memberDao.upsertGuildMembersIfChanged(
        guildId,
        <db.MembersCompanion>[memberCompanionFromSdk(member, guildId: guildId)],
      );
    });
  }

  Future<void> _handleMemberRemove(GuildMemberRemoveEvent event) async {
    if (event.userId == _selfUserId) {
      await _removeGuildLocally(event.guildId);
      return;
    }
    await database.memberDao.deleteMember(event.userId, event.guildId);
  }

  Future<void> _handleChannelUpsert(ChannelResponse channel) async {
    stageChannelIndex?.upsertChannel(channel);
    final guildId = channel.guildId;
    if (guildId != null) {
      await database.channelDao.upsertChannel(channelFromSdk(channel, guildId));
      _invalidateMentionCacheForChannel(channel.id, guildId: guildId);
      _emit(() => onChannelPermissionChanged?.call(channel.id));
      for (final db.Channel thread
          in await database.threadDao.getThreadsForParent(channel.id)) {
        _emit(() => onChannelPermissionChanged?.call(thread.id));
      }
      _emit(() => onGuildChannelUpdated?.call(channel.id));
      return;
    }
    await _upsertPrivateChannel(channel);
  }

  Future<void> _upsertPrivateChannel(ChannelResponse channel) async {
    final companion = dmChannelCompanionFromChannelResponse(channel);
    if (companion == null) {
      return;
    }
    _invalidateMentionCacheForChannel(channel.id);
    await database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
      for (final r in dmRecipientUsersFromChannelResponse(channel))
        userFromPartialSdk(r),
    ]);
    await database.dmChannelDao.upsertDmChannels([companion]);
  }

  Future<void> _handleChannelUpdateBulk(List<ChannelResponse> channels) async {
    final List<db.ChannelsCompanion> guildChannels = <db.ChannelsCompanion>[];
    final Set<String> guildIds = <String>{};
    for (final ChannelResponse channel in channels) {
      stageChannelIndex?.upsertChannel(channel);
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
    await database.channelDao.upsertChannelsMerged(guildChannels);
    for (final db.ChannelsCompanion channel in guildChannels) {
      messageMentionContextCache?.invalidateChannel(channel.id.value);
    }
    for (final String guildId in guildIds) {
      messageMentionContextCache?.invalidateGuild(guildId);
      _emit(() => onGuildPermissionsChanged?.call(guildId));
    }
    for (final db.ChannelsCompanion channel in guildChannels) {
      _emit(() => onGuildChannelUpdated?.call(channel.id.value));
    }
  }

  Future<void> _handleChannelDelete(ChannelDeleteEvent event) async {
    final String channelId = event.channelId;
    final List<String> channelIds = <String>[channelId];
    _invalidateMentionCacheForChannel(channelId, guildId: event.guildId);
    if (event.guildId != null) {
      readStateWriteBatcher?.discard(channelId);
    }
    await database.transaction(() async {
      await database.messageDao.deleteMessagesForChannel(channelId);
      await database.composerDraftDao.deleteDraftsForChannels(channelIds);
      await database.notificationDao.deleteMentionRowsForChannels(channelIds);
      if (event.guildId != null) {
        await database.readStateDao.deleteReadState(channelId);
      }
      await database.channelDao.deleteChannel(channelId);
      await database.dmChannelDao.deleteDmChannel(channelId);
    });
    _emit(() => onChannelDelete?.call(channelId));
    stageChannelIndex?.removeChannel(channelId);
    _emit(() => onStageChannelDelete?.call(channelId));
    await _deleteThreadsForParent(channelId);
  }

  Future<void> _deleteThreadsForParent(String parentId) async {
    final List<String> threadIds = await database.transaction(() async {
      final List<String> ids = await database.threadDao.deleteThreadsForParent(
        parentId,
      );
      await database.composerDraftDao.deleteDraftsForChannels(ids);
      await database.notificationDao.deleteMentionRowsForChannels(ids);
      return ids;
    });
    for (final String threadId in threadIds) {
      readStateWriteBatcher?.discard(threadId);
      messageMentionContextCache?.invalidateChannel(threadId);
      _emit(() => onChannelDelete?.call(threadId));
    }
  }

  Future<void> _handleThreadUpsert(
    ChannelResponse thread, {
    required bool newlyCreated,
  }) async {
    final String? guildId = thread.guildId;
    if (guildId == null || !isThreadChannelType(thread.type.json ?? -1)) {
      return;
    }
    await database.transaction(() async {
      await database.channelDao.upsertChannel(channelFromSdk(thread, guildId));
      final ThreadMemberResponse? member = thread.member;
      if (member != null) {
        await database.threadDao.upsertMember(
          threadMemberFromSdk(member, threadId: thread.id, guildId: guildId),
        );
      }
      final String? parentId = thread.parentId;
      if (parentId != null) {
        await database.messageDao.updateThreadJson(
          messageId: thread.id,
          channelId: parentId,
          json: jsonEncode(thread.toJson()),
        );
      }
      if (newlyCreated && parentId != null) {
        final db.Channel? parent = await database.channelDao.getChannelById(
          parentId,
        );
        if (parent != null &&
            isThreadOnlyChannelType(parent.type) &&
            compareSnowflakeIds(thread.id, parent.lastMessageId) > 0) {
          await database.channelDao.setLastMessageId(parentId, thread.id);
          channelLastMessageIndex?.applyBatch(<String, String>{
            parentId: thread.id,
          });
        }
      }
    });
    _invalidateMentionCacheForChannel(thread.id, guildId: guildId);
    _emit(() => onChannelPermissionChanged?.call(thread.id));
  }

  Future<void> _handleThreadDelete(ThreadDeleteEvent event) async {
    await database.messageDao.updateThreadJson(
      messageId: event.id,
      channelId: event.parentId,
      json: null,
    );
    await _removeThreadLocally(event.id);
  }

  Future<void> _removeThreadLocally(String threadId) async {
    await database.transaction(() async {
      await database.messageDao.deleteMessagesForChannel(threadId);
      await database.composerDraftDao.deleteDraftsForChannels(<String>[
        threadId,
      ]);
      await database.notificationDao.deleteMentionRowsForChannels(<String>[
        threadId,
      ]);
      await database.channelDao.deleteChannel(threadId);
      await database.threadDao.deleteMember(threadId);
      await database.readStateDao.markThreadReadStates(<String>[threadId]);
    });
    readStateWriteBatcher?.discard(threadId);
    _invalidateMentionCacheForChannel(threadId);
    _emit(() => onChannelDelete?.call(threadId));
  }

  Future<void> _handleThreadListSync(ThreadListSyncEvent event) async {
    final String guildId = event.guildId;
    final String? selfUserId = _selfUserId;
    final String? openId = openChannelId?.call();
    await database.threadDao.replaceActiveForParents(
      guildId: guildId,
      parentIds: event.channelIds,
      keepIds: <String>{?openId},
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
    messageMentionContextCache?.invalidateGuild(guildId);
    _emit(() => onGuildPermissionsChanged?.call(guildId));
  }

  Future<void> _handleThreadMemberUpdate(ThreadMemberUpdateEvent event) async {
    final String? threadId = event.member.id;
    if (threadId == null) {
      return;
    }
    await database.threadDao.upsertMember(
      threadMemberFromSdk(
        event.member,
        threadId: threadId,
        guildId: event.guildId,
      ),
    );
  }

  Future<void> _handleThreadMembersUpdate(
    ThreadMembersUpdateEvent event,
  ) async {
    final String? selfUserId = _selfUserId;
    await database.threadDao.setMemberCount(event.id, event.memberCount);
    for (final ThreadMemberEntry member
        in event.addedMembers ?? const <ThreadMemberEntry>[]) {
      if (member.userId != selfUserId) {
        continue;
      }
      await database.threadDao.upsertMember(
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
    await database.threadDao.deleteMember(event.id);
    final db.Channel? thread = await database.channelDao.getChannelById(
      event.id,
    );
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
    final ThreadActor? actor = resolveParentThreadActor?.call(
      guildId,
      parentId,
    );
    if (actor == null) {
      return false;
    }
    final db.Member? member = await database.memberDao.getMemberByUserId(
      userId,
      guildId,
    );
    final DateTime? until = member?.communicationDisabledUntil;
    return isThreadModeratorFor(
      ThreadActor(
        permissions: actor.permissions,
        isOwner: actor.isOwner,
        timedOut: until != null && until.isAfter(DateTime.now()),
      ),
    );
  }

  Future<void> _handleUserUpdate(UserUpdateEvent event) async {
    await database.userDao.upsertUserIfChanged(
      db.UsersCompanion.insert(
        id: event.user.id,
        username: event.user.username,
        discriminator: Value(event.user.discriminator),
        globalName: Value(event.user.globalName),
        avatar: Value(event.user.avatar),
        avatarColor: Value(event.user.avatarColor),
        mentionFlags: Value(event.user.mentionFlags?.json),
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
    );
    await database.authSessionDao.updateUserData(
      userId: event.user.id,
      username: event.user.username,
      globalName: event.user.globalName,
      discriminator: event.user.discriminator,
      avatar: event.user.avatar,
      email: event.user.email,
    );
    _emit(() => onCurrentUserUpdate?.call(event.user));
  }

  Future<void> _handleMessageDeleteBulk(MessageDeleteBulkEvent event) async {
    await _lowerThreadMessageCount(
      guildId: event.guildId,
      channelId: event.channelId,
      messageIds: _idsNotDroppedFromBatcher(event.channelId, event.ids),
    );
    await _deleteMessages(channelId: event.channelId, messageIds: event.ids);
    _emit(() => onMessageDeleteBulk?.call(event));
  }

  Future<void> _handleRoleUpsert(String guildId, GuildRoleResponse role) async {
    await database.roleDao.upsertRoles([roleFromSdk(role, guildId)]);
    messageMentionContextCache?.invalidateGuild(guildId);
    _emit(() => onGuildPermissionsChanged?.call(guildId));
  }

  Future<void> _handleRoleUpdateBulk(GuildRoleUpdateBulkEvent event) async {
    await database.roleDao.upsertRoles(
      event.roles.map((r) => roleFromSdk(r, event.guildId)).toList(),
    );
    messageMentionContextCache?.invalidateGuild(event.guildId);
    _emit(() => onGuildPermissionsChanged?.call(event.guildId));
  }

  Future<void> _handleMembersChunk(GuildMembersChunkEvent event) async {
    final List<String> userIds = <String>[
      for (final GuildMemberResponse member in event.members) member.user.id,
    ];
    final List<PresenceUpdateRecord> presenceUpdates =
        _presenceUpdatesFromChunk(event.presences);
    if (event.members.isNotEmpty || presenceUpdates.isNotEmpty) {
      await upsertGuildMembersFromSdk(
        database,
        event.guildId,
        event.members,
        presenceUpdates: presenceUpdates,
      );
    }
    _emit(() {
      onGuildMembersSeen?.call(event.guildId, userIds);
      onMembersChunk?.call(
        event.guildId,
        userIds,
        chunkCount: event.chunkCount,
        nonce: event.nonce,
      );
      final String? selfUserId = _selfUserId;
      if (selfUserId != null && userIds.contains(selfUserId)) {
        onGuildPermissionsChanged?.call(event.guildId);
      }
    });
  }

  List<PresenceUpdateRecord> _presenceUpdatesFromChunk(
    List<Map<String, dynamic>>? presences,
  ) {
    if (presences == null || presences.isEmpty) {
      return const <PresenceUpdateRecord>[];
    }
    final List<PresenceUpdateRecord> updates = <PresenceUpdateRecord>[];
    for (final Map<String, dynamic> presence in presences) {
      final String? userId =
          (presence['user'] as Map<String, dynamic>?)?['id'] as String?;
      final String? status = presence['status'] as String?;
      if (userId == null || status == null) {
        continue;
      }
      updates.add((
        userId: userId,
        status: status,
        customStatus: _presenceCustomStatusFromMap(presence),
        mobile: presence['mobile'] as bool? ?? false,
      ));
    }
    return updates;
  }

  void _handlePresenceUpdateBulk(PresenceUpdateBulkEvent event) {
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
          customStatus: _presenceCustomStatusFromMap(p),
          mobile: p['mobile'] as bool? ?? false,
        ));
      }
    }
    presenceStoreFor(database).applyAll(updates);
    if (users.isNotEmpty) {
      unawaited(database.userDao.upsertUsersIfChanged(users));
    }
  }

  Future<void> _handleGuildCreate(
    GuildCreateData guild, {
    required bool synced,
  }) async {
    final guildId = guild.guild.id;
    if (guild.shouldTreatAsUnavailable) {
      await _handleGuildDelete(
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
    pruned = await database.transaction(() async {
      await database.guildDao.upsertServer(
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
      await database.channelDao.upsertChannelsMerged(channelCompanions);
      _forgetThreads(
        await database.threadDao.reconcileJoined(
          guildId,
          joined,
          listedIds: listedThreadIds,
        ),
        guildId: guildId,
      );

      await database.roleDao.upsertRoles(
        guild.roles.map((r) => roleFromSdk(r, guildId)).toList(),
      );
      final ({List<String> channelIds, Set<String> roleGuildIds}) pruned =
          await _pruneGuildSnapshots(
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
        await database.userDao.upsertUsersIfChanged([
          for (final member in members) userFromPartialSdk(member.user),
        ]);
        await database.memberDao.upsertGuildMembersIfChanged(guildId, [
          for (final member in members)
            memberCompanionFromSdk(member, guildId: guildId),
        ]);
      }

      await database.guildEmojiDao.replaceForGuild(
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

      await database.guildStickerDao.replaceForGuild(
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
    _forgetPrunedChannels(pruned.channelIds);
    messageMentionContextCache?.invalidateGuild(guildId);
    if (_guildAvailabilityGenerations[guildId] == availabilityGeneration) {
      _emit(() => onGuildAvailable?.call(guildId, synced: synced));
      final bool? degraded = guild.degraded;
      if (!synced || degraded != null) {
        _emit(
          () => onGuildDegradedChanged?.call(
            guildId,
            degraded: degraded ?? false,
          ),
        );
      }
    }
    _emit(() => onGuildPermissionsChanged?.call(guildId));
    stageChannelIndex?.replaceGuild(guildId, guild.channels);
    _emit(() => onStageGuildCreate?.call(guild));
    final List<VoiceState> guildVoiceStates =
        stageChannelIndex?.filterStored(guild.voiceStates, _selfUserId) ??
        guild.voiceStates;
    _emit(() => onGuildVoiceStatesSnapshot?.call(guildId, guildVoiceStates));
    _emit(
      () => onGuildThreadsActive?.call(guildId, active: guild.threads != null),
    );
  }

  Future<({List<String> channelIds, Set<String> roleGuildIds})>
  _pruneGuildSnapshots({
    required Map<String, Set<String>> channelIdsByGuildId,
    required Map<String, Set<String>> roleIdsByGuildId,
  }) async {
    final List<String> channelIds = await database.channelDao
        .deleteGuildChannelsNotIn(channelIdsByGuildId);
    final List<String> threadIds = <String>[
      for (final String channelId in channelIds)
        ...await database.threadDao.deleteThreadsForParent(channelId),
    ];
    final List<String> removedIds = <String>[...channelIds, ...threadIds];
    await database.messageDao.deleteMessagesForChannels(channelIds);
    await database.readStateDao.deleteReadStatesForChannels(channelIds);
    await database.composerDraftDao.deleteDraftsForChannels(removedIds);
    await database.notificationDao.deleteMentionRowsForChannels(removedIds);
    return (
      channelIds: removedIds,
      roleGuildIds: await database.roleDao.deleteGuildRolesNotIn(
        roleIdsByGuildId,
      ),
    );
  }

  void _forgetPrunedChannels(List<String> channelIds) {
    for (final String channelId in channelIds) {
      readStateWriteBatcher?.discard(channelId);
      messageMentionContextCache?.invalidateChannel(channelId);
      _emit(() => onChannelDelete?.call(channelId));
    }
  }

  void _forgetThreads(List<String> channelIds, {required String guildId}) {
    for (final String channelId in channelIds) {
      readStateWriteBatcher?.discard(channelId);
      messageMentionContextCache?.invalidateChannel(channelId);
    }
    if (channelIds.isNotEmpty) {
      messageMentionContextCache?.invalidateGuild(guildId);
    }
  }

  void _forgetGuildChannels(String guildId, List<String> channelIds) {
    for (final String channelId in channelIds) {
      readStateWriteBatcher?.discard(channelId);
      messageMentionContextCache?.invalidateChannel(channelId);
    }
    messageMentionContextCache?.invalidateGuild(guildId);
  }

  Future<void> _handleGuildUpdate(GuildUpdateEvent event) async {
    await database.guildDao.upsertServer(guildFromSdk(event.guild.guild));
    _emit(() => onStageGuildUpdate?.call(event.guild.guild));
    _emit(() => onGuildPermissionsChanged?.call(event.guild.guild.id));
  }

  Future<void> _handleRoleDelete(GuildRoleDeleteEvent event) async {
    await database.transaction(() async {
      await database.roleDao.deleteRole(event.roleId);
      await database.memberDao.removeRoleFromGuildMembers(
        event.guildId,
        event.roleId,
      );
      await database.channelDao.removeRoleOverwrites(
        event.guildId,
        event.roleId,
      );
    });
    messageMentionContextCache?.invalidateGuild(event.guildId);
    _emit(() => onGuildPermissionsChanged?.call(event.guildId));
  }

  Future<void> _handleGuildCountsUpdate(GuildCountsUpdateEvent event) async {
    if (event.counts.isEmpty) {
      return;
    }
    await database.guildDao.updateServerCountsBulk(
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
    _emit(() => onGuildCountsUpdate?.call(event));
  }

  int _bumpGuildAvailability(String guildId) =>
      _guildAvailabilityGenerations[guildId] =
          (_guildAvailabilityGenerations[guildId] ?? 0) + 1;

  Future<void> _handleGuildDelete(GuildDeleteEvent event) async {
    final String guildId = event.guildId;
    _bumpGuildAvailability(guildId);
    _emit(
      () => onGuildAvailabilityChanged?.call(
        guildId,
        unavailable: event.unavailable,
        unavailableHidden: event.unavailableHidden,
      ),
    );
    _emit(() => onGuildVoiceEnded?.call(guildId));
    stageChannelIndex?.dropGuild(guildId);
    _emit(() => onStageGuildDelete?.call(guildId));
    _emit(() => onGuildDegradedChanged?.call(guildId, degraded: false));
    if (!event.unavailable) {
      _emit(() => onGuildThreadsActive?.call(guildId, active: false));
      await _removeGuildLocally(guildId);
      return;
    }
    final List<String> channelIds = await clearGuildContentButKeepServer(
      database,
      guildId,
    );
    _forgetGuildChannels(guildId, channelIds);
    _emit(() => onGuildPermissionsEvict?.call(guildId, channelIds));
  }

  Future<void> _removeGuildLocally(String guildId) async {
    final List<String> channelIds = await removeGuildFromLocalDb(
      database,
      guildId,
    );
    _forgetGuildChannels(guildId, channelIds);
    _emit(() => onGuildPermissionsEvict?.call(guildId, channelIds));
    _emit(() => onGuildRemove?.call(guildId));
  }

  Future<void> _handleRelationshipUpsert(
    RelationshipResponse relationship,
  ) async {
    await database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
      userFromPartialSdk(relationship.user),
    ]);
    await database.relationshipDao.upsertRelationships([
      db.RelationshipsCompanion.insert(
        userId: relationship.user.id,
        type: relationship.type.json ?? 1,
        nickname: Value(relationship.nickname),
        since: Value(relationship.since),
      ),
    ]);
    await readStateWriteBatcher?.flushAll();
    _emit(() => onRelationshipsChanged?.call());
  }

  Future<void> _handleRelationshipRemove(RelationshipRemoveEvent event) async {
    await database.relationshipDao.deleteRelationship(event.userId);
    await readStateWriteBatcher?.flushAll();
    _emit(() => onRelationshipsChanged?.call());
  }

  Future<void> _handleReactionAdd(MessageReactionAddEvent event) async {
    _hydrateEmbeddedMember(event.guildId, event.member);
    await _enqueueReactionChange(
      messageId: event.messageId,
      channelId: event.channelId,
      emoji: event.emoji,
      isAdd: true,
      userId: event.userId,
    );
    if (reactionWriteBatcher == null) {
      _emit(
        () => onMessageReactionChange?.call(event.channelId, event.messageId),
      );
    }
  }

  Future<void> _handleReactionRemove(MessageReactionRemoveEvent event) async {
    _hydrateEmbeddedMember(event.guildId, event.member);
    await _enqueueReactionChange(
      messageId: event.messageId,
      channelId: event.channelId,
      emoji: event.emoji,
      isAdd: false,
      userId: event.userId,
    );
    if (reactionWriteBatcher == null) {
      _emit(
        () => onMessageReactionChange?.call(event.channelId, event.messageId),
      );
    }
  }

  Future<void> _enqueueReactionChange({
    required String messageId,
    required String channelId,
    required ReactionEmoji emoji,
    required bool isAdd,
    String? userId,
  }) async {
    final bool isCurrentUser =
        userId != null && _selfUserId != null && userId == _selfUserId;
    if (reactionWriteBatcher != null) {
      reactionWriteBatcher!.enqueue(
        messageId: messageId,
        channelId: channelId,
        emoji: emoji,
        isAdd: isAdd,
        isCurrentUser: isCurrentUser,
      );
      return;
    }
    await messageWriteBatcher?.settle(channelId, <String>[messageId]);
    await _modifyReaction(
      channelId,
      messageId,
      emoji,
      isAdd: isAdd,
      userId: userId,
    );
  }

  Future<void> _handleReactionRemoveAll(
    MessageReactionRemoveAllEvent event,
  ) async {
    await messageWriteBatcher?.settle(event.channelId, <String>[
      event.messageId,
    ]);
    await reactionWriteBatcher?.flush(event.channelId, event.messageId);
    await database.messageDao.updateReactions(
      event.channelId,
      event.messageId,
      '[]',
    );
    _emit(
      () => onMessageReactionChange?.call(event.channelId, event.messageId),
    );
  }

  Future<void> _handleReactionRemoveEmoji(
    MessageReactionRemoveEmojiEvent event,
  ) async {
    await messageWriteBatcher?.settle(event.channelId, <String>[
      event.messageId,
    ]);
    await reactionWriteBatcher?.flush(event.channelId, event.messageId);
    await _removeEmojiReaction(
      event.channelId,
      event.messageId,
      event.emoji.name,
      event.emoji.id,
    );
    _emit(
      () => onMessageReactionChange?.call(event.channelId, event.messageId),
    );
  }

  Future<void> _modifyReaction(
    String channelId,
    String messageId,
    ReactionEmoji emoji, {
    required bool isAdd,
    String? userId,
  }) async {
    final String? reactionsJson = await database.messageDao.getReactionsJson(
      channelId,
      messageId,
    );
    if (reactionsJson == null) {
      return;
    }

    final reactions = decodeMessageReactionsJson(reactionsJson);
    final isCurrentUser =
        userId != null && _selfUserId != null && userId == _selfUserId;

    if (!applyMessageReactionDelta(
      reactions,
      emoji,
      isAdd: isAdd,
      isCurrentUser: isCurrentUser,
    )) {
      return;
    }

    await database.messageDao.updateReactions(
      channelId,
      messageId,
      jsonEncode(reactions),
    );
  }

  Future<void> _removeEmojiReaction(
    String channelId,
    String messageId,
    String emojiName,
    String? emojiId,
  ) async {
    final String? reactionsJson = await database.messageDao.getReactionsJson(
      channelId,
      messageId,
    );
    if (reactionsJson == null) {
      return;
    }

    final reactions = decodeMessageReactionsJson(reactionsJson)
      ..removeWhere(
        (r) =>
            (r['emoji'] as String?) == emojiName &&
            (r['emojiId'] as String?) == emojiId,
      );
    await database.messageDao.updateReactions(
      channelId,
      messageId,
      jsonEncode(reactions),
    );
  }

  Future<void> _handlePollVotes(
    String channelId,
    String messageId,
    List<GatewayPollVote> votes, {
    required bool isAdd,
  }) async {
    _logGatewayDebug(
      () => talker.debug(
        '[Gateway] MESSAGE_POLL_VOTE_${isAdd ? 'ADD' : 'REMOVE'}: '
        '$messageId (${votes.length})',
      ),
    );
    final String? selfUserId = _selfUserId;
    final MessagePoll? poll = await _writePoll(
      channelId,
      messageId,
      (MessagePoll current) => current.applyVotes(<PollVoteDelta>[
        for (final GatewayPollVote vote in votes)
          PollVoteDelta(
            answerId: vote.answerId,
            isAdd: isAdd,
            isCurrentUser: selfUserId != null && vote.userId == selfUserId,
          ),
      ]),
    );
    if (poll != null) {
      _emit(() => onMessagePollChange?.call(channelId, messageId, poll));
    }
  }

  Future<MessagePoll?> _writePoll(
    String channelId,
    String messageId,
    MessagePoll Function(MessagePoll current) update,
  ) async {
    await messageWriteBatcher?.settle(channelId, <String>[messageId]);
    return await database.messageDao.updatePoll(channelId, messageId, update);
  }

  Future<void> _handleMessageAck(MessageAckEvent event) async {
    final mentionCount = event.mentionCount ?? 0;
    final manual = event.manual ?? false;
    final ReadStateAckCursor? cursor = readStateWriteBatcher == null
        ? null
        : await readStateWriteBatcher!.ensureCursor(event.channelId);
    final current = cursor == null
        ? await database.readStateDao.getReadState(event.channelId)
        : null;

    final decision = resolveReadStateServerAckDecision(
      ReadStateServerAckInput(
        messageId: event.messageId,
        ackMessageId: cursor?.lastMessageId ?? current?.lastMessageId,
        serverVersion: cursor?.version ?? current?.version,
        version: event.version,
        manual: manual,
        hasMentionCount: event.mentionCount != null,
      ),
    );

    final shouldWrite = switch (decision.kind) {
      ReadStateServerAckKind.ignoreStaleVersion => false,
      ReadStateServerAckKind.ignoreOlderMessage => false,
      ReadStateServerAckKind.refreshCurrentAck =>
        decision.shouldUpdateMentionCount,
      ReadStateServerAckKind.applyManualAck => true,
      ReadStateServerAckKind.advanceAck => true,
    };
    if (decision.kind != ReadStateServerAckKind.ignoreStaleVersion) {
      unawaited(
        PushNotificationClear.cancelForChannel(
          event.channelId,
          upToMessageId: event.messageId,
        ),
      );
    }
    if (decision.kind != ReadStateServerAckKind.ignoreStaleVersion &&
        decision.kind != ReadStateServerAckKind.ignoreOlderMessage) {
      ackBatcher?.cancelIfCovered(event.channelId, event.messageId);
    }
    if (!shouldWrite) {
      return;
    }

    await readStateWriteBatcher?.flush(event.channelId);
    final String? sticky = await _writeServerAck(
      channelId: event.channelId,
      messageId: event.messageId,
      mentionCount: mentionCount,
      manual: manual,
      current: current,
      stickyUnreadMessageId: cursor?.stickyUnreadMessageId,
      lastPinTimestamp: cursor?.lastPinTimestamp,
      version: event.version ?? cursor?.version,
      flags: event.flags,
    );
    readStateWriteBatcher?.adoptPersisted(
      channelId: event.channelId,
      lastMessageId: event.messageId,
      mentionCount: mentionCount,
      manual: manual,
      stickyUnreadMessageId: sticky,
      lastPinTimestamp: cursor?.lastPinTimestamp ?? current?.lastPinTimestamp,
      version: event.version ?? cursor?.version ?? current?.version,
      flags: event.flags,
    );
    _emit(() => onMessageAcked?.call(event.channelId, manual: manual));
  }

  Future<String?> _writeServerAck({
    required String channelId,
    required String messageId,
    required int mentionCount,
    required bool manual,
    required db.ReadState? current,
    required String? stickyUnreadMessageId,
    required String? lastPinTimestamp,
    required String? version,
    int? flags,
  }) async {
    final existingSticky =
        current?.stickyUnreadMessageId ?? stickyUnreadMessageId;
    final String? newSticky;
    if (manual) {
      newSticky = existingSticky ?? messageId;
    } else if (existingSticky != null &&
        compareSnowflakeIds(messageId, existingSticky) < 0) {
      newSticky = existingSticky;
    } else {
      newSticky = null;
    }
    await upsertReadStateIfChanged(
      database,
      db.ReadStatesCompanion(
        channelId: Value(channelId),
        lastMessageId: Value(messageId),
        mentionCount: Value(mentionCount),
        lastPinTimestamp: Value(current?.lastPinTimestamp ?? lastPinTimestamp),
        manual: Value(manual),
        stickyUnreadMessageId: Value(newSticky),
        version: Value(version ?? current?.version),
        flags: flags == null ? const Value.absent() : Value(flags),
      ),
    );
    final dm = await database.dmChannelDao.getDmChannelById(channelId);
    if (dm != null) {
      await database.dmChannelDao.updateUnreadCount(channelId, mentionCount);
    }
    return newSticky;
  }

  Future<void> _handleReactionAddMany(MessageReactionAddManyEvent event) async {
    await reactionWriteBatcher?.flush(event.channelId, event.messageId);
    final String? reactionsJson = await database.messageDao.getReactionsJson(
      event.channelId,
      event.messageId,
    );
    if (reactionsJson == null) {
      return;
    }
    final reactions = decodeMessageReactionsJson(reactionsJson);
    for (final r in event.reactions) {
      final emoji = r['emoji'] as Map<String, dynamic>?;
      if (emoji == null) {
        continue;
      }
      applyMessageReactionDelta(
        reactions,
        ReactionEmoji(
          name: emoji['name'] as String? ?? '',
          id: emoji['id'] as String?,
        ),
        isAdd: true,
        isCurrentUser: false,
      );
    }
    await database.messageDao.updateReactions(
      event.channelId,
      event.messageId,
      jsonEncode(reactions),
    );
    _emit(
      () => onMessageReactionChange?.call(event.channelId, event.messageId),
    );
  }

  Future<void> _handlePassiveUpdates(PassiveUpdatesEvent event) async {
    final List<VoiceState> voiceStates =
        event.voiceStates ?? const <VoiceState>[];
    _logGatewayDebug(
      () => talker.debug(
        '[Gateway] PASSIVE_UPDATES: '
        'channels=${event.channels.length}, '
        'voiceStates=${voiceStates.length}',
      ),
    );

    if (event.channels.isNotEmpty) {
      await _applyPassiveLastMessageUpdates(
        guildId: event.guildId,
        channels: event.channels,
      );
    }

    if (voiceStates.isNotEmpty) {
      for (final VoiceState voiceState in voiceStates) {
        _hydrateEmbeddedMember(
          voiceState.guildId ?? event.guildId,
          voiceState.member,
        );
      }
      final List<VoiceState> storedVoiceStates = <VoiceState>[
        for (final VoiceState voiceState in voiceStates)
          _storedStageVoiceState(
            voiceState.guildId == null
                ? voiceState.withGuildId(event.guildId)
                : voiceState,
          ),
      ];
      _emit(() => onPassiveVoiceStates?.call(storedVoiceStates));
    }
    final List<GatewayStageCounts>? stageCounts = event.stageCounts;
    if (stageCounts != null && stageCounts.isNotEmpty) {
      _emit(() => onStageCounts?.call(event.guildId, stageCounts));
    }
  }

  VoiceState _storedStageVoiceState(VoiceState voiceState) {
    final StageChannelIndex? index = stageChannelIndex;
    if (index == null) {
      return voiceState;
    }
    return index.storedVoiceState(voiceState, _selfUserId) ??
        voiceState.withChannelId(null);
  }

  Future<void> _cacheStageAudienceUsers(
    StageAudienceListUpdateEvent event,
  ) async {
    final Map<String, GatewayStageAudienceRow> rows =
        <String, GatewayStageAudienceRow>{};
    for (final GatewayStageAudienceOp op in event.ops) {
      switch (op) {
        case GatewayStageAudienceSyncOp():
          for (final GatewayStageAudienceRow row in op.items) {
            if (row.user.username != null) {
              rows[row.userId] = row;
            }
          }
      }
    }
    if (rows.isEmpty) {
      return;
    }
    final Set<String> known = <String>{
      for (final db.User user in await database.userDao.getUsersByIds(
        rows.keys.toList(),
      ))
        user.id,
    };
    final List<db.UsersCompanion> missing = <db.UsersCompanion>[
      for (final GatewayStageAudienceRow row in rows.values)
        if (!known.contains(row.userId))
          db.UsersCompanion.insert(
            id: row.userId,
            username: row.user.username!,
            discriminator: Value(row.user.discriminator ?? '0'),
            globalName: Value(row.user.globalName),
            avatar: Value(row.user.avatar),
            avatarColor: Value(row.user.avatarColor),
            bot: Value(row.user.bot),
            memberSince: Value(dateTimeFromUserSnowflakeOrNull(row.userId)),
          ),
    ];
    await database.userDao.insertMissingUsers(missing);
  }

  void _handleStageVoiceStatesSync(StageVoiceStatesSyncEvent event) {
    final String? selfUserId = _selfUserId;
    final List<VoiceState> synced = <VoiceState>[
      for (final VoiceState voiceState in event.voiceStates)
        if (voiceState.connectionId != null &&
            voiceState.userId != selfUserId &&
            voiceState.channelId == event.channelId)
          voiceState.withGuildId(voiceState.guildId ?? event.guildId),
    ];
    _emit(
      () =>
          onStageVoiceStatesSync?.call(event.guildId, event.channelId, synced),
    );
  }

  Future<void> _applyPassiveLastMessageUpdates({
    required String guildId,
    required Map<String, String> channels,
  }) async {
    final updates = <String, String>{};
    final Map<String, db.Channel> known = <String, db.Channel>{
      for (final db.Channel channel
          in await database.channelDao.getChannelsByIds(channels.keys.toList()))
        channel.id: channel,
    };
    for (final entry in channels.entries) {
      final db.Channel? channel = known[entry.key];
      if (channel == null ||
          channel.guildId != guildId ||
          !(isGuildTextBasedChannel(channel.type) ||
              isThreadChannelType(channel.type))) {
        continue;
      }
      final existing = channel.lastMessageId;
      if (existing != null && compareSnowflakeIds(entry.value, existing) <= 0) {
        continue;
      }
      updates[entry.key] = entry.value;
    }
    if (updates.isEmpty) {
      return;
    }
    await database.transaction(() async {
      for (final entry in updates.entries) {
        await database.channelDao.advanceLastMessageIdSilently(
          entry.key,
          entry.value,
        );
      }
    });
    channelLastMessageIndex?.applyBatch(updates);
  }

  Future<void> _handleGuildEmojisUpdate(GuildEmojisUpdateEvent event) async {
    await database.guildEmojiDao.replaceForGuild(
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

  Future<void> _handleGuildStickersUpdate(
    GuildStickersUpdateEvent event,
  ) async {
    await database.guildStickerDao.replaceForGuild(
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

  void _invalidateMentionCacheForChannel(String channelId, {String? guildId}) {
    messageMentionContextCache?.invalidateChannel(channelId);
    if (guildId != null) {
      messageMentionContextCache?.invalidateGuild(guildId);
    }
  }
}

List<db.FavoriteMemesTableCompanion> _favoriteMemeCompanions(
  List<Map<String, dynamic>> memes,
) {
  final companions = <db.FavoriteMemesTableCompanion>[];
  for (final meme in memes) {
    final companion = _favoriteMemeCompanion(meme);
    if (companion != null) {
      companions.add(companion);
    }
  }
  return companions;
}

db.FavoriteMemesTableCompanion? _favoriteMemeCompanion(
  Map<String, dynamic> meme,
) {
  final id = _gatewaySnowflakeId(meme['id']);
  if (id == null) {
    return null;
  }
  final data = Map<String, dynamic>.from(meme)..['id'] = id;
  return db.FavoriteMemesTableCompanion(
    id: Value(id),
    data: Value(jsonEncode(data)),
  );
}

String? _gatewaySnowflakeId(Object? value) {
  if (value is String) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  if (value is int) {
    return value.toString();
  }
  if (value is BigInt) {
    return value.toString();
  }
  return null;
}

Map<String, List<T>> _withoutEmptyLists<T>(Map<String, List<T>> lists) =>
    <String, List<T>>{
      for (final MapEntry<String, List<T>> entry in lists.entries)
        if (entry.value.isNotEmpty) entry.key: entry.value,
    };
