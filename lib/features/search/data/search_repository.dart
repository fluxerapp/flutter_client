import 'dart:convert';

import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/search/data/request_builder.dart';
import 'package:fluxer_app/features/search/data/result_dm_conversation.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';
import 'package:fluxer_app/shared/utils/sdk_converters.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/rest.dart';

class MessageSearchRepository {
  const MessageSearchRepository(
    this._client,
    this._database,
    this._currentUserId, {
    required this._workerApi,
    this._withSavedState,
  });

  final FluxerClient _client;
  final FluxerWorkerApi _workerApi;
  final bool Function()? _withSavedState;
  final db.FluxerDatabase _database;
  final String? _currentUserId;

  Future<MessageSearchPage> searchMessages(MessageSearchQuery query) async {
    final bool withSaved = _withSavedState?.call() ?? false;
    final MessageSearchOutcome outcome = await _workerApi.searchMessages(
      body: buildGlobalSearchMessagesRequest(query),
      withSaved: withSaved,
    );
    final results = outcome.results;
    if (outcome.indexing || results == null) {
      return const MessageSearchPage.indexing();
    }
    if (withSaved) {
      await _database.savedMessageDao.applySavedStates(<String, bool>{
        for (final MessageResponseSchema message in results.messages)
          if (message.saved case final bool saved) message.id: saved,
      });
    }

    final List<ChannelResponse> threads = <ChannelResponse>[
      for (final ThreadChannelResponse thread
          in results.threads ?? const <ThreadChannelResponse>[])
        ChannelResponse.fromJson(
          jsonDecode(jsonEncode(thread.toJson())) as Map<String, Object?>,
        ),
    ];
    final channelById =
        <String, ({String? guildId, String? name, DmConversation? dm})>{
          for (final channel in <ChannelResponse>[
            ...results.channels,
            ...threads,
          ])
            channel.id: (
              guildId: channel.guildId,
              name: channel.name,
              dm: searchResultDmConversation(channel),
            ),
        };

    await _upsertChannels(<ChannelResponse>[...results.channels, ...threads]);
    await _upsertThreadMembers(threads, results.members);
    await _database.userDao.upsertUsersIfChanged(<db.UsersCompanion>[
      ...results.messages
          .where((message) => message.webhookId == null)
          .map((message) => userFromPartialSdk(message.author)),
      for (final ChannelResponse channel in results.channels)
        ...dmRecipientUsersFromChannelResponse(channel).map(userFromPartialSdk),
    ]);

    final mentionContexts = <String, MessageMentionContext>{};
    for (final channelId
        in results.messages.map((message) => message.channelId).toSet()) {
      mentionContexts[channelId] = await buildMessageMentionContext(
        _database,
        currentUserId: _currentUserId,
        channelId: channelId,
      );
    }
    final entries = <MessageSearchResultEntry>[
      for (final result in results.messages)
        MessageSearchResultEntry(
          message: Message.fromSdk(result, currentUserId: _currentUserId)
              .copyWith(
                isMentioned: messageMentionsUser(
                  mentionContexts[result.channelId]!,
                  authorId: result.author.id,
                  mentionedUserIds: result.mentions.map((u) => u.id).toList(),
                  mentionEveryone: result.mentionEveryone,
                  mentionRoleIds: result.mentionRoles,
                ),
              ),
          guildId: channelById[result.channelId]?.guildId,
          channelName: channelById[result.channelId]?.name,
          dm: channelById[result.channelId]?.dm,
        ),
    ];

    await _database.messageDao.upsertMessages(
      entries.map((entry) => entry.message.toCompanion()).toList(),
    );

    final mentionedChannels = entries
        .where((e) => e.message.isMentioned)
        .map((e) => e.message.channelId)
        .toSet();
    if (mentionedChannels.isNotEmpty) {
      final readStateRepo = ReadStateRepository(_client, _database);
      for (final channelId in mentionedChannels) {
        await readStateRepo.recomputeMentionsAfterBackfill(
          channelId: channelId,
          currentUserId: _currentUserId,
        );
      }
    }

    return MessageSearchPage(
      results: entries,
      total: results.total,
      page: results.page,
      hitsPerPage: results.hitsPerPage,
      indexing: false,
    );
  }

  Future<void> _upsertChannels(List<ChannelResponse> channels) async {
    final companions = <db.ChannelsCompanion>[];
    for (final channel in channels) {
      final guildId = channel.guildId;
      if (guildId == null || guildId.isEmpty) {
        continue;
      }
      companions.add(channelFromSdk(channel, guildId));
    }
    if (companions.isEmpty) {
      return;
    }
    await _database.channelDao.upsertChannelsMerged(companions);
  }

  Future<void> _upsertThreadMembers(
    List<ChannelResponse> threads,
    List<ThreadMemberResponse>? members,
  ) async {
    if (members == null || members.isEmpty) {
      return;
    }
    final Map<String, String> guildByThreadId = <String, String>{
      for (final ChannelResponse thread in threads)
        if (thread.guildId case final String guildId when guildId.isNotEmpty)
          thread.id: guildId,
    };
    for (final ThreadMemberResponse member in members) {
      final String? threadId = member.id;
      final String? guildId = threadId == null
          ? null
          : guildByThreadId[threadId];
      if (threadId == null || guildId == null) {
        continue;
      }
      await _database.threadDao.upsertMember(
        threadMemberFromSdk(member, threadId: threadId, guildId: guildId),
      );
    }
  }
}
