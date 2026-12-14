import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/providers/commerce/plutonium_store_provider.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_purchases_disabled_l10n.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_subscription_status.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String premiumMemberLead(
  FluxerLocalizations l10n,
  PremiumSubscriptionStatus status,
  PremiumPageInfo info,
) {
  final String name = info.premiumProductName;
  if (status.isVisionary && !info.selfHosted) {
    return l10n.storePlutoniumVisionaryStatus;
  }
  if (status.gracePeriodInfo.showExpiredState) {
    return l10n.premiumPageLapsed(name);
  }
  if (status.isGiftGrace) {
    return l10n.premiumPageGiftGrace(name);
  }
  if (status.gracePeriodInfo.isInGracePeriod) {
    return l10n.premiumPageGrace;
  }
  final DateTime? until = status.actualPremiumUntil;
  if (status.isGiftSubscription && until != null) {
    return l10n.premiumPageGiftedThanks(
      name,
      formatPremiumShortDate(until, l10n.localeName),
    );
  }
  return info.selfHosted
      ? l10n.premiumPageMember(name)
      : l10n.premiumPageMemberThanks(name);
}

String? premiumHeroLead(
  FluxerLocalizations l10n,
  PremiumPageInfo info, {
  required String? memberLead,
}) {
  if (memberLead != null) {
    return memberLead;
  }
  if (info.selfHosted) {
    return null;
  }
  return l10n.premiumPageHeroLead(info.premiumProductName, info.productName);
}

String? premiumClosingLine(
  FluxerLocalizations l10n,
  PremiumPageInfo info,
  PremiumSubscriptionStatus status,
) {
  if (status.isGiftSubscription) {
    return l10n.premiumPageClosingGift;
  }
  return info.selfHosted ? null : l10n.premiumPageClosing(info.productName);
}

String? premiumManageDetail(
  FluxerLocalizations l10n,
  PremiumSubscriptionStatus status,
) {
  final DateTime? until = status.actualPremiumUntil;
  final String? cycle = switch (status.billingCycle) {
    'monthly' => l10n.premiumMonthly,
    'yearly' => l10n.premiumYearly,
    _ => null,
  };
  if (until == null) {
    return cycle;
  }
  final String date = formatPremiumShortDate(until, l10n.localeName);
  final String detail = status.premiumWillCancel
      ? l10n.premiumCancelsOn(date)
      : l10n.premiumActiveUntil(date);
  return cycle == null ? detail : '$cycle · $detail';
}

String? premiumStoreBlockMessage(
  FluxerLocalizations l10n,
  PremiumStoreState store, {
  required bool selfHosted,
  required bool otherStoreBlocked,
}) {
  if (store.storeUnavailable) {
    return l10n.plutoniumNotSoldHere;
  }
  if (store.accountPurchasesDisabled) {
    return premiumPurchasesDisabledMessage(l10n, selfHosted: selfHosted);
  }
  if (store.ownedByOtherAccount) {
    return l10n.storePlutoniumOwnedByOtherAccount;
  }
  if (otherStoreBlocked || store.subscriptionPurchaseBlocked) {
    return l10n.storePlutoniumAlreadySubscribed;
  }
  if (!store.loading && store.monthly == null && store.yearly == null) {
    return premiumPlanUnavailableMessage(l10n, selfHosted: selfHosted);
  }
  return null;
}
