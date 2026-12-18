import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/fluxer_animated_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/thumb_hash_placeholder.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_segmented_tabs.dart';
import 'package:fluxer_app/features/chat/utils/media/media_proxy_url.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class FluxerGifTileMedia extends ConsumerWidget {
  static const Duration _kFadeInDuration = Duration(milliseconds: 100);

  const FluxerGifTileMedia({
    required this.proxySrc,
    this.sourceUrl = '',
    this.placeholder,
    this.hovered = false,
    this.focused = false,
    this.inViewport = true,
    this.fit = BoxFit.cover,
    this.onForbidden,
    super.key,
  });

  final String proxySrc;
  final String sourceUrl;
  final String? placeholder;
  final bool hovered;
  final bool focused;
  final bool inViewport;
  final BoxFit fit;
  final VoidCallback? onForbidden;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool animatePicker = ref.watch(
      interfaceExtrasPreferencesProvider.select(
        (InterfaceExtrasState state) =>
            state[InterfaceExtraFlag.animateGifPicker],
      ),
    );
    final Widget fallback = _GifTilePlaceholder(thumbHash: placeholder);
    final String base = proxySrc.isNotEmpty ? proxySrc : sourceUrl;
    if (base.isEmpty) {
      return fallback;
    }
    final bool shouldAnimate = animatePicker || hovered || focused;
    return FluxerAnimatedImage(
      animatedUrl: buildMediaProxyUrl(base, format: 'webp', animated: true),
      staticUrl: animatePicker
          ? null
          : buildMediaProxyUrl(base, format: 'webp', animated: false),
      playing: inViewport && shouldAnimate,
      fit: fit,
      placeholder: fallback,
      fadeInDuration: _kFadeInDuration,
      onForbidden: onForbidden,
    );
  }
}

class _GifTilePlaceholder extends StatelessWidget {
  const _GifTilePlaceholder({required this.thumbHash});

  final String? thumbHash;

  @override
  Widget build(BuildContext context) {
    final Widget surface = ColoredBox(
      color: usesDesktopPointerUi(context)
          ? context.colors.backgroundTertiary
          : expressionTabsTrackColor(context),
      child: const SizedBox.expand(),
    );
    if (thumbHash == null || thumbHash!.isEmpty) {
      return surface;
    }
    return MediaThumbHashPlaceholder(thumbHash: thumbHash, fallback: surface);
  }
}
