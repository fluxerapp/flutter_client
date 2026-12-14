import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_art.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreProfileOverlay extends ConsumerWidget {
  const PremiumStoreProfileOverlay({super.key});

  static const Offset _kAvatarCentre = Offset(398.333, 114.333);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    return IgnorePointer(
      child: FittedBox(
        fit: BoxFit.fill,
        child: SizedBox(
          width: 662,
          height: 407,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipPath(
                  clipper: const _BannerClipper(),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipPath(
                          clipper: const _BiteClipper(),
                          child: Stack(
                            children: [
                              Positioned(
                                left: 345.333,
                                top: 16.333,
                                width: 300.333,
                                height: 105.115,
                                child: Image(
                                  image: CachedNetworkImageProvider(
                                    info.hostedImageUrl(
                                      PremiumShowcaseArt.profileBanner,
                                    )!,
                                  ),
                                  fit: BoxFit.cover,
                                  excludeFromSemantics: true,
                                  errorBuilder: (_, _, _) =>
                                      const SizedBox.shrink(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: _kAvatarCentre.dx - 41.6 - 1.6,
                        top: _kAvatarCentre.dy - 41.6 - 1.6,
                        width: (41.6 + 1.6) * 2,
                        height: (41.6 + 1.6) * 2,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.fromBorderSide(
                              BorderSide(color: Color(0xFF0C0B0E), width: 3.2),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned.fill(
                child: ClipPath(
                  clipper: const _AvatarClipper(),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 358.333,
                        top: 74.333,
                        width: 80,
                        height: 80,
                        child: Image(
                          image: CachedNetworkImageProvider(
                            info.hostedImageUrl(
                              PremiumShowcaseArt.profileAvatar,
                            )!,
                          ),
                          fit: BoxFit.cover,
                          excludeFromSemantics: true,
                          errorBuilder: (_, _, _) => const SizedBox.shrink(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BannerClipper extends CustomClipper<Path> {
  const _BannerClipper();

  @override
  Path getClip(Size size) {
    return Path()..addRRect(
      RRect.fromLTRBAndCorners(
        345.333,
        16.333,
        345.333 + 300.333,
        121.448,
        topLeft: const Radius.circular(3.5),
        topRight: const Radius.circular(3.5),
      ),
    );
  }

  @override
  bool shouldReclip(_BannerClipper oldClipper) => false;
}

class _BiteClipper extends CustomClipper<Path> {
  const _BiteClipper();

  @override
  Path getClip(Size size) {
    return Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addOval(
        Rect.fromCircle(
          center: PremiumStoreProfileOverlay._kAvatarCentre,
          radius: 43.2,
        ),
      ),
    );
  }

  @override
  bool shouldReclip(_BiteClipper oldClipper) => false;
}

class _AvatarClipper extends CustomClipper<Path> {
  const _AvatarClipper();

  @override
  Path getClip(Size size) {
    return Path.combine(
      PathOperation.difference,
      Path()..addOval(
        Rect.fromCircle(
          center: PremiumStoreProfileOverlay._kAvatarCentre,
          radius: 40,
        ),
      ),
      Path()..addOval(
        Rect.fromCircle(center: const Offset(426.333, 142.333), radius: 11.2),
      ),
    );
  }

  @override
  bool shouldReclip(_AvatarClipper oldClipper) => false;
}
