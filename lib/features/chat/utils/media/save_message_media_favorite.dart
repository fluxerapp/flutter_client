import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_media_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_state.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/toggle_provider.dart';
import 'package:fluxer_app/features/favorites/utils/message_targets.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

MediaFavoriteState watchMediaFavoriteState(
  WidgetRef ref, {
  required MessageMediaFavoriteTarget? target,
  required FluxerLocalizations l10n,
}) {
  final Message? message = target?.message;
  final FavoriteTarget? itemTarget = target == null || message == null
      ? null
      : messageMediaFavoriteItemTarget(
          l10n,
          message: message,
          attachment: target.attachment,
          embedIndex: target.attachment == null ? target.embedIndex : null,
        );
  return MediaFavoriteState(
    favoriteItemTarget: itemTarget,
    favoriteItem: watchFavoriteItem(ref, itemTarget),
  );
}

List<FluxerBottomSheetMenuItem> buildMediaFavoriteMenuItems({
  required FluxerLocalizations l10n,
  required MediaFavoriteState state,
  required VoidCallback onToggle,
  String? hint,
}) {
  if (!state.canFavorite) {
    return const <FluxerBottomSheetMenuItem>[];
  }
  return <FluxerBottomSheetMenuItem>[
    FluxerBottomSheetMenuItem(
      icon: PhosphorIconsFill.star,
      label: mediaFavoriteToggleLabel(l10n, state),
      hint: hint,
      onTap: onToggle,
    ),
  ];
}

typedef MediaFavoriteButtonBuilder =
    Widget Function(
      BuildContext context, {
      required IconData icon,
      required String tooltip,
      required bool favorited,
      required VoidCallback onPressed,
    });

class MediaFavoriteToolbarButton extends ConsumerWidget {
  const MediaFavoriteToolbarButton({
    required this.target,
    this.useHudStyle = false,
    this.builder,
    super.key,
  });

  final MessageMediaFavoriteTarget target;
  final bool useHudStyle;
  final MediaFavoriteButtonBuilder? builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MediaFavoriteState state = watchMediaFavoriteState(
      ref,
      target: target,
      l10n: l10n,
    );
    if (!state.canFavorite) {
      return const SizedBox.shrink();
    }

    final IconData icon = state.isFavorited
        ? PhosphorIconsFill.star
        : PhosphorIconsBold.star;
    final String tooltip = mediaFavoriteToggleLabel(l10n, state);
    void onPressed() => toggleMediaFavorite(ref, context, state);
    final MediaFavoriteButtonBuilder? builder = this.builder;
    if (builder != null) {
      return builder(
        context,
        icon: icon,
        tooltip: tooltip,
        favorited: state.isFavorited,
        onPressed: onPressed,
      );
    }

    return _FavoriteToolbarButton(
      icon: icon,
      tooltip: tooltip,
      useHudStyle: useHudStyle,
      onPressed: onPressed,
    );
  }
}

class _FavoriteToolbarButton extends StatelessWidget {
  const _FavoriteToolbarButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.useHudStyle,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool useHudStyle;

  @override
  Widget build(BuildContext context) {
    if (useHudStyle) {
      return IconButton(
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: Colors.black.withValues(alpha: 0.5),
          foregroundColor: Colors.white,
        ),
        tooltip: tooltip,
        icon: PhosphorIcon(icon, color: Colors.white, size: 20),
      );
    }

    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: FluxerButton.mediaOverlay(
        onPressed: onPressed,
        icon: icon,
        isSquare: true,
        semanticLabel: tooltip,
      ),
    );
  }
}

String mediaFavoriteToggleLabel(
  FluxerLocalizations l10n,
  MediaFavoriteState state,
) => state.isFavorited
    ? l10n.favoriteItemsRemoveFromFavorites
    : l10n.favoriteItemsAddToFavorites;

void toggleMediaFavorite(
  WidgetRef ref,
  BuildContext context,
  MediaFavoriteState state,
) {
  final FavoriteTarget? itemTarget = state.favoriteItemTarget;
  if (itemTarget == null || !context.mounted) {
    return;
  }
  toggleFavoriteTarget(ref, FluxerLocalizations.of(context), itemTarget);
}
