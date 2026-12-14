import 'package:fluxer_app/features/search/domain/parsed_params.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_dart/export.dart';

GlobalSearchMessagesRequest buildGlobalSearchMessagesRequest(
  MessageSearchQuery query,
) {
  final ParsedSearchParams parsed = query.parsed;
  final (MessageSortField, MessageSortOrder) sort = _messageSort(query.sort);

  return GlobalSearchMessagesRequest(
    page: query.page,
    maxId: _blankToNull(parsed.maxId),
    minId: _blankToNull(parsed.minId),
    content: _blankToNull(parsed.content),
    contents: _nonEmpty(parsed.contents),
    exactPhrases: _nonEmpty(parsed.exactPhrases),
    channelId: _nonEmpty(parsed.channelIds),
    channelIds: _nonEmpty(parsed.channelIds),
    excludeChannelId: _nonEmpty(parsed.excludeChannelIds),
    authorId: _nonEmpty(parsed.authorIds),
    excludeAuthorId: _nonEmpty(parsed.excludeAuthorIds),
    mentions: _nonEmpty(parsed.mentions),
    excludeMentions: _nonEmpty(parsed.excludeMentions),
    mentionEveryone: parsed.mentionEveryone,
    pinned: parsed.pinned,
    has: _mapAll(parsed.has, _contentType),
    excludeHas: _mapAll(parsed.excludeHas, _contentType),
    authorType: _mapAll(parsed.authorTypes, _authorType),
    embedType: _mapAll(parsed.embedTypes, _embedType),
    excludeEmbedType: _mapAll(parsed.excludeEmbedTypes, _embedType),
    embedProvider: _nonEmpty(parsed.embedProviders),
    excludeEmbedProvider: _nonEmpty(parsed.excludeEmbedProviders),
    linkHostname: _nonEmpty(parsed.linkHostnames),
    excludeLinkHostname: _nonEmpty(parsed.excludeLinkHostnames),
    attachmentFilename: _nonEmpty(parsed.attachmentFilenames),
    excludeAttachmentFilename: _nonEmpty(parsed.excludeAttachmentFilenames),
    attachmentExtension: _nonEmpty(parsed.attachmentExtensions),
    excludeAttachmentExtension: _nonEmpty(parsed.excludeAttachmentExtensions),
    sortBy: switch (parsed.sortBy) {
      null => sort.$1,
      'relevance' => MessageSortField.relevance,
      _ => MessageSortField.timestamp,
    },
    sortOrder: switch (parsed.sortOrder) {
      null => sort.$2,
      'asc' => MessageSortOrder.asc,
      _ => MessageSortOrder.desc,
    },
    includeNsfw: parsed.includeNsfw ?? false,
    scope: _messageSearchScope(query.scope),
    contextChannelId: _blankToNull(query.channelId),
    contextGuildId: _blankToNull(query.guildId),
  );
}

String? _blankToNull(String? value) {
  final String? trimmed = value?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return null;
  }
  return trimmed;
}

List<T>? _nonEmpty<T>(List<T> values) => values.isEmpty ? null : values;

List<T>? _mapAll<T>(List<String> values, T? Function(String value) map) {
  final List<T> mapped = <T>[
    for (final String value in values) ?map(value.toLowerCase()),
  ];
  return mapped.isEmpty ? null : mapped;
}

MessageSearchScope _messageSearchScope(MessageSearchScopeFilter scope) =>
    switch (scope) {
      MessageSearchScopeFilter.current => MessageSearchScope.current,
      MessageSearchScopeFilter.openDms => MessageSearchScope.openDms,
      MessageSearchScopeFilter.allDms => MessageSearchScope.allDms,
      MessageSearchScopeFilter.allGuilds => MessageSearchScope.allGuilds,
      MessageSearchScopeFilter.all => MessageSearchScope.all,
      MessageSearchScopeFilter.openDmsAndAllGuilds =>
        MessageSearchScope.openDmsAndAllGuilds,
    };

(MessageSortField, MessageSortOrder) _messageSort(
  MessageSearchSortFilter sort,
) => switch (sort) {
  MessageSearchSortFilter.newest => (
    MessageSortField.timestamp,
    MessageSortOrder.desc,
  ),
  MessageSearchSortFilter.oldest => (
    MessageSortField.timestamp,
    MessageSortOrder.asc,
  ),
  MessageSearchSortFilter.relevance => (
    MessageSortField.relevance,
    MessageSortOrder.desc,
  ),
};

MessageContentType? _contentType(String value) => switch (value) {
  'image' => MessageContentType.image,
  'video' => MessageContentType.video,
  'sound' => MessageContentType.sound,
  'file' => MessageContentType.file,
  'link' => MessageContentType.link,
  'embed' => MessageContentType.embed,
  'sticker' => MessageContentType.sticker,
  'poll' => MessageContentType.poll,
  'snapshot' => MessageContentType.snapshot,
  _ => null,
};

MessageAuthorType? _authorType(String value) => switch (value) {
  'user' => MessageAuthorType.user,
  'bot' => MessageAuthorType.bot,
  'webhook' => MessageAuthorType.webhook,
  _ => null,
};

MessageEmbedType? _embedType(String value) => switch (value) {
  'image' => MessageEmbedType.image,
  'video' => MessageEmbedType.video,
  'sound' => MessageEmbedType.sound,
  'article' => MessageEmbedType.article,
  _ => null,
};
