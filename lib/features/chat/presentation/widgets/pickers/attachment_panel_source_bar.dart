import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AttachmentPanelSourceBar extends StatelessWidget {
  const AttachmentPanelSourceBar({
    required this.onPhotosPressed,
    required this.onFilesPressed,
    this.onPollPressed,
    super.key,
  });

  final VoidCallback onPhotosPressed;
  final VoidCallback onFilesPressed;
  final VoidCallback? onPollPressed;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundFloating,
        borderRadius: layout.radiusFull,
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.18),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(layout.s1),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            FluxerButton.ghost(
              icon: PhosphorIconsFill.image,
              label: l10n.chatAttachmentPanelPhotos,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: onPhotosPressed,
            ),
            FluxerButton.ghost(
              icon: PhosphorIconsBold.paperclip,
              label: l10n.chatAttachmentPanelFiles,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: onFilesPressed,
            ),
            if (onPollPressed != null)
              FluxerButton.ghost(
                icon: PhosphorIconsFill.chartBarHorizontal,
                label: l10n.composerPlusCreatePoll,
                size: FluxerButtonSize.small,
                fitContent: true,
                onPressed: onPollPressed,
              ),
          ],
        ),
      ),
    );
  }
}
