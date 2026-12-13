import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/utils/item_actions.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showBookmarkMenu(
  BuildContext context, {
  required BookmarkItem item,
  required ValueChanged<BookmarkAction> onAction,
  Offset position = Offset.zero,
  Rect? anchorRect,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final List<BookmarkAction> actions = bookmarkActions(item);
  List<Widget> entries(Iterable<BookmarkAction> group, VoidCallback close) =>
      <Widget>[
        for (final BookmarkAction action in group)
          FluxerMenuItem(
            label: bookmarkActionLabel(l10n, action),
            icon: bookmarkActionIcon(action),
            isDanger: action == BookmarkAction.report,
            onPressed: () {
              close();
              onAction(action);
            },
          ),
      ];
  return FluxerActionMenu.show(
    context,
    position: position,
    anchorRect: anchorRect,
    placement: anchorRect == null
        ? FluxerDesktopPlacement.belowStart
        : FluxerDesktopPlacement.belowEnd,
    builder: (BuildContext menuContext, VoidCallback close) =>
        fluxerMenuGroups(<List<Widget>>[
          entries(
            actions.where((BookmarkAction a) => a != BookmarkAction.report),
            close,
          ),
          entries(
            actions.where((BookmarkAction a) => a == BookmarkAction.report),
            close,
          ),
        ]),
  );
}
