import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelDetailsEmptyState extends StatelessWidget {
  const ChannelDetailsEmptyState({
    required this.icon,
    required this.title,
    required this.body,
    this.liveTitle = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool liveTitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.layout.s6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(icon, size: 42, color: context.colors.textTertiary),
            const SizedBox(height: 12),
            Semantics(
              header: true,
              liveRegion: liveTitle,
              child: Text(
                title,
                style: context.textStyles.channelName,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 6),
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

class ChannelDetailsErrorState extends StatelessWidget {
  const ChannelDetailsErrorState({
    required this.title,
    required this.onRetry,
    this.body,
    this.retryLabel,
    super.key,
  });

  final String title;
  final VoidCallback onRetry;
  final String? body;
  final String? retryLabel;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.layout.s6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              PhosphorIconsBold.warning,
              size: 42,
              color: context.colors.statusDanger,
            ),
            const SizedBox(height: 12),
            Semantics(
              header: true,
              child: Text(
                title,
                style: context.textStyles.channelName,
                textAlign: TextAlign.center,
              ),
            ),
            if (body case final String text) ...[
              const SizedBox(height: 6),
              Semantics(
                liveRegion: true,
                child: Text(
                  text,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            const SizedBox(height: 12),
            FluxerButton.secondary(
              label:
                  retryLabel ??
                  FluxerLocalizations.of(context).channelDetailsRetry,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
