import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';

class ParsedSearchParams {
  const ParsedSearchParams({
    this.content,
    this.contents = const <String>[],
    this.exactPhrases = const <String>[],
    this.minId,
    this.maxId,
    this.channelIds = const <String>[],
    this.excludeChannelIds = const <String>[],
    this.authorIds = const <String>[],
    this.excludeAuthorIds = const <String>[],
    this.mentions = const <String>[],
    this.excludeMentions = const <String>[],
    this.mentionEveryone,
    this.pinned,
    this.has = const <String>[],
    this.excludeHas = const <String>[],
    this.authorTypes = const <String>[],
    this.excludeAuthorTypes = const <String>[],
    this.embedTypes = const <String>[],
    this.excludeEmbedTypes = const <String>[],
    this.embedProviders = const <String>[],
    this.excludeEmbedProviders = const <String>[],
    this.linkHostnames = const <String>[],
    this.excludeLinkHostnames = const <String>[],
    this.attachmentFilenames = const <String>[],
    this.excludeAttachmentFilenames = const <String>[],
    this.attachmentExtensions = const <String>[],
    this.excludeAttachmentExtensions = const <String>[],
    this.sortBy,
    this.sortOrder,
    this.scope,
    this.includeNsfw,
  });

  final String? content;
  final List<String> contents;
  final List<String> exactPhrases;
  final String? minId;
  final String? maxId;
  final List<String> channelIds;
  final List<String> excludeChannelIds;
  final List<String> authorIds;
  final List<String> excludeAuthorIds;
  final List<String> mentions;
  final List<String> excludeMentions;
  final bool? mentionEveryone;
  final bool? pinned;
  final List<String> has;
  final List<String> excludeHas;
  final List<String> authorTypes;
  final List<String> excludeAuthorTypes;
  final List<String> embedTypes;
  final List<String> excludeEmbedTypes;
  final List<String> embedProviders;
  final List<String> excludeEmbedProviders;
  final List<String> linkHostnames;
  final List<String> excludeLinkHostnames;
  final List<String> attachmentFilenames;
  final List<String> excludeAttachmentFilenames;
  final List<String> attachmentExtensions;
  final List<String> excludeAttachmentExtensions;
  final String? sortBy;
  final String? sortOrder;
  final MessageSearchScopeFilter? scope;
  final bool? includeNsfw;

  bool get hasSearchTerms =>
      (content?.trim().isNotEmpty ?? false) ||
      contents.isNotEmpty ||
      exactPhrases.isNotEmpty ||
      minId != null ||
      maxId != null ||
      channelIds.isNotEmpty ||
      excludeChannelIds.isNotEmpty ||
      authorIds.isNotEmpty ||
      excludeAuthorIds.isNotEmpty ||
      mentions.isNotEmpty ||
      excludeMentions.isNotEmpty ||
      (mentionEveryone ?? false) ||
      pinned != null ||
      has.isNotEmpty ||
      excludeHas.isNotEmpty ||
      authorTypes.isNotEmpty ||
      excludeAuthorTypes.isNotEmpty ||
      embedTypes.isNotEmpty ||
      excludeEmbedTypes.isNotEmpty ||
      embedProviders.isNotEmpty ||
      excludeEmbedProviders.isNotEmpty ||
      linkHostnames.isNotEmpty ||
      excludeLinkHostnames.isNotEmpty ||
      attachmentFilenames.isNotEmpty ||
      excludeAttachmentFilenames.isNotEmpty ||
      attachmentExtensions.isNotEmpty ||
      excludeAttachmentExtensions.isNotEmpty ||
      includeNsfw != null;

  Set<MessageSearchContentFilter> get hasContentFilters {
    final Set<MessageSearchContentFilter> values =
        <MessageSearchContentFilter>{};
    for (final String value in has) {
      final MessageSearchContentFilter? mapped =
          MessageSearchContentFilter.fromHasValue(value);
      if (mapped != null) {
        values.add(mapped);
      }
    }
    return values;
  }

  ParsedSearchParams copyWith({
    String? content,
    List<String>? contents,
    List<String>? exactPhrases,
    String? minId,
    String? maxId,
    List<String>? channelIds,
    List<String>? excludeChannelIds,
    List<String>? authorIds,
    List<String>? excludeAuthorIds,
    List<String>? mentions,
    List<String>? excludeMentions,
    bool? mentionEveryone,
    bool? pinned,
    List<String>? has,
    List<String>? excludeHas,
    List<String>? authorTypes,
    List<String>? excludeAuthorTypes,
    List<String>? embedTypes,
    List<String>? excludeEmbedTypes,
    List<String>? embedProviders,
    List<String>? excludeEmbedProviders,
    List<String>? linkHostnames,
    List<String>? excludeLinkHostnames,
    List<String>? attachmentFilenames,
    List<String>? excludeAttachmentFilenames,
    List<String>? attachmentExtensions,
    List<String>? excludeAttachmentExtensions,
    String? sortBy,
    String? sortOrder,
    MessageSearchScopeFilter? scope,
    bool? includeNsfw,
  }) {
    return ParsedSearchParams(
      content: content ?? this.content,
      contents: contents ?? this.contents,
      exactPhrases: exactPhrases ?? this.exactPhrases,
      minId: minId ?? this.minId,
      maxId: maxId ?? this.maxId,
      channelIds: channelIds ?? this.channelIds,
      excludeChannelIds: excludeChannelIds ?? this.excludeChannelIds,
      authorIds: authorIds ?? this.authorIds,
      excludeAuthorIds: excludeAuthorIds ?? this.excludeAuthorIds,
      mentions: mentions ?? this.mentions,
      excludeMentions: excludeMentions ?? this.excludeMentions,
      mentionEveryone: mentionEveryone ?? this.mentionEveryone,
      pinned: pinned ?? this.pinned,
      has: has ?? this.has,
      excludeHas: excludeHas ?? this.excludeHas,
      authorTypes: authorTypes ?? this.authorTypes,
      excludeAuthorTypes: excludeAuthorTypes ?? this.excludeAuthorTypes,
      embedTypes: embedTypes ?? this.embedTypes,
      excludeEmbedTypes: excludeEmbedTypes ?? this.excludeEmbedTypes,
      embedProviders: embedProviders ?? this.embedProviders,
      excludeEmbedProviders:
          excludeEmbedProviders ?? this.excludeEmbedProviders,
      linkHostnames: linkHostnames ?? this.linkHostnames,
      excludeLinkHostnames: excludeLinkHostnames ?? this.excludeLinkHostnames,
      attachmentFilenames: attachmentFilenames ?? this.attachmentFilenames,
      excludeAttachmentFilenames:
          excludeAttachmentFilenames ?? this.excludeAttachmentFilenames,
      attachmentExtensions: attachmentExtensions ?? this.attachmentExtensions,
      excludeAttachmentExtensions:
          excludeAttachmentExtensions ?? this.excludeAttachmentExtensions,
      sortBy: sortBy ?? this.sortBy,
      sortOrder: sortOrder ?? this.sortOrder,
      scope: scope ?? this.scope,
      includeNsfw: includeNsfw ?? this.includeNsfw,
    );
  }
}
