import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/utils/attachments/download_service.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/pick.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/source_access_provider.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_dart/export.dart' as sdk;

class FavoriteItemActions {
  const FavoriteItemActions({
    required this.onRename,
    required this.onEditTags,
    this.onSend,
  });

  final VoidCallback? onSend;
  final VoidCallback onRename;
  final VoidCallback onEditTags;
}

Future<void> showFavoriteItemMenu(
  BuildContext context,
  WidgetRef ref,
  FavoriteItem item, {
  required FavoriteItemActions actions,
  Offset? position,
  Rect? anchorRect,
  FluxerDesktopPlacement placement = FluxerDesktopPlacement.belowStart,
}) => FluxerActionMenu.showReactive(
  context,
  position: position ?? anchorRect?.bottomLeft ?? Offset.zero,
  anchorRect: anchorRect,
  placement: placement,
  sheetTitle: item.name,
  builder: (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) =>
      _menuItems(
        context,
        menuRef,
        menuRef.watch(
              favoriteItemsProvider.select(
                (FavoritesCollection collection) => collection.get(item.id),
              ),
            ) ??
            item,
        actions: actions,
        close: close,
      ),
);

List<Widget> _menuItems(
  BuildContext hostContext,
  WidgetRef ref,
  FavoriteItem item, {
  required FavoriteItemActions actions,
  required VoidCallback close,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(hostContext);
  final FavoritesCopiesState copies = ref.watch(favoritesCopiesProvider);
  void Function() run(void Function() action) => () {
    close();
    action();
  };
  final VoidCallback? onSend = actions.onSend;
  final ({String channelId, String messageId})? origin = item.sourceMessageLink;
  final bool canJump =
      origin != null &&
      ref.watch(favoriteSourceOpenableProvider(origin.channelId));
  final bool hasLocal = copies.canUseFolders && copies.hasLocalCopy(item.id);
  final List<Widget> primary = <Widget>[
    if (onSend != null && !item.isUnavailable)
      FluxerMenuItem(
        label: l10n.favoriteItemsSend,
        icon: PhosphorIconsFill.paperPlaneRight,
        onPressed: run(onSend),
      ),
    FluxerMenuItem(
      label: l10n.favoriteItemsRename,
      icon: PhosphorIconsFill.pencilSimple,
      onPressed: run(actions.onRename),
    ),
    FluxerMenuItem(
      label: l10n.favoriteItemsEditTags,
      icon: PhosphorIconsFill.tag,
      onPressed: run(actions.onEditTags),
    ),
  ];
  final List<Widget> secondary = <Widget>[
    if (!item.isUnavailable)
      FluxerMenuItem(
        label: l10n.favoriteItemsCopyLink,
        icon: PhosphorIconsBold.link,
        onPressed: run(
          () => unawaited(
            copyToClipboard(
              context: hostContext,
              value: favoriteItemLink(item),
            ),
          ),
        ),
      ),
    if (canJump)
      FluxerMenuItem(
        label: l10n.favoriteItemsJumpToMessage,
        icon: PhosphorIconsFill.chatText,
        onPressed: run(
          () => unawaited(
            openFavoriteSourceMessage(
              ProviderScope.containerOf(hostContext, listen: false),
              item,
            ),
          ),
        ),
      ),
    if (hasLocal)
      FluxerMenuItem(
        label: l10n.favoriteItemsShowInFolder,
        icon: PhosphorIconsFill.folderOpen,
        onPressed: run(
          () => unawaited(
            ref.read(favoritesCopiesProvider.notifier).reveal(item.id),
          ),
        ),
      )
    else if (item.kind != sdk.FavoriteKind.link && !item.isUnavailable)
      FluxerMenuItem(
        label: l10n.favoriteItemsDownload,
        icon: PhosphorIconsBold.downloadSimple,
        onPressed: run(
          () => unawaited(_download(hostContext, ref, item, l10n)),
        ),
      ),
    if (copies.canRestore(item))
      FluxerMenuItem(
        label: l10n.favoriteItemsRestore,
        icon: PhosphorIconsBold.arrowCounterClockwise,
        onPressed: run(
          () => unawaited(
            ref.read(favoritesCopiesProvider.notifier).restore(l10n, item),
          ),
        ),
      )
    else if (copies.canUploadAgain(item))
      FluxerMenuItem(
        label: l10n.favoriteItemsUploadAgain,
        icon: PhosphorIconsBold.uploadSimple,
        onPressed: run(() => unawaited(pickFavoriteRestore(hostContext, item))),
      ),
  ];
  final List<Widget> danger = <Widget>[
    FluxerMenuItem(
      label: l10n.favoriteItemsRemoveFromFavorites,
      icon: PhosphorIconsFill.trash,
      isDanger: true,
      onPressed: run(
        () => unawaited(
          ref.read(favoriteItemsProvider.notifier).unfavorite(l10n, item),
        ),
      ),
    ),
  ];
  return fluxerMenuGroups(<List<Widget>>[primary, secondary, danger]);
}

Future<void> _download(
  BuildContext context,
  WidgetRef ref,
  FavoriteItem item,
  FluxerLocalizations l10n,
) async {
  if (!context.mounted) {
    return;
  }
  try {
    if (item.kind == sdk.FavoriteKind.audio) {
      await downloadChatAttachmentFile(
        context: context,
        url: item.url,
        filename: item.filename.isEmpty ? item.name : item.filename,
      );
      return;
    }
    await downloadChatAttachmentMedia(
      context: context,
      ref: ref,
      url: item.url,
      filename: item.filename.isEmpty ? item.name : item.filename,
    );
  } on Object {
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.favoriteItemsDownloadFailed,
            variant: FluxerToastVariant.danger,
          ),
        );
  }
}
