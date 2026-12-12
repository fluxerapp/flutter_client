import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/domain/snapshot_message.dart';
import 'package:fluxer_app/features/bookmarks/providers/bookmark_items_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/moderation/domain/iar_context.dart';
import 'package:fluxer_app/features/moderation/presentation/report_flow/open_report_flow.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_dart/export.dart' as sdk;

enum BookmarkAction { jump, copy, label, report, remove }

List<BookmarkAction> bookmarkActions(BookmarkItem item) {
  final bool hidden = item.contentHidden ?? false;
  return <BookmarkAction>[
    if (item.available) BookmarkAction.jump,
    if (item.message != null && !hidden && item.message!.content.isNotEmpty)
      BookmarkAction.copy,
    BookmarkAction.label,
    if (item.snapshot == sdk.SavedMessageItemResponseSnapshotSnapshot.full &&
        !hidden)
      BookmarkAction.report,
    BookmarkAction.remove,
  ];
}

String bookmarkActionLabel(FluxerLocalizations l10n, BookmarkAction action) =>
    switch (action) {
      BookmarkAction.jump => l10n.channelDetailsJumpToMessage,
      BookmarkAction.copy => l10n.bookmarksCopyText,
      BookmarkAction.label => l10n.bookmarksEditLabel,
      BookmarkAction.report => l10n.chatMessageReport,
      BookmarkAction.remove => l10n.savedMessagesRemoveTooltip,
    };

PhosphorIconData bookmarkActionIcon(BookmarkAction action) => switch (action) {
  BookmarkAction.jump => PhosphorIconsFill.chatText,
  BookmarkAction.copy => PhosphorIconsFill.copy,
  BookmarkAction.label => PhosphorIconsFill.tag,
  BookmarkAction.report => PhosphorIconsFill.flag,
  BookmarkAction.remove => PhosphorIconsFill.trash,
};

String _bookmarkMessagePath(BookmarkItem item) {
  final String? guildId = item.source.guildId;
  return guildId == null || guildId.isEmpty
      ? RoutePaths.dmChannelMessage(
          item.source.channelId,
          item.source.messageId,
        )
      : RoutePaths.guildChannelMessage(
          guildId,
          item.source.channelId,
          item.source.messageId,
        );
}

void jumpToBookmark(ProviderContainer container, BookmarkItem item) {
  navigateToContentViaContainer(container, _bookmarkMessagePath(item));
}

void _showChangeError(ProviderContainer container, FluxerLocalizations l10n) {
  container
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: l10n.bookmarksCouldNotChange,
          variant: FluxerToastVariant.danger,
        ),
      );
}

Future<void> removeBookmarkItem(
  ProviderContainer container,
  FluxerLocalizations l10n,
  BookmarkItem item,
) async {
  try {
    await container.read(bookmarkItemsProvider.notifier).remove(item);
  } on Object {
    _showChangeError(container, l10n);
  }
}

Future<void> renameBookmarkItem(
  ProviderContainer container,
  FluxerLocalizations l10n,
  BookmarkItem item,
  String name,
) async {
  if ((item.name ?? '') == name.trim()) {
    return;
  }
  try {
    await container.read(bookmarkItemsProvider.notifier).rename(item, name);
  } on Object {
    _showChangeError(container, l10n);
  }
}

Future<void> copyBookmarkText(BuildContext context, BookmarkItem item) async {
  final String text = item.message?.content ?? '';
  if (text.isEmpty) {
    return;
  }
  await copyToClipboard(context: context, value: text);
}

Future<void> reportBookmark(BuildContext context, BookmarkItem item) async {
  final Message? message = bookmarkSnapshotMessage(item);
  if (message == null) {
    return;
  }
  await openReportFlow(
    context,
    iarContext: IarMessageContext(
      message: message,
      guildId: item.source.guildId,
      savedItemId: item.id,
    ),
  );
}
