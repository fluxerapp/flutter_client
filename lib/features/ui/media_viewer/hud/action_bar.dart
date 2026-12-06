import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_media_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/save_message_media_favorite.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/control_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MediaViewerActionBar extends StatelessWidget {
  const MediaViewerActionBar({
    required this.onClose,
    required this.onRotateCounterclockwise,
    required this.onRotateClockwise,
    this.onReset,
    this.onZoomIn,
    this.onZoomOut,
    this.onOpenInBrowser,
    this.onCopyLink,
    this.favoriteMessage,
    this.favoriteTarget,
    this.onDownload,
    this.onDeleteAttachment,
    this.onViewPost,
    this.onForward,
    super.key,
  });

  final VoidCallback onClose;
  final VoidCallback onRotateCounterclockwise;
  final VoidCallback onRotateClockwise;
  final VoidCallback? onReset;
  final VoidCallback? onZoomIn;
  final VoidCallback? onZoomOut;
  final VoidCallback? onOpenInBrowser;
  final VoidCallback? onCopyLink;
  final Message? favoriteMessage;
  final MessageMediaFavoriteTarget? favoriteTarget;
  final VoidCallback? onDownload;
  final VoidCallback? onDeleteAttachment;
  final VoidCallback? onViewPost;
  final VoidCallback? onForward;

  static const double _kGap = 6;
  static const double _kLargeGap = 16;
  static const EdgeInsetsDirectional _kItemSpacing = EdgeInsetsDirectional.only(
    end: 2,
  );

  Widget _item(Widget child) => Padding(padding: _kItemSpacing, child: child);

  Widget _button({
    required IconData icon,
    required String tooltip,
    required VoidCallback? onPressed,
  }) {
    return _item(
      MediaViewerControlButton(
        icon: icon,
        tooltip: tooltip,
        onPressed: onPressed,
      ),
    );
  }

  Widget _gap(double width) => _item(SizedBox(width: width));

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Message? favoriteMessage = this.favoriteMessage;
    final MessageMediaFavoriteTarget? favoriteTarget = this.favoriteTarget;
    final VoidCallback? onOpenInBrowser = this.onOpenInBrowser;
    final VoidCallback? onCopyLink = this.onCopyLink;
    final VoidCallback? onDownload = this.onDownload;
    final VoidCallback? onDeleteAttachment = this.onDeleteAttachment;
    final VoidCallback? onViewPost = this.onViewPost;
    final VoidCallback? onForward = this.onForward;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _button(
          icon: PhosphorIconsBold.x,
          tooltip: l10n.mediaViewerClose,
          onPressed: onClose,
        ),
        _gap(_kGap),
        if (onOpenInBrowser != null)
          _button(
            icon: PhosphorIconsBold.arrowSquareOut,
            tooltip: l10n.mediaViewerOpenInBrowser,
            onPressed: onOpenInBrowser,
          ),
        if (onCopyLink != null)
          _button(
            icon: PhosphorIconsBold.link,
            tooltip: l10n.mediaViewerCopyLink,
            onPressed: onCopyLink,
          ),
        if (favoriteMessage != null && favoriteTarget != null)
          SavedMediaFavoriteToolbarButton(
            message: favoriteMessage,
            target: favoriteTarget,
            builder:
                (
                  BuildContext context, {
                  required IconData icon,
                  required String tooltip,
                  required bool favorited,
                  required VoidCallback onPressed,
                }) => _item(
                  MediaViewerControlButton(
                    icon: icon,
                    tooltip: tooltip,
                    active: favorited,
                    onPressed: onPressed,
                  ),
                ),
          ),
        if (onDownload != null)
          _button(
            icon: PhosphorIconsBold.downloadSimple,
            tooltip: l10n.mediaViewerDownload,
            onPressed: onDownload,
          ),
        if (onDeleteAttachment != null)
          _button(
            icon: PhosphorIconsBold.trash,
            tooltip: l10n.chatMessageDeleteAttachment,
            onPressed: onDeleteAttachment,
          ),
        _gap(_kGap),
        _button(
          icon: PhosphorIconsBold.arrowCounterClockwise,
          tooltip: l10n.mediaViewerRotateCounterclockwise,
          onPressed: onRotateCounterclockwise,
        ),
        _button(
          icon: PhosphorIconsBold.arrowClockwise,
          tooltip: l10n.mediaViewerRotateClockwise,
          onPressed: onRotateClockwise,
        ),
        _button(
          icon: PhosphorIconsBold.arrowsInSimple,
          tooltip: l10n.mediaViewerResetPosition,
          onPressed: onReset,
        ),
        _button(
          icon: PhosphorIconsBold.magnifyingGlassPlus,
          tooltip: l10n.mediaViewerZoomIn,
          onPressed: onZoomIn,
        ),
        _button(
          icon: PhosphorIconsBold.magnifyingGlassMinus,
          tooltip: l10n.mediaViewerZoomOut,
          onPressed: onZoomOut,
        ),
        if (onViewPost != null || onForward != null) _gap(_kLargeGap),
        if (onViewPost != null)
          _button(
            icon: PhosphorIconsBold.chatCircle,
            tooltip: l10n.forumOpenPost,
            onPressed: onViewPost,
          ),
        if (onForward != null)
          _button(
            icon: PhosphorIconsBold.arrowBendUpRight,
            tooltip: l10n.mediaViewerForward,
            onPressed: onForward,
          ),
      ],
    );
  }
}
