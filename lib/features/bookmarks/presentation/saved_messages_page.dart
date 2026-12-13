import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/message_list_page_shell.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/saved_messages_body.dart';
import 'package:fluxer_app/features/bookmarks/utils/item_actions.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SavedMessagesPage extends ConsumerWidget {
  const SavedMessagesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool bookmarks = ref.watch(favoritesEnabledProvider);
    return MessageListPageShell(
      icon: PhosphorIcon(
        PhosphorIconsFill.bookmarkSimple,
        size: 24,
        color: context.colors.textPrimaryMuted,
      ),
      title: l10n.quickSwitcherBookmarksLabel,
      body: bookmarks
          ? BookmarksList(
              mobile: false,
              page: true,
              onJump: (BookmarkItem item) =>
                  jumpToBookmark(ref.container, item),
            )
          : const SavedMessagesBody(),
    );
  }
}
