import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_slot.dart';

@immutable
class PremiumShowcaseOverlay {
  const PremiumShowcaseOverlay(
    this.name,
    this.left,
    this.top,
    this.width,
    this.height, {
    this.backdrop,
  });

  final String name;
  final double left;
  final double top;
  final double width;
  final double height;
  final Color? backdrop;
}

@immutable
class PremiumShowcaseArt {
  const PremiumShowcaseArt({
    required this.shots,
    required this.width,
    required this.height,
    this.overlays = const [],
  });

  static const Color chatSurface = Color.fromRGBO(30, 29, 35, 1);
  static const String profileBanner = 'perks-banner-lsf.05f2565afc72a167.webp';
  static const String profileAvatar = 'perks-avatar-lsf.0800cc17b7d31b5e.webp';

  final List<String> shots;
  final double width;
  final double height;
  final List<PremiumShowcaseOverlay> overlays;

  static const Map<PremiumShowcaseSlot, PremiumShowcaseArt> bySlot = {
    PremiumShowcaseSlot.expressions: PremiumShowcaseArt(
      shots: [
        'screenshots-feature-perk-expressions-640w.74bde0805e3452eb.webp',
        'screenshots-feature-perk-expressions-1120w.f52ad1f714185faa.webp',
        'screenshots-feature-perk-expressions-1600w.192c0d18c4a3d705.webp',
      ],
      width: 549,
      height: 468,
      overlays: [
        PremiumShowcaseOverlay(
          'perks-emoji-catvibe.28e83552cc9a26c2.webp',
          65.22,
          11.241,
          4.372,
          5.128,
          backdrop: PremiumShowcaseArt.chatSurface,
        ),
        PremiumShowcaseOverlay(
          'perks-emoji-catwave.663abebab1c327fb.webp',
          14.936,
          31.197,
          8.743,
          10.256,
          backdrop: PremiumShowcaseArt.chatSurface,
        ),
        PremiumShowcaseOverlay(
          'perks-sticker-feel-that.3eae385d2d9cc99a.webp',
          14.936,
          52.35,
          29.144,
          34.188,
        ),
      ],
    ),
    PremiumShowcaseSlot.profile: PremiumShowcaseArt(
      shots: [
        'screenshots-feature-perk-profile-640w.46700ee4bed25529.webp',
        'screenshots-feature-perk-profile-1120w.7b4b789270977507.webp',
        'screenshots-feature-perk-profile-1600w.7b2d691cea124f1b.webp',
      ],
      width: 662,
      height: 407,
    ),
    PremiumShowcaseSlot.stream: PremiumShowcaseArt(
      shots: [
        'screenshots-feature-perk-stream-640w.2848435d90d0afa5.webp',
        'screenshots-feature-perk-stream-1120w.a2076637a71b99bd.webp',
        'screenshots-feature-perk-stream-1600w.745d8f0f60d30672.webp',
      ],
      width: 588,
      height: 343,
    ),
    PremiumShowcaseSlot.upload: PremiumShowcaseArt(
      shots: [
        'screenshots-feature-perk-upload-640w.5b80c11e2a6dfe63.webp',
        'screenshots-feature-perk-upload-1120w.156d068948c832fb.webp',
        'screenshots-feature-perk-upload-1600w.bc3223b318081269.webp',
      ],
      width: 549,
      height: 362,
    ),
  };

  double get ratio => width / height;

  String shotFor(double pixels) {
    if (pixels <= 640) {
      return shots[0];
    }
    return pixels <= 1120 ? shots[1] : shots[2];
  }
}
