import 'package:flutter/foundation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_dart/export.dart';

const String kPremiumProductName = 'Plutonium';

bool giftClaimBlockedInApp(GiftCodeResponse gift) {
  return defaultTargetPlatform == TargetPlatform.iOS &&
      gift.durationQuantity == 0 &&
      !gift.redeemed;
}

String giftDurationLabel(
  FluxerLocalizations l10n,
  GiftCodeDurationTypeSchema type,
  int quantity,
) {
  if (quantity == 0) {
    return l10n.embedGiftVisionaryLifetime(kPremiumProductName);
  }
  return switch (type) {
    GiftCodeDurationTypeSchema.days => l10n.embedGiftDurationDays(
      quantity,
      kPremiumProductName,
    ),
    GiftCodeDurationTypeSchema.weeks => l10n.embedGiftDurationWeeks(
      quantity,
      kPremiumProductName,
    ),
    GiftCodeDurationTypeSchema.years => l10n.embedGiftDurationYears(
      quantity,
      kPremiumProductName,
    ),
    GiftCodeDurationTypeSchema.months || GiftCodeDurationTypeSchema.$unknown =>
      l10n.embedGiftDurationMonths(quantity, kPremiumProductName),
  };
}

String giftLengthLabel(
  FluxerLocalizations l10n,
  GiftCodeDurationTypeSchema type,
  int quantity,
) {
  if (quantity == 0) {
    return l10n.embedGiftVisionaryLifetime(kPremiumProductName);
  }
  return switch (type) {
    GiftCodeDurationTypeSchema.days => l10n.giftLengthDays(quantity),
    GiftCodeDurationTypeSchema.weeks => l10n.giftLengthWeeks(quantity),
    GiftCodeDurationTypeSchema.years => l10n.giftLengthYears(quantity),
    GiftCodeDurationTypeSchema.months ||
    GiftCodeDurationTypeSchema.$unknown => l10n.giftLengthMonths(quantity),
  };
}

String giftDurationText(FluxerLocalizations l10n, GiftCodeResponse gift) {
  return giftDurationLabel(l10n, gift.durationType, gift.durationQuantity);
}

String giftMetadataDurationText(
  FluxerLocalizations l10n,
  GiftCodeMetadataResponse gift,
) {
  return giftDurationLabel(l10n, gift.durationType, gift.durationQuantity);
}

String giftMetadataLengthText(
  FluxerLocalizations l10n,
  GiftCodeMetadataResponse gift,
) {
  return giftLengthLabel(l10n, gift.durationType, gift.durationQuantity);
}

String giftDurationKey(GiftCodeMetadataResponse gift) {
  return '${gift.durationType.json}:${gift.durationQuantity}';
}

String giftCreatorDisplayName(UserPartialResponse creator) {
  return resolveDisplayName(
    username: creator.username,
    globalName: creator.globalName,
  );
}
