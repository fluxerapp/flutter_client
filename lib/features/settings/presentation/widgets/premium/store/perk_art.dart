import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_art.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_slot.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/profile_overlay.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStorePerkArt extends ConsumerWidget {
  const PremiumStorePerkArt({
    required this.slot,
    required this.placeholderIcon,
    this.customUrl,
    this.badge,
    super.key,
  });

  static const double _kCustomRatio = 11 / 8;
  static const double _kRadius = 12;
  static const List<int> _kCustomSizes = [640, 1024, 1536];

  final PremiumShowcaseSlot slot;
  final String? customUrl;
  final IconData placeholderIcon;
  final String? badge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final PremiumShowcaseArt art = PremiumShowcaseArt.bySlot[slot]!;
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final Widget placeholder = DecoratedBox(
      decoration: BoxDecoration(
        color: PremiumStoreCard.surfaceColor(context),
        borderRadius: BorderRadius.circular(_kRadius),
      ),
      child: Center(
        child: Opacity(
          opacity: 0.7,
          child: PhosphorIcon(
            placeholderIcon,
            size: 40,
            color: PremiumStorePageScope.iconColorOf(context),
          ),
        ),
      ),
    );
    final String? customUrl = this.customUrl;
    if (customUrl != null) {
      return AspectRatio(
        aspectRatio: _kCustomRatio,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double pixels = constraints.maxWidth * dpr;
            final int size = _kCustomSizes.firstWhere(
              (int candidate) => pixels <= candidate,
              orElse: () => _kCustomSizes.last,
            );
            return ClipRRect(
              borderRadius: BorderRadius.circular(_kRadius),
              child: Image(
                image: CachedNetworkImageProvider('$customUrl?size=$size'),
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => placeholder,
                frameBuilder: (_, Widget image, int? frame, bool sync) =>
                    frame == null && !sync ? placeholder : image,
              ),
            );
          },
        ),
      );
    }
    if (info.webAppBaseUrl == null) {
      return AspectRatio(aspectRatio: art.ratio, child: placeholder);
    }
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AspectRatio(
        aspectRatio: art.ratio,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double width = constraints.maxWidth;
            final double pixels = width * dpr;
            final String shot = art.shotFor(pixels);
            return Image(
              image: CachedNetworkImageProvider(info.hostedImageUrl(shot)!),
              fit: BoxFit.fill,
              excludeFromSemantics: true,
              gaplessPlayback: true,
              errorBuilder: (_, _, _) => placeholder,
              frameBuilder:
                  (
                    BuildContext context,
                    Widget image,
                    int? frame,
                    bool synchronouslyLoaded,
                  ) {
                    if (frame == null && !synchronouslyLoaded) {
                      return placeholder;
                    }
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        if (slot == PremiumShowcaseSlot.profile)
                          Positioned(
                            left: width * 0.021,
                            top: width / art.ratio * 0.034,
                            width: width * 0.463,
                            height: width / art.ratio * 0.948,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: PremiumShowcaseArt.chatSurface,
                                borderRadius: BorderRadius.circular(
                                  width * 0.012,
                                ),
                              ),
                            ),
                          ),
                        image,
                        for (final PremiumShowcaseOverlay overlay
                            in art.overlays)
                          Positioned(
                            left: width * overlay.left / 100,
                            top: width / art.ratio * overlay.top / 100,
                            width: width * overlay.width / 100,
                            height: width / art.ratio * overlay.height / 100,
                            child: ColoredBox(
                              color:
                                  overlay.backdrop ?? const Color(0x00000000),
                              child: Image(
                                image: CachedNetworkImageProvider(
                                  info.hostedImageUrl(overlay.name)!,
                                ),
                                fit: BoxFit.contain,
                                excludeFromSemantics: true,
                                errorBuilder: (_, _, _) =>
                                    const SizedBox.shrink(),
                              ),
                            ),
                          ),
                        if (slot == PremiumShowcaseSlot.profile &&
                            !reduceMotion)
                          const PremiumStoreProfileOverlay(),
                        if (slot == PremiumShowcaseSlot.stream && badge != null)
                          Positioned(
                            top: width / art.ratio * 0.074,
                            right: width * 0.103,
                            height: width / art.ratio * 0.054,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(0, 0, 2, 1),
                                borderRadius: BorderRadius.circular(
                                  width * 0.012,
                                ),
                              ),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minWidth: width * 0.104,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.011,
                                  ),
                                  child: Center(
                                    widthFactor: 1,
                                    child: MediaQuery.withNoTextScaling(
                                      child: Text(
                                        badge!,
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontFamily: FluxerFonts.sans,
                                          fontSize: width * 0.0162,
                                          fontWeight: FontWeight.w700,
                                          height: 1,
                                          color: const Color(0xFFFFFFFF),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
            );
          },
        ),
      ),
    );
  }
}
