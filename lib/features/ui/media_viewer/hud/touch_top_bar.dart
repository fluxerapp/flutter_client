import 'package:fluxer_app/features/ui/media_viewer/hud/control_button.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MediaViewerTouchTopBar extends StatelessWidget {
  const MediaViewerTouchTopBar({
    required this.onClose,
    this.trailing = const <Widget>[],
    this.onOptions,
    super.key,
  });

  final VoidCallback onClose;
  final List<Widget> trailing;
  final VoidCallback? onOptions;

  static const double _kSpacing = 12;
  static const double _kCloseIconSize = 22;
  static const double _kMoreIconSize = 26;

  static Widget item(Widget child) => Padding(
    padding: const EdgeInsetsDirectional.only(start: _kSpacing),
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoidCallback? onOptions = this.onOptions;
    return SizedBox(
      height: MediaViewerControlButton.kSize,
      child: Row(
        children: <Widget>[
          MediaViewerControlButton(
            icon: PhosphorIconsBold.x,
            tooltip: l10n.mediaViewerClose,
            iconSize: _kCloseIconSize,
            onPressed: onClose,
            tooltipPosition: FluxerTooltipPosition.below,
            surface: true,
          ),
          const Spacer(),
          ...trailing,
          if (onOptions != null)
            item(
              MediaViewerControlButton(
                icon: PhosphorIconsBold.dotsThree,
                tooltip: l10n.mediaViewerOptions,
                iconSize: _kMoreIconSize,
                onPressed: onOptions,
                tooltipPosition: FluxerTooltipPosition.below,
                surface: true,
              ),
            ),
        ],
      ),
    );
  }
}
