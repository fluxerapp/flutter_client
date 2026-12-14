import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String searchScopeLabel(
  FluxerLocalizations l10n,
  MessageSearchScopeFilter value, {
  required bool isGuildChannel,
}) => switch (value) {
  MessageSearchScopeFilter.current =>
    isGuildChannel
        ? l10n.channelDetailsSearchScopeCurrentCommunity
        : l10n.channelDetailsSearchScopeCurrentDm,
  MessageSearchScopeFilter.allGuilds =>
    l10n.channelDetailsSearchScopeAllCommunities,
  MessageSearchScopeFilter.allDms =>
    isGuildChannel
        ? l10n.channelDetailsSearchScopeAllDmsOnlyGuild
        : l10n.channelDetailsSearchScopeAllDms,
  MessageSearchScopeFilter.openDms =>
    isGuildChannel
        ? l10n.channelDetailsSearchScopeOpenDmsOnlyGuild
        : l10n.channelDetailsSearchScopeOpenDms,
  MessageSearchScopeFilter.all =>
    l10n.channelDetailsSearchScopeAllDmsAndCommunities,
  MessageSearchScopeFilter.openDmsAndAllGuilds =>
    l10n.channelDetailsSearchScopeOpenDmsAndCommunities,
};

String searchScopeDescription(
  FluxerLocalizations l10n,
  MessageSearchScopeFilter value, {
  required bool isGuildChannel,
}) => switch (value) {
  MessageSearchScopeFilter.current =>
    isGuildChannel
        ? l10n.channelDetailsSearchScopeCurrentCommunityDescription
        : l10n.channelDetailsSearchScopeCurrentDmDescription,
  MessageSearchScopeFilter.allGuilds =>
    l10n.channelDetailsSearchScopeAllCommunitiesDescription,
  MessageSearchScopeFilter.allDms =>
    isGuildChannel
        ? l10n.channelDetailsSearchScopeAllDmsOnlyGuildDescription
        : l10n.channelDetailsSearchScopeAllDmsDescription,
  MessageSearchScopeFilter.openDms =>
    isGuildChannel
        ? l10n.channelDetailsSearchScopeOpenDmsOnlyGuildDescription
        : l10n.channelDetailsSearchScopeOpenDmsDescription,
  MessageSearchScopeFilter.all =>
    l10n.channelDetailsSearchScopeAllDmsAndCommunitiesDescription,
  MessageSearchScopeFilter.openDmsAndAllGuilds =>
    l10n.channelDetailsSearchScopeOpenDmsAndCommunitiesDescription,
};

String searchSortLabel(
  FluxerLocalizations l10n,
  MessageSearchSortFilter value,
) => switch (value) {
  MessageSearchSortFilter.newest => l10n.channelDetailsSearchSortNewest,
  MessageSearchSortFilter.oldest => l10n.channelDetailsSearchSortOldest,
  MessageSearchSortFilter.relevance => l10n.channelDetailsSearchSortRelevance,
};

String searchSortDescription(
  FluxerLocalizations l10n,
  MessageSearchSortFilter value,
) => switch (value) {
  MessageSearchSortFilter.newest =>
    l10n.channelDetailsSearchSortNewestDescription,
  MessageSearchSortFilter.oldest =>
    l10n.channelDetailsSearchSortOldestDescription,
  MessageSearchSortFilter.relevance =>
    l10n.channelDetailsSearchSortRelevanceDescription,
};

String searchContentLabel(
  FluxerLocalizations l10n,
  MessageSearchContentFilter value,
) => switch (value) {
  MessageSearchContentFilter.image => l10n.channelDetailsSearchContentImage,
  MessageSearchContentFilter.video => l10n.channelDetailsSearchContentVideo,
  MessageSearchContentFilter.audio => l10n.channelDetailsSearchContentAudio,
  MessageSearchContentFilter.file => l10n.channelDetailsSearchContentFile,
  MessageSearchContentFilter.link => l10n.channelDetailsSearchContentLink,
  MessageSearchContentFilter.embed => l10n.channelDetailsSearchContentEmbed,
  MessageSearchContentFilter.sticker => l10n.channelDetailsSearchContentSticker,
  MessageSearchContentFilter.poll => l10n.channelDetailsSearchContentPoll,
  MessageSearchContentFilter.forward => l10n.channelDetailsSearchContentForward,
};

String searchContentDescription(
  FluxerLocalizations l10n,
  MessageSearchContentFilter value,
) => switch (value) {
  MessageSearchContentFilter.image =>
    l10n.channelDetailsSearchContentImageDescription,
  MessageSearchContentFilter.video =>
    l10n.channelDetailsSearchContentVideoDescription,
  MessageSearchContentFilter.audio =>
    l10n.channelDetailsSearchContentAudioDescription,
  MessageSearchContentFilter.file =>
    l10n.channelDetailsSearchContentFileDescription,
  MessageSearchContentFilter.link =>
    l10n.channelDetailsSearchContentLinkDescription,
  MessageSearchContentFilter.embed =>
    l10n.channelDetailsSearchContentEmbedDescription,
  MessageSearchContentFilter.sticker =>
    l10n.channelDetailsSearchContentStickerDescription,
  MessageSearchContentFilter.poll =>
    l10n.channelDetailsSearchContentPollDescription,
  MessageSearchContentFilter.forward =>
    l10n.channelDetailsSearchContentForwardDescription,
};

String searchAuthorTypeLabel(FluxerLocalizations l10n, String value) =>
    switch (value) {
      'user' => l10n.channelDetailsSearchAuthorTypeUser,
      'bot' => l10n.channelDetailsSearchAuthorTypeBot,
      'webhook' => l10n.channelDetailsSearchAuthorTypeWebhook,
      _ => value,
    };

String searchFilterDescription(FluxerLocalizations l10n, String filterKey) =>
    switch (filterKey) {
      'from' => l10n.channelHeaderSearchFilterDescFrom,
      '-from' || '-mentions' => l10n.channelHeaderSearchFilterDescExcludeUser,
      'mentions' => l10n.channelHeaderSearchFilterDescMentions,
      'has' => l10n.channelHeaderSearchFilterDescHas,
      '-has' => l10n.channelHeaderSearchFilterDescExcludeHas(
        l10n.channelHeaderSearchFilterDescHas,
      ),
      'before' => l10n.channelHeaderSearchFilterDescBefore,
      'on' => l10n.channelHeaderSearchFilterDescOn,
      'during' => l10n.channelHeaderSearchFilterDescDuring,
      'after' => l10n.channelHeaderSearchFilterDescAfter,
      'in' => l10n.channelHeaderSearchFilterDescIn,
      '-in' => l10n.channelHeaderSearchFilterDescExcludeIn,
      'pinned' => l10n.channelHeaderSearchFilterDescPinned,
      'author-type' => l10n.channelHeaderSearchFilterDescAuthorType,
      'link' => l10n.channelHeaderSearchFilterDescLinkFrom,
      '-link' => l10n.channelHeaderSearchFilterDescExcludeLink,
      'filename' => l10n.channelHeaderSearchFilterDescFileName,
      '-filename' => l10n.channelHeaderSearchFilterDescExcludeFileName,
      'ext' => l10n.channelHeaderSearchFilterDescFileType,
      '-ext' => l10n.channelHeaderSearchFilterDescExcludeFileType,
      'sort' => l10n.channelHeaderSearchFilterDescSort,
      'order' => l10n.channelHeaderSearchFilterDescOrder,
      _ => '',
    };

String searchFilterLabel(FluxerLocalizations l10n, SearchTokenKind kind) =>
    switch (kind) {
      SearchTokenKind.from => l10n.channelSearchFilterFromLabel,
      SearchTokenKind.mentions => l10n.channelSearchFilterMentionsLabel,
      SearchTokenKind.channel => l10n.channelSearchFilterInLabel,
      SearchTokenKind.has => l10n.channelSearchFilterHasLabel,
      SearchTokenKind.during => l10n.channelSearchFilterDuringLabel,
      SearchTokenKind.before => l10n.channelSearchFilterBeforeLabel,
      SearchTokenKind.after => l10n.channelSearchFilterAfterLabel,
      SearchTokenKind.pinned => l10n.channelSearchFilterPinnedLabel,
      SearchTokenKind.authorType => l10n.channelSearchFilterAuthorTypeLabel,
    };
