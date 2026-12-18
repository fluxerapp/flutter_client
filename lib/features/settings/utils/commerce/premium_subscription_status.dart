import 'package:fluxer_dart/export.dart';

class PremiumGracePeriodInfo {
  const PremiumGracePeriodInfo({
    required this.isInGracePeriod,
    required this.isExpired,
    required this.showExpiredState,
  });

  final bool isInGracePeriod;
  final bool isExpired;
  final bool showExpiredState;
}

class PremiumSubscriptionStatus {
  const PremiumSubscriptionStatus({
    required this.isPremium,
    required this.isVisionary,
    required this.hasEverPurchased,
    required this.premiumWillCancel,
    required this.billingCycle,
    required this.actualPremiumUntil,
    required this.isGiftSubscription,
    required this.gracePeriodInfo,
    required this.shouldShowPremiumCard,
    required this.shouldUseCancelQuickAction,
    required this.shouldUseReactivateQuickAction,
    this.isGiftGrace = false,
    this.canStartSubscription = false,
    this.subscriptionProvider,
    this.manageUrl,
    this.allowsStripeBilling = true,
    this.hasBlockingStripeSubscription = false,
  });

  final bool isPremium;
  final bool isVisionary;
  final bool hasEverPurchased;
  final bool premiumWillCancel;
  final String? billingCycle;
  final DateTime? actualPremiumUntil;
  final bool isGiftSubscription;
  final PremiumGracePeriodInfo gracePeriodInfo;
  final bool shouldShowPremiumCard;
  final bool shouldUseCancelQuickAction;
  final bool shouldUseReactivateQuickAction;
  final bool isGiftGrace;
  final bool canStartSubscription;
  final PremiumSubscriptionProvider? subscriptionProvider;
  final String? manageUrl;
  final bool allowsStripeBilling;
  final bool hasBlockingStripeSubscription;
}

const Duration kPremiumRenewalPendingWindow = Duration(hours: 2);

const Set<String> _blockingStripeSubscriptionStatuses = {
  'active',
  'trialing',
  'past_due',
  'unpaid',
  'incomplete',
  'paused',
};

const Set<String> _renewingStripeSubscriptionStatuses = {'active', 'trialing'};

const Set<String> _failedStripeSubscriptionStatuses = {'past_due', 'unpaid'};

bool isPremiumRenewalPending({
  required DateTime? premiumUntil,
  required DateTime? premiumGraceEndsAt,
  required bool premiumWillCancel,
  required String? billingCycle,
  required DateTime now,
  PremiumBillingSubscriptionResponse? stripeSubscription,
}) {
  if (premiumUntil == null ||
      billingCycle == null ||
      premiumGraceEndsAt != null ||
      premiumWillCancel ||
      !now.isAfter(premiumUntil)) {
    return false;
  }
  final String? stripeStatus = stripeSubscription?.status;
  if (_failedStripeSubscriptionStatuses.contains(stripeStatus)) {
    return false;
  }
  if (stripeSubscription != null &&
      _renewingStripeSubscriptionStatuses.contains(stripeStatus) &&
      !stripeSubscription.cancelAtPeriodEnd &&
      stripeSubscription.cancelAt == null) {
    return true;
  }
  return !now.isAfter(premiumUntil.add(kPremiumRenewalPendingWindow));
}

DateTime? _parseOptionalDate(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return DateTime.tryParse(value);
}

PremiumSubscriptionStatus computePremiumSubscriptionStatus({
  required PremiumStateResponse? premiumState,
  required bool effectiveIsPremium,
  UserPrivateResponse? userPrivate,
}) {
  final PremiumStateResponseActual? actual = premiumState?.actual;
  final PremiumStateResponseEffective? effective = premiumState?.effective;

  final UserPremiumTypes? premiumType =
      actual?.premiumType ?? userPrivate?.premiumType;
  final DateTime? premiumUntil =
      _parseOptionalDate(actual?.premiumUntil) ??
      _parseOptionalDate(effective?.premiumUntil) ??
      _parseOptionalDate(userPrivate?.premiumUntil);
  final DateTime? premiumGraceEndsAt = _parseOptionalDate(
    actual?.premiumGraceEndsAt ?? userPrivate?.premiumGraceEndsAt,
  );
  final bool hasPaidPremium =
      premiumType != null && premiumType != UserPremiumTypes.none;
  final bool isVisionary =
      premiumType == UserPremiumTypes.lifetime ||
      (actual?.isVisionary ?? false);
  final bool hasEverPurchased =
      actual?.hasEverPurchased ?? userPrivate?.hasEverPurchased ?? false;
  final PremiumSubscriptionProvider? subscriptionProvider =
      premiumState?.subscriptionProvider;
  final bool storeOwnsSubscription =
      subscriptionProvider == PremiumSubscriptionProvider.appStore ||
      subscriptionProvider == PremiumSubscriptionProvider.googlePlay;
  final PremiumStoreSubscriptionState? store = storeOwnsSubscription
      ? premiumState?.store
      : null;
  final bool allowsStripeBilling =
      subscriptionProvider == null ||
      subscriptionProvider == PremiumSubscriptionProvider.stripe;
  final bool premiumWillCancel = store != null
      ? !store.willRenew
      : (actual?.premiumWillCancel ?? userPrivate?.premiumWillCancel ?? false);
  final String? billingCycle =
      actual?.premiumBillingCycle?.json ??
      store?.billingCycle.json ??
      userPrivate?.premiumBillingCycle;
  final String? manageUrl = store == null || store.manageUrl.isEmpty
      ? null
      : store.manageUrl;

  final PremiumBillingSubscriptionResponse? stripeSubscription =
      premiumState?.billing.subscription;
  final DateTime now = DateTime.now();
  final bool renewalPending = isPremiumRenewalPending(
    premiumUntil: premiumUntil,
    premiumGraceEndsAt: premiumGraceEndsAt,
    premiumWillCancel: premiumWillCancel,
    billingCycle: billingCycle,
    now: now,
    stripeSubscription: stripeSubscription,
  );

  PremiumGracePeriodInfo gracePeriodInfo;
  if (isVisionary || renewalPending) {
    gracePeriodInfo = const PremiumGracePeriodInfo(
      isInGracePeriod: false,
      isExpired: false,
      showExpiredState: false,
    );
  } else {
    final DateTime? explicitGraceEnd = premiumGraceEndsAt;
    final DateTime? graceEndDate =
        explicitGraceEnd ?? premiumUntil?.add(const Duration(days: 3));
    if (graceEndDate == null) {
      gracePeriodInfo = const PremiumGracePeriodInfo(
        isInGracePeriod: false,
        isExpired: false,
        showExpiredState: false,
      );
    } else {
      final DateTime anchorDate = premiumUntil ?? graceEndDate;
      final DateTime expiredStateEndDate = anchorDate.add(
        const Duration(days: 30),
      );
      final bool isInGracePeriod =
          (premiumUntil == null || now.isAfter(premiumUntil)) &&
          !now.isAfter(graceEndDate);
      final bool isExpired = now.isAfter(graceEndDate);
      final bool showExpiredState =
          isExpired && !now.isAfter(expiredStateEndDate);
      gracePeriodInfo = PremiumGracePeriodInfo(
        isInGracePeriod: isInGracePeriod,
        isExpired: isExpired,
        showExpiredState: showExpiredState,
      );
    }
  }

  final bool isFullyExpired = gracePeriodInfo.isExpired;
  final bool isInGracePeriod = gracePeriodInfo.isInGracePeriod;
  final bool showExpiredState = gracePeriodInfo.showExpiredState;
  final bool stripeSubscriptionBlocks = _blockingStripeSubscriptionStatuses
      .contains(stripeSubscription?.status);
  final bool premiumWithoutBillingCycle =
      billingCycle == null &&
      hasPaidPremium &&
      !isVisionary &&
      premiumUntil != null;
  final bool isGiftSubscription =
      premiumWithoutBillingCycle && !isInGracePeriod && !isFullyExpired;
  final DateTime? stripePeriodEnd = _parseOptionalDate(
    stripeSubscription?.currentPeriodEnd,
  );
  final bool isGiftGrace =
      premiumWithoutBillingCycle &&
      isInGracePeriod &&
      allowsStripeBilling &&
      !stripeSubscriptionBlocks &&
      (stripePeriodEnd == null ||
          stripePeriodEnd
              .add(const Duration(minutes: 1))
              .isBefore(premiumUntil));
  final bool canStartSubscription =
      premiumState != null &&
      !isVisionary &&
      allowsStripeBilling &&
      !stripeSubscriptionBlocks;
  final bool isPremium = effectiveIsPremium;

  final bool shouldShowPremiumCard =
      hasPaidPremium || isInGracePeriod || showExpiredState;
  final bool shouldUseCancelQuickAction =
      allowsStripeBilling &&
      hasPaidPremium &&
      !isVisionary &&
      !isInGracePeriod &&
      !isFullyExpired &&
      !premiumWillCancel &&
      !isGiftSubscription;
  final bool shouldUseReactivateQuickAction =
      allowsStripeBilling &&
      hasPaidPremium &&
      premiumWillCancel &&
      !isVisionary &&
      !isInGracePeriod &&
      !isFullyExpired &&
      !isGiftSubscription;

  return PremiumSubscriptionStatus(
    isPremium: isPremium,
    isVisionary: isVisionary,
    hasEverPurchased: hasEverPurchased,
    premiumWillCancel: premiumWillCancel,
    billingCycle: billingCycle,
    actualPremiumUntil: premiumUntil,
    isGiftSubscription: isGiftSubscription,
    gracePeriodInfo: gracePeriodInfo,
    shouldShowPremiumCard: shouldShowPremiumCard,
    shouldUseCancelQuickAction: shouldUseCancelQuickAction,
    shouldUseReactivateQuickAction: shouldUseReactivateQuickAction,
    isGiftGrace: isGiftGrace,
    canStartSubscription: canStartSubscription,
    subscriptionProvider: subscriptionProvider,
    manageUrl: manageUrl,
    allowsStripeBilling: allowsStripeBilling,
    hasBlockingStripeSubscription:
        _renewingStripeSubscriptionStatuses.contains(
          stripeSubscription?.status,
        ) ||
        _failedStripeSubscriptionStatuses.contains(stripeSubscription?.status),
  );
}
