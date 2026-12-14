import 'package:fluxer_app/features/settings/domain/premium_perk.dart';
import 'package:fluxer_app/features/settings/domain/premium_perk_row.dart';
import 'package:fluxer_app/features/settings/domain/premium_tier_limits.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/constants.dart';

VideoQualityCaps premiumVideoCaps(
  PremiumTierLimits limits, {
  required bool premium,
}) {
  final bool full = premium
      ? limits.premiumHas(LimitKeys.featureHigherVideoQuality)
      : limits.freeHas(LimitKeys.featureHigherVideoQuality);
  return full ? VideoQualityCaps.full : VideoQualityCaps.base;
}

List<PremiumPerkRow> premiumPerkRows({
  required FluxerLocalizations l10n,
  required PremiumTierLimits limits,
  required bool ios,
  required bool favoritesEnabled,
  required bool uniqueUsernames,
  required bool selfHosted,
}) {
  final String locale = l10n.localeName;
  String number(int value) => formatPremiumCount(value, locale);
  String video(VideoQualityCaps caps) => l10n.premiumPageVideoQualityValue(
    formatPremiumVideoResolution(caps.screenShareMaxHeight),
    number(caps.screenShareMaxFrameRate),
  );
  final VideoQualityCaps freeVideo = premiumVideoCaps(limits, premium: false);
  final VideoQualityCaps premiumVideo = premiumVideoCaps(limits, premium: true);

  PremiumPerkRow? numeric(
    PremiumPerk perk,
    IconData icon,
    String label,
    String key,
    String Function(int value) format,
  ) {
    final String free = format(limits.free(key));
    final String premium = format(limits.premium(key));
    if (free == premium) {
      return null;
    }
    return PremiumPerkRow(
      perk: perk,
      icon: icon,
      label: label,
      free: free,
      premium: premium,
    );
  }

  PremiumPerkRow? compared(
    PremiumPerk perk,
    IconData icon,
    String label,
    String free,
    String premium,
  ) {
    if (free == premium) {
      return null;
    }
    return PremiumPerkRow(
      perk: perk,
      icon: icon,
      label: label,
      free: free,
      premium: premium,
    );
  }

  PremiumPerkRow? feature(
    PremiumPerk perk,
    IconData icon,
    String label, [
    String? key,
  ]) {
    if (key != null && (limits.freeHas(key) || !limits.premiumHas(key))) {
      return null;
    }
    return PremiumPerkRow(perk: perk, icon: icon, label: label);
  }

  return [
    ?numeric(
      PremiumPerk.uploadSize,
      PhosphorIconsFill.paperclip,
      l10n.storePlutoniumCompareUpload,
      LimitKeys.maxAttachmentFileSize,
      formatPremiumFileSize,
    ),
    ?numeric(
      PremiumPerk.messageLength,
      PhosphorIconsFill.chatCenteredText,
      l10n.storePlutoniumCompareCharacters,
      LimitKeys.maxMessageLength,
      number,
    ),
    ?numeric(
      PremiumPerk.communities,
      PhosphorIconsFill.usersThree,
      l10n.storePlutoniumCompareCommunities,
      LimitKeys.maxGuilds,
      number,
    ),
    if (!favoritesEnabled) ...[
      ?numeric(
        PremiumPerk.bookmarks,
        PhosphorIconsFill.bookmarkSimple,
        l10n.storePlutoniumCompareBookmarks,
        LimitKeys.maxBookmarks,
        number,
      ),
      ?numeric(
        PremiumPerk.savedMedia,
        PhosphorIconsFill.images,
        l10n.storePlutoniumCompareSavedMedia,
        LimitKeys.maxFavoriteMemes,
        number,
      ),
    ],
    if (!ios)
      ?numeric(
        PremiumPerk.videoBackgrounds,
        PhosphorIconsFill.image,
        l10n.storePlutoniumCompareBackgrounds,
        LimitKeys.maxCustomBackgrounds,
        number,
      ),
    ?compared(
      PremiumPerk.screenShare,
      PhosphorIconsFill.monitor,
      l10n.premiumPagePerkScreenShare,
      video(freeVideo),
      video(premiumVideo),
    ),
    ?compared(
      PremiumPerk.camera,
      PhosphorIconsFill.videoCamera,
      l10n.premiumPagePerkCamera,
      formatPremiumVideoResolution(freeVideo.cameraMaxHeight),
      formatPremiumVideoResolution(premiumVideo.cameraMaxHeight),
    ),
    ?feature(
      PremiumPerk.globalExpressions,
      PhosphorIconsFill.globe,
      l10n.storePlutoniumCompareCustomEmoji,
      LimitKeys.featureGlobalExpressions,
    ),
    ?feature(
      PremiumPerk.animatedProfile,
      PhosphorIconsFill.gif,
      l10n.storePlutoniumCompareAvatar,
      LimitKeys.featureAnimatedAvatar,
    ),
    ?feature(
      PremiumPerk.perCommunityProfiles,
      PhosphorIconsFill.userCircle,
      l10n.storePlutoniumCompareProfile,
      LimitKeys.featurePerGuildProfiles,
    ),
    if (!uniqueUsernames)
      ?feature(
        PremiumPerk.customTag,
        PhosphorIconsBold.hash,
        l10n.premiumPagePerkCustomTag,
        LimitKeys.featureCustomDiscriminator,
      ),
    ?feature(
      PremiumPerk.profileBadge,
      selfHosted ? PhosphorIconsFill.crown : PhosphorIconsBold.atom,
      l10n.storePlutoniumCompareBadge,
    ),
    ?feature(
      PremiumPerk.entranceSound,
      PhosphorIconsFill.speakerHigh,
      l10n.premiumPagePerkEntranceSound,
      LimitKeys.featureVoiceEntranceSounds,
    ),
  ];
}
