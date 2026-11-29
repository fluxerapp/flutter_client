import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/voice/voice_stream_preview_image.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const double _kAspectRatio = 16 / 9;

class VoiceStreamPreviewTile extends StatelessWidget {
  const VoiceStreamPreviewTile({
    required this.previewUrl,
    required this.isWatching,
    required this.onWatch,
    this.height,
    this.borderRadius,
    super.key,
  });

  final String? previewUrl;
  final bool isWatching;
  final Future<void> Function()? onWatch;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? url = previewUrl;
    final Widget fallback = Center(
      child: Padding(
        padding: EdgeInsets.all(context.layout.s3),
        child: Text(
          l10n.userProfileVoiceNoPreview,
          textAlign: TextAlign.center,
          style: context.textStyles.bodySmall.copyWith(
            fontSize: 12.8,
            color: colors.textPrimaryMuted,
          ),
        ),
      ),
    );
    final String label = isWatching
        ? l10n.userProfileVoiceWatching
        : l10n.voiceWatchStream;
    final bool alwaysShowLabel = !usesDesktopPointerUi(context);
    final Future<void> Function()? watch = isWatching ? null : onWatch;
    final Widget tile = FluxerTappable(
      onTap: watch == null ? null : () => unawaited(watch()),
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
    );
    final double? fixedHeight = height;
    return ClipRRect(
      borderRadius: borderRadius ?? context.layout.radiusSm,
      child: fixedHeight == null
          ? AspectRatio(aspectRatio: _kAspectRatio, child: tile)
          : SizedBox(height: fixedHeight, child: tile),
    );
  }
}
