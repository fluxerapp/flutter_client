import 'dart:async';

import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/viewer.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_media_viewer.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritePreviewThumb extends StatelessWidget {
  const FavoritePreviewThumb({
    required this.item,
    required this.selecting,
    required this.borderRadius,
    required this.child,
    super.key,
  });

  final FavoriteItem item;
  final bool selecting;
  final BorderRadius borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final AttachmentMediaViewerItem? viewer = selecting
        ? null
        : favoriteViewerItem(item);
    if (viewer == null) {
      return child;
    }
    return FluxerTappable(
      onTap: () => unawaited(
        showAttachmentMediaViewer(
          context,
          items: <AttachmentMediaViewerItem>[viewer],
        ),
      ),
      button: true,
      semanticLabel: FluxerLocalizations.of(
        context,
      ).favoriteItemsOpenPreview(item.name),
      excludeChildSemantics: true,
      focusRingRadius: borderRadius,
      builder: (BuildContext _, Set<WidgetState> _) => child,
    );
  }
}
