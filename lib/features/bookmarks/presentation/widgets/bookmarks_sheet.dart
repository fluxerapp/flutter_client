import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/saved_messages_body.dart';
import 'package:fluxer_app/features/bookmarks/utils/item_actions.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class BookmarksSheet {
  BookmarksSheet._();

  static const double _kMinChildSize = 0.5;

  static Future<void> show(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ProviderContainer container = ProviderScope.containerOf(
      context,
      listen: false,
    );
    final bool bookmarks = container.read(favoritesEnabledProvider);
    return FluxerBottomSheet.showScrollable<void>(
      context,
      title: l10n.quickSwitcherBookmarksLabel,
      useRootNavigator: true,
      minChildSize: _kMinChildSize,
      builder:
          (
            BuildContext _,
            ScrollController scrollController,
            VoidCallback close,
          ) {
            if (bookmarks) {
              return BookmarksList(
                mobile: true,
                scrollController: scrollController,
                onJump: (BookmarkItem item) {
                  close();
                  jumpToBookmark(container, item);
                },
              );
            }
            return SavedMessagesBody(
              scrollController: scrollController,
              padding: EdgeInsets.zero,
              onClose: close,
            );
          },
    );
  }
}
