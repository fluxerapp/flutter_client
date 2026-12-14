import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

IconData searchScopeIcon(MessageSearchScopeFilter value) => switch (value) {
  MessageSearchScopeFilter.current => PhosphorIconsBold.hash,
  MessageSearchScopeFilter.openDms => PhosphorIconsFill.chatCenteredDots,
  MessageSearchScopeFilter.allDms => PhosphorIconsFill.chatCircle,
  MessageSearchScopeFilter.allGuilds => PhosphorIconsFill.globe,
  MessageSearchScopeFilter.all => PhosphorIconsFill.users,
  MessageSearchScopeFilter.openDmsAndAllGuilds => PhosphorIconsFill.users,
};

IconData searchSortIcon(MessageSearchSortFilter value) => switch (value) {
  MessageSearchSortFilter.newest => PhosphorIconsFill.clockCounterClockwise,
  MessageSearchSortFilter.oldest => PhosphorIconsFill.clockClockwise,
  MessageSearchSortFilter.relevance => PhosphorIconsFill.sparkle,
};

IconData searchContentIcon(MessageSearchContentFilter value) => switch (value) {
  MessageSearchContentFilter.image => PhosphorIconsFill.image,
  MessageSearchContentFilter.video => PhosphorIconsFill.videoCamera,
  MessageSearchContentFilter.audio => PhosphorIconsFill.musicNote,
  MessageSearchContentFilter.file => PhosphorIconsBold.file,
  MessageSearchContentFilter.link => PhosphorIconsFill.link,
  MessageSearchContentFilter.embed => PhosphorIconsFill.browser,
  MessageSearchContentFilter.sticker => PhosphorIconsFill.sticker,
  MessageSearchContentFilter.poll => PhosphorIconsFill.chartBar,
  MessageSearchContentFilter.forward => PhosphorIconsFill.shareFat,
};

IconData searchFilterIcon(SearchTokenKind kind) => switch (kind) {
  SearchTokenKind.from => PhosphorIconsFill.user,
  SearchTokenKind.mentions => PhosphorIconsBold.at,
  SearchTokenKind.channel => PhosphorIconsBold.hash,
  SearchTokenKind.has => PhosphorIconsFill.paperclip,
  SearchTokenKind.during => PhosphorIconsFill.calendarBlank,
  SearchTokenKind.before => PhosphorIconsFill.calendarMinus,
  SearchTokenKind.after => PhosphorIconsFill.calendarPlus,
  SearchTokenKind.pinned => PhosphorIconsFill.pushPin,
  SearchTokenKind.authorType => PhosphorIconsFill.robot,
};
