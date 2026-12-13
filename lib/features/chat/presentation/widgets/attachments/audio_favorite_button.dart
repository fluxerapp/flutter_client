import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_media_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/save_message_media_favorite.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class AttachmentAudioFavoriteButton extends ConsumerWidget {
  const AttachmentAudioFavoriteButton({
    required this.attachment,
    required this.actionScope,
    super.key,
  });

  static const double _kGap = 4;

  final Attachment attachment;
  final MessageMediaActionScope? actionScope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MessageMediaActionScope? scope = actionScope;
    if (scope == null || !ref.watch(favoritesEnabledProvider)) {
      return const SizedBox.shrink();
    }
    return SavedMediaFavoriteToolbarButton(
      message: scope.message,
      target: MessageMediaFavoriteTarget.forAttachment(
        attachment,
        message: scope.message,
      ),
      forMediaViewerToolbar: false,
      builder:
          (
            BuildContext context, {
            required IconData icon,
            required String tooltip,
            required bool favorited,
            required VoidCallback onPressed,
          }) => Padding(
            padding: const EdgeInsetsDirectional.only(end: _kGap),
            child: Tooltip(
              message: tooltip,
              excludeFromSemantics: true,
              child: Semantics(
                toggled: favorited,
                child: FluxerButton.circle(
                  onPressed: onPressed,
                  variant: FluxerButtonVariant.ghost,
                  size: FluxerButtonSize.compact,
                  icon: icon,
                  semanticLabel: tooltip,
                ),
              ),
            ),
          ),
    );
  }
}
