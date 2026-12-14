import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchStatusView extends StatelessWidget {
  const ChannelSearchStatusView({
    required this.icon,
    required this.title,
    required this.body,
    this.iconSize = 40,
    this.liveTitle = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String body;
  final double iconSize;
  final bool liveTitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            PhosphorIcon(
              icon,
              size: iconSize,
              color: context.colors.textTertiary,
            ),
            const SizedBox(height: 12),
            Semantics(
              header: true,
              liveRegion: liveTitle,
              child: Text(
                title,
                style: context.textStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
