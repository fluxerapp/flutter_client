import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/premium/external_purchase_links_provider.dart';
import 'package:fluxer_app/core/premium/plutonium_store_gate.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/settings/domain/premium_banner_action.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_plan_offer.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/apple_eula_link.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/banner.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/fine_print.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_band.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_highlights.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_info_link.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_links.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_notice.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/plan_bar.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/plans_panel.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/purchase_terms.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/scaffold.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/sections.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/simple_panel.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/text_button.dart';
import 'package:fluxer_app/features/settings/providers/commerce/plutonium_store_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_settings_state_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/store_billing_context_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/services/plutonium_store_products.dart';
import 'package:fluxer_app/features/settings/services/premium_checkout_service.dart';
import 'package:fluxer_app/features/settings/utils/commerce/plutonium_store_bar_mode.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_hero_art.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_page_copy.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_subscription_manage.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_subscription_status.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart';

class PremiumStorePage extends ConsumerStatefulWidget {
  const PremiumStorePage({this.scrollController, this.onOpenGifts, super.key});

  final ScrollController? scrollController;
  final VoidCallback? onOpenGifts;

  @override
  ConsumerState<PremiumStorePage> createState() => _PremiumStorePageState();
}

class _PremiumStorePageState extends ConsumerState<PremiumStorePage> {
  bool _ownershipCheckPending = false;

  @override
  void initState() {
    super.initState();
    unawaited(Future<void>.microtask(_refreshOnOpen));
  }

  void _refreshOnOpen() {
    if (!mounted) {
      return;
    }
    ref.invalidate(storefrontCountryProvider);
    final PremiumStoreNotifier notifier = ref.read(
      premiumStoreProvider.notifier,
    );
    if (ref.read(storeBillingContextProvider).hasError) {
      notifier.retry();
    }
    _ownershipCheckPending = true;
    _checkOwnershipWhenReady(ref.read(premiumStoreProvider));
  }

  void _checkOwnershipWhenReady(PremiumStoreState store) {
    if (!_ownershipCheckPending ||
        store.loading ||
        store.loadFailed ||
        store.storeUnavailable) {
      return;
    }
    _ownershipCheckPending = false;
    unawaited(ref.read(premiumStoreProvider.notifier).checkOwnership());
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PremiumStoreState store = ref.watch(premiumStoreProvider);
    ref.listen(premiumStoreProvider, (
      PremiumStoreState? previous,
      PremiumStoreState next,
    ) {
      if (previous != null && next.errorSerial != previous.errorSerial) {
        unawaited(_showPurchaseError(l10n));
      }
      _checkOwnershipWhenReady(next);
    });

    final UserSettingsViewState settings = ref.watch(
      userSettingsViewModelProvider,
    );
    final UserPrivateResponse? user = ref.watch(
      currentUserPrivateReadProvider(watchAccountUserId(ref)),
    );
    final bool purchaseDisabled =
        settings.isKnownUnclaimed || !(user?.verified ?? false);
    final bool needsVerifiedEmail =
        !settings.isKnownUnclaimed && !(user?.verified ?? false);
    final String? purchaseDisabledMessage = settings.isKnownUnclaimed
        ? l10n.premiumClaimAccountToPurchase
        : needsVerifiedEmail
        ? l10n.premiumVerifyEmailToPurchase
        : null;
    final PremiumSubscriptionStatus status = computePremiumSubscriptionStatus(
      premiumState: ref.watch(premiumSettingsStateProvider).value,
      effectiveIsPremium: ref
          .watch(currentUserEntitlementsProvider(readAccountUserId(ref)))
          .isEffectivelyPremium,
      userPrivate: user,
    );
    final PremiumManageAction? manage = premiumManageAction(
      surface: PremiumManageSurface.store,
      provider: status.subscriptionProvider,
      manageUrl: status.manageUrl,
      currentStore: store.billingStore,
    );
    final PremiumStoreBarMode mode = premiumStoreBarMode(
      status: status,
      purchasePending: store.purchasePending,
      manageOnDevice: manage != null,
    );
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    VoidCallback? onManage;
    if (manage != null && info.purchasesVisible) {
      final PremiumManageAction action = manage;
      onManage = () => unawaited(openPremiumManageAction(context, ref, action));
    }
    final bool otherStoreBlocked = premiumStorePurchaseBlockedByOtherPlatform(
      reason: store.purchaseBlockedReason,
      blockingProvider: store.blockingProvider,
      currentStore: store.billingStore,
    );
    final bool selfHosted = info.selfHosted;
    final String heroAsset = premiumHeroArtAsset(selfHosted: selfHosted);
    final String? storeBlockMessage = premiumStoreBlockMessage(
      l10n,
      store,
      selfHosted: selfHosted,
      otherStoreBlocked: otherStoreBlocked,
    );
    final bool canBuy =
        !purchaseDisabled &&
        !store.storeUnavailable &&
        !store.subscriptionPurchaseBlocked &&
        store.purchasingPlan == null;
    final bool plansMode =
        info.purchasesVisible &&
        (mode == PremiumStoreBarMode.subscribe ||
            mode == PremiumStoreBarMode.gift) &&
        !store.loadFailed &&
        storeBlockMessage == null;
    final VoidCallback? buyYearly = canBuy && store.yearly != null
        ? () => _buy(PremiumStorePlan.yearly)
        : null;
    final VoidCallback? buyMonthly = canBuy && store.monthly != null
        ? () => _buy(PremiumStorePlan.monthly)
        : null;
    final int? savings = plutoniumYearlySavingsPercent(
      monthlyRawPrice: store.monthly?.rawPrice ?? 0,
      yearlyRawPrice: store.yearly?.rawPrice ?? 0,
    );
    final bool saves = savings != null && savings > 0;
    final PremiumPlanOffer yearlyOffer = PremiumPlanOffer(
      name: l10n.premiumYearly,
      price: store.yearly?.priceLabel,
      priceTemplate: l10n.premiumPageYearlyPrice,
      note: saves ? l10n.premiumPagePriceSaving(savings) : null,
      buttonLabel: l10n.premiumPageSubscribeYearly,
      primary: true,
      onPressed: buyYearly,
      loading: store.purchasingPlan == PremiumStorePlan.yearly,
    );
    final PremiumPlanOffer monthlyOffer = PremiumPlanOffer(
      name: l10n.premiumMonthly,
      price: store.monthly?.priceLabel,
      priceTemplate: l10n.premiumPageMonthlyPrice,
      buttonLabel: l10n.premiumPageSubscribeMonthly,
      primary: false,
      onPressed: buyMonthly,
      loading: store.purchasingPlan == PremiumStorePlan.monthly,
    );
    final bool planBar = plansMode && isMobileLayout(context);
    final String? renewsThrough = switch (store.billingStore) {
      PremiumBillingStore.appStore => l10n.storePlutoniumRenewsThroughAppStore,
      PremiumBillingStore.googlePlay => l10n.storePlutoniumRenewsThroughPlay,
      null => null,
    };
    final Widget legal = Column(
      children: [
        if (renewsThrough != null) ...[
          Text(renewsThrough),
          const SizedBox(height: 4),
        ],
        const PremiumStorePurchaseTerms(),
        if (store.billingStore == PremiumBillingStore.appStore) ...[
          const SizedBox(height: 4),
          const PremiumStoreAppleEulaLink(),
        ],
      ],
    );
    final VoidCallback? onRestore =
        info.purchasesVisible &&
            store.billingStore == PremiumBillingStore.appStore &&
            !store.storeUnavailable &&
            !store.loadFailed
        ? () => unawaited(_restore(l10n))
        : null;
    final VoidCallback? onOpenGifts = isPremiumExternalSupportVisible()
        ? widget.onOpenGifts
        : null;

    final String? memberLead = status.shouldShowPremiumCard
        ? premiumMemberLead(l10n, status, info)
        : null;
    final String? heroLead = plansMode
        ? premiumHeroLead(l10n, info, memberLead: memberLead)
        : null;

    final List<Widget> links = [
      if (onRestore != null)
        PremiumStoreTextButton(
          icon: PhosphorIconsBold.arrowCounterClockwise,
          label: l10n.storePlutoniumRestorePurchases,
          onPressed: onRestore,
        ),
      if (onOpenGifts != null)
        PremiumStoreTextButton(
          icon: PhosphorIconsFill.ticket,
          label: l10n.premiumPageRedeemGiftCode,
          onPressed: onOpenGifts,
        ),
    ];
    final Widget? linksRow = links.isEmpty
        ? null
        : PremiumStorePanelLinks(links: links);

    final Widget? panel;
    if (!info.purchasesVisible) {
      panel = memberLead == null
          ? null
          : PremiumStoreSimplePanel(lead: memberLead);
    } else if (plansMode) {
      final List<Widget> notes = [
        if (purchaseDisabledMessage != null)
          PremiumStorePanelNotice(purchaseDisabledMessage),
        if (needsVerifiedEmail)
          Center(
            child: PremiumStoreTextButton(
              icon: PhosphorIconsFill.gear,
              label: l10n.nagbarOpenSettings,
              onPressed: () => unawaited(
                UserSettingsModal.show(context, openSecuritySection: true),
              ),
            ),
          ),
        if (store.approvalPending)
          PremiumStorePanelNotice(l10n.storePlutoniumApprovalPending),
        if (!planBar) PremiumStoreFinePrint(child: legal),
      ];
      panel = PremiumStorePlansPanel(
        yearly: yearlyOffer,
        monthly: monthlyOffer,
        foot: [
          ...notes,
          if (linksRow != null)
            linksRow
          else if (notes.isNotEmpty)
            const SizedBox(height: 10),
        ],
      );
    } else if (store.loadFailed &&
        (mode == PremiumStoreBarMode.subscribe ||
            mode == PremiumStoreBarMode.gift)) {
      panel = PremiumStoreSimplePanel(
        lead: l10n.storePlutoniumLoadFailed,
        actions: [
          PremiumStoreButton(
            label: l10n.storePlutoniumRetry,
            primary: true,
            onPressed: ref.read(premiumStoreProvider.notifier).retry,
          ),
        ],
      );
    } else if (mode == PremiumStoreBarMode.waiting) {
      panel = PremiumStoreSimplePanel(
        lead: l10n.storePlutoniumWaiting,
        busy: true,
      );
    } else if (mode == PremiumStoreBarMode.manage ||
        mode == PremiumStoreBarMode.visionary) {
      final String? detail = mode == PremiumStoreBarMode.manage
          ? premiumManageDetail(l10n, status)
          : null;
      panel = PremiumStoreSimplePanel(
        lead: memberLead ?? premiumMemberLead(l10n, status, info),
        actions: [
          if (onManage != null && mode == PremiumStoreBarMode.manage)
            PremiumStoreButton(
              label: l10n.premiumManageSubscription,
              primary: true,
              directional: true,
              onPressed: onManage,
            ),
        ],
        foot: [
          if (detail != null) PremiumStoreFinePrint(child: Text(detail)),
          if (onManage == null &&
              (otherStoreBlocked || status.hasBlockingStripeSubscription))
            PremiumStorePanelNotice(l10n.storePlutoniumAlreadySubscribed),
          ?linksRow,
        ],
      );
    } else {
      panel = PremiumStoreSimplePanel(
        lead: storeBlockMessage ?? l10n.plutoniumNotSoldHere,
        foot: [?linksRow],
      );
    }

    PremiumBannerAction? bannerAction;
    String? bannerStatus;
    if (plansMode) {
      bannerAction = PremiumBannerAction(
        label: l10n.premiumPageSubscribeYearly,
        onPressed: buyYearly,
      );
      final String? yearlyPrice = store.yearly?.priceLabel;
      if (yearlyPrice != null) {
        bannerStatus = l10n.premiumPageYearlyPrice(yearlyPrice);
      }
    } else if (mode == PremiumStoreBarMode.manage && onManage != null) {
      bannerAction = PremiumBannerAction(
        label: l10n.premiumManageSubscription,
        onPressed: onManage,
      );
    }

    final String? closing = plansMode
        ? premiumClosingLine(l10n, info, status)
        : null;

    return PremiumStoreScaffold(
      scrollController: widget.scrollController,
      hero: PremiumStoreHeroBand(
        heroArtAsset: heroAsset,
        title: info.fullName,
        lead: heroLead,
        below: PremiumStoreHeroInfoLink.forInfo(info),
        summary: const PremiumStoreHeroHighlights(),
      ),
      panel: panel,
      body: [PremiumStoreSections(closing: closing)],
      banner: (bool shown) => PremiumStoreBanner(
        shown: shown,
        artAsset: heroAsset,
        title: info.premiumProductName,
        status: bannerStatus,
        action: bannerAction,
      ),
      bottomBar: planBar
          ? PremiumStorePlanBar(
              yearly: yearlyOffer,
              monthly: monthlyOffer,
              yearlyTag: saves ? l10n.premiumPagePlanSaving(savings) : null,
              finePrint: legal,
            )
          : null,
    );
  }

  void _buy(PremiumStorePlan plan) {
    unawaited(ref.read(premiumStoreProvider.notifier).buy(plan));
  }

  Future<void> _restore(FluxerLocalizations l10n) async {
    final PremiumRestoreOutcome outcome = await ref
        .read(premiumStoreProvider.notifier)
        .restore();
    if (!mounted) {
      return;
    }
    ref.read(toastProvider.notifier).show(switch (outcome) {
      PremiumRestoreOutcome.restored => FluxerToast(
        message: l10n.storePlutoniumRestoreDone,
        variant: FluxerToastVariant.success,
      ),
      PremiumRestoreOutcome.nothingToRestore => FluxerToast(
        message: l10n.storePlutoniumRestoreNothing,
      ),
      PremiumRestoreOutcome.ownedByOtherAccount => FluxerToast(
        message: l10n.storePlutoniumOwnedByOtherAccount,
        variant: FluxerToastVariant.warning,
      ),
      PremiumRestoreOutcome.failed => FluxerToast(
        message: l10n.storePlutoniumRestoreFailed,
        variant: FluxerToastVariant.danger,
      ),
    });
  }

  Future<void> _showPurchaseError(FluxerLocalizations l10n) async {
    if (!mounted) {
      return;
    }
    final bool claimFailed =
        ref.read(premiumStoreProvider).lastError ==
        PremiumStoreError.claimFailed;
    await FluxerModal.show<void>(
      context,
      title: claimFailed
          ? l10n.storePlutoniumClaimFailedTitle
          : l10n.premiumCheckoutStartFailedTitle,
      description: claimFailed
          ? l10n.storePlutoniumClaimFailedBody
          : l10n.premiumCheckoutStartFailedBody,
      centered: true,
      actionsBuilder: (pop) => [
        TextButton(onPressed: () => pop(), child: Text(l10n.okay)),
      ],
      builder: (_, _) => const SizedBox.shrink(),
    );
  }
}
