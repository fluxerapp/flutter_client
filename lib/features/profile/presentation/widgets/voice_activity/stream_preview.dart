import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/voice_stream_preview_image.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class UserProfileStreamPreview extends StatelessWidget {
  const UserProfileStreamPreview({
    required this.previewUrl,
    required this.isWatching,
    required this.onWatch,
    super.key,
  });

  final String? previewUrl;
  final bool isWatching;
  final Future<void> Function()? onWatch;

  static const double _kAspectRatio = 16 / 9;
  static const double _kFallbackFontSize = 12.8;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? url = previewUrl;
    final Widget fallback = Center(
      child: Text(
        l10n.userProfileVoiceNoPreview,
        style: context.textStyles.bodySmall.copyWith(
          fontSize: _kFallbackFontSize,
          color: colors.textPrimaryMuted,
        ),
      ),
    );
    final String label = isWatching
        ? l10n.userProfileVoiceWatching
        : l10n.voiceWatchStream;
    final bool alwaysShowLabel = !usesDesktopPointerUi(context);
    final Future<void> Function()? onWatch = isWatching ? null : this.onWatch;
    return ClipRRect(
      borderRadius: context.layout.radiusSm,
      child: AspectRatio(
        aspectRatio: _kAspectRatio,
        child: FluxerTappable(
          onTap: onWatch == null ? null : () => unawaited(onWatch()),
          semanticLabel: label,
          builder: (BuildContext context, Set<WidgetState> states) {
            final bool showLabel =
                alwaysShowLabel ||
                isWatching ||
                states.contains(WidgetState.hovered);
            return Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ColoredBox(
                  color: colors.backgroundTertiary,
                  child: url == null
                      ? fallback
                      : VoiceStreamPreviewImage(
                          previewUrl: url,
                          fallback: fallback,
                        ),
                ),
                AnimatedOpacity(
                  opacity: showLabel ? 1 : 0,
                  duration: context.motion.fast,
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: 0.55),
                    child: Center(
                      child: Text(
                        label,
                        style: context.textStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
