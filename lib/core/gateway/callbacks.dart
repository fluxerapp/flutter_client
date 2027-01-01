import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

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

typedef PollAnswerlessVotesCallback =
    void Function(String channelId, String messageId, {required int change});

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

typedef VoiceServerFluxerUpdateCallback =
    void Function(VoiceServerFluxerUpdateEvent event);

typedef StreamCreateCallback = void Function(StreamCreateEvent event);

typedef StreamServerUpdateCallback =
    void Function(StreamServerUpdateEvent event);

typedef StreamDeleteCallback = void Function(StreamDeleteEvent event);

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

typedef SoundboardEventCallback = void Function(GatewayEvent event);

typedef VoiceJoinQueuedCallback = void Function(VoiceJoinQueuedEvent event);

typedef StageVoiceStatesSyncCallback =
    void Function(String guildId, String channelId, List<VoiceState> states);

typedef FavoritesReadyCallback = void Function(FavoritesStateResponse? state);

typedef FavoriteItemCreateCallback =
    void Function(FavoriteItemCreateEvent event);

typedef FavoriteItemsChangeCallback =
    void Function(List<FavoriteItemResponse> items, String? version);

typedef FavoriteItemDeleteCallback =
    void Function(FavoriteItemDeleteEvent event);

typedef FavoritesStateUpdateCallback =
    void Function(FavoritesStateUpdateEvent event);

typedef SavedMessageItemCallback = void Function(SavedMessageItemResponse item);

typedef SavedMessageItemDeleteCallback =
    void Function(SavedMessageItemDeleteEvent event);
