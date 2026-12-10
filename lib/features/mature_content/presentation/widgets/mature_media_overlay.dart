import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/media_thumb_hash_placeholder.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_double_tap_exemption.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_media_reveal_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class MatureMediaOverlay extends ConsumerWidget {
  const MatureMediaOverlay({
    required this.child,
    required this.channelId,
    required this.isMatureMedia,
    required this.mediaUrl,
    this.isVisual = true,
    this.isTile = false,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.placeholderSize,
    this.placeholderPadding = EdgeInsets.zero,
    this.thumbHash,
    super.key,
  });

  static const Size _kDefaultPlaceholderSize = Size(200, 120);
  static const double _kBlurSigma = 40;
  static const double _kTileBlurSigma = 12;

  final Widget child;
  final String? channelId;
  final bool isMatureMedia;
  final String mediaUrl;
  final bool isVisual;
  final bool isTile;
  final BorderRadius borderRadius;
  final Size? placeholderSize;
  final EdgeInsets placeholderPadding;
  final String? thumbHash;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? channelId = this.channelId;
    if (channelId == null || (!isMatureMedia && !isVisual)) {
      return child;
    }
    final MatureMediaPolicy? policy = watchMatureMediaPolicy(
      ref,
      channelId: channelId,
      isMatureMedia: isMatureMedia,
    );
    if (policy == null || policy.shouldBlock) {
      return _buildFrame(
        ColoredBox(
          color: context.colors.spoilerBackground,
          child: const SizedBox.expand(),
        ),
      );
    }
    if (!policy.shouldBlur) {
      return child;
    }
    if (policy.canReveal && watchMatureMediaRevealed(ref, mediaUrl)) {
      return child;
    }
    final String? thumbHash = policy.canReveal ? this.thumbHash : null;
    return _buildFrame(
      ColoredBox(
        color: thumbHash == null
            ? context.colors.backgroundTertiary
            : isTile
            ? context.colors.backgroundSecondary
            : Colors.transparent,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (thumbHash != null) _buildBlurredThumbHash(context, thumbHash),
            if (policy.canReveal)
              _RevealTarget(
                borderRadius: borderRadius,
                onReveal: () => ref
                    .read(revealedMatureMediaProvider.notifier)
                    .reveal(mediaUrl),
              )
            else if (policy.appLocked)
              const _LockedLabel(),
          ],
        ),
      ),
    );
  }

  Widget _buildBlurredThumbHash(BuildContext context, String thumbHash) {
    final double sigma = isTile ? _kTileBlurSigma : _kBlurSigma;
    return RepaintBoundary(
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          color: isTile ? context.colors.spoilerBackground : null,
        ),
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: sigma,
            sigmaY: sigma,
            tileMode: isTile ? TileMode.mirror : TileMode.decal,
          ),
          child: MediaThumbHashPlaceholder(thumbHash: thumbHash),
        ),
      ),
    );
  }

  Widget _buildFrame(Widget content) {
    final Size size = placeholderSize ?? _kDefaultPlaceholderSize;
    return Padding(
      padding: placeholderPadding,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: size.width),
        child: AspectRatio(
          aspectRatio: size.aspectRatio,
          child: ClipRRect(borderRadius: borderRadius, child: content),
        ),
      ),
    );
  }
}

class _RevealTarget extends StatelessWidget {
  const _RevealTarget({required this.borderRadius, required this.onReveal});

  static const double _kEdgeInset = 4;

  final BorderRadius borderRadius;
  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return MessageDoubleTapExempt(
      child: FluxerTappable(
        container: true,
        button: true,
        semanticLabel: l10n.matureMediaRevealLabel,
        excludeChildSemantics: true,
        focusRingRadius: borderRadius,
        onTap: onReveal,
        builder: (BuildContext context, _) => Padding(
          padding: const EdgeInsets.all(_kEdgeInset),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.backgroundModifierAccent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Text(
                    l10n.matureMediaRevealButton,
                    style: context.textStyles.smallText.copyWith(
                      color: context.colors.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LockedLabel extends ConsumerWidget {
  const _LockedLabel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MatureAccess access = ref.watch(
      sensitiveContentProvider.select((SensitiveContentState s) => s.access),
    );
    final String label = access == MatureAccess.minor
        ? l10n.matureMediaMinorLockedLabel
        : l10n.matureMediaAppLockedLabel;
    return Center(
      child: Semantics(
        label: label,
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
