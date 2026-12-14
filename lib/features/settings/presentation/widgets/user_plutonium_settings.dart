import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/premium/plutonium_store_gate.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/purchase/sheet.dart';
import 'package:fluxer_app/features/settings/domain/premium_banner_action.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_plan_offer.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/plutonium/premium_purchase_disclaimer.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/banner.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/content.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/fine_print.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_band.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_highlights.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_info_link.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_links.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_notice.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/plan_bar.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/plans_panel.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/scaffold.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/section_heading.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/sections.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/simple_panel.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/text_button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_operator_pass_section.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_settings_state_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/services/premium_checkout_service.dart';
import 'package:fluxer_app/features/settings/utils/commerce/open_user_billing_settings.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_hero_art.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_page_copy.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_subscription_manage.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_subscription_status.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart';

class UserPlutoniumSettings extends ConsumerStatefulWidget {
  const UserPlutoniumSettings({
    this.scrollController,
    this.onOpenGifts,
    super.key,
  });

  final ScrollController? scrollController;
  final VoidCallback? onOpenGifts;

  @override
  ConsumerState<UserPlutoniumSettings> createState() =>
      _UserPlutoniumSettingsState();
}

class _UserPlutoniumSettingsState extends ConsumerState<UserPlutoniumSettings> {
  PremiumCheckoutPlan? _loadingPlan;
  bool _portalLoading = false;
  bool _cancelLoading = false;
  bool _reactivateLoading = false;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final AsyncValue<PremiumStateResponse?> premiumAsync = ref.watch(
      premiumSettingsStateProvider,
    );
    return premiumAsync.when(
      loading: () => const Center(child: FluxerLoadingSpinner()),
      error: (_, _) => _buildContent(context, l10n, null),
      data: (PremiumStateResponse? state) =>
          _buildContent(context, l10n, state),
    );
  }

  Widget _buildContent(
    BuildContext context,
    FluxerLocalizations l10n,
    PremiumStateResponse? premiumState,
  ) {
    final layout = context.layout;
    final UserSettingsViewState settings = ref.watch(
      userSettingsViewModelProvider,
    );
    final UserPrivateResponse? user = ref.watch(
      currentUserPrivateReadProvider(watchAccountUserId(ref)),
    );
    final bool purchaseDisabled =
        settings.isKnownUnclaimed || !(user?.verified ?? false);
    final String? purchaseDisabledMessage = settings.isKnownUnclaimed
        ? l10n.premiumClaimAccountToPurchase
        : !(user?.verified ?? false)
        ? l10n.premiumVerifyEmailToPurchase
        : null;

    final PremiumSubscriptionStatus status = computePremiumSubscriptionStatus(
      premiumState: premiumState,
      effectiveIsPremium: ref
          .watch(currentUserEntitlementsProvider(readAccountUserId(ref)))
          .isEffectivelyPremium,
      userPrivate: user,
    );

    final PriceIdsResponse? localizedIds = premiumState?.pricing.localized;
    if (localizedIds == null) {
      return const Center(child: FluxerLoadingSpinner());
    }
    final PriceIdsResponse priceIds = localizedIds;
    final String locale = l10n.localeName;
    final String subscriptionCurrency =
        priceIdsCurrencyCode(priceIds.currency) ?? 'USD';

    final String monthlyPrice = formatPremiumPriceLabel(
      amountMinor: priceIds.monthlyAmountMinor,
      currency: subscriptionCurrency,
      locale: locale,
    );
    final String yearlyPrice = formatPremiumPriceLabel(
      amountMinor: priceIds.yearlyAmountMinor,
      currency: subscriptionCurrency,
      locale: locale,
    );
    final int? savings = premiumSavingsPercent(
      monthlyMinor: priceIds.monthlyAmountMinor,
      totalMinor: priceIds.yearlyAmountMinor,
      months: 12,
    );
    final PriceDistributionResponse? distribution = priceIds.distribution;
    final String? distributionNote = distribution == null
        ? null
        : l10n.premiumDistributionPriceNote(
            formatBasisPointsPercent(
              basisPoints: distribution.rateBps,
              locale: locale,
            ),
          );
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final bool showPurchaseGrid =
        info.purchasesVisible &&
        (!status.shouldShowPremiumCard || status.canStartSubscription);
    final PremiumManageAction? manage = _manageAction(status);
    VoidCallback? openManage;
    if (manage != null && info.purchasesVisible) {
      final PremiumManageAction action = manage;
      openManage = () => unawaited(_openManage(context, action));
    }

    final bool selfHosted = info.selfHosted;
    final bool externalSupport =
        info.purchasesVisible && isPremiumExternalSupportVisible();
    final String heroAsset = premiumHeroArtAsset(selfHosted: selfHosted);
    final String? memberLead = status.shouldShowPremiumCard
        ? premiumMemberLead(l10n, status, info)
        : null;
    final String? heroLead = showPurchaseGrid
        ? premiumHeroLead(l10n, info, memberLead: memberLead)
        : null;
    final VoidCallback? onOpenGifts = externalSupport
        ? widget.onOpenGifts ??
              () => openUserBillingSettings(
                context,
                UserSettingsSection.giftsAndCodes,
              )
        : null;
    final bool giftPrices =
        priceIds.gift1Month != null ||
        priceIds.gift6Month != null ||
        priceIds.gift1Year != null;
    final VoidCallback? onGift =
        externalSupport && giftPrices && !purchaseDisabled
        ? () => unawaited(showGiftPurchaseSheet(context))
        : null;
    final VoidCallback? buyYearly = purchaseDisabled || _loadingPlan != null
        ? null
        : () => unawaited(
            _checkout(context, PremiumCheckoutPlan.yearly, priceIds),
          );
    final VoidCallback? buyMonthly = purchaseDisabled || _loadingPlan != null
        ? null
        : () => unawaited(
            _checkout(context, PremiumCheckoutPlan.monthly, priceIds),
          );

    final bool saves = savings != null && savings > 0;
    final PremiumPlanOffer yearlyOffer = PremiumPlanOffer(
      name: l10n.premiumYearly,
      price: yearlyPrice,
      priceTemplate: l10n.premiumPageYearlyPrice,
      note: saves ? l10n.premiumPagePriceSaving(savings) : null,
      buttonLabel: l10n.premiumPageSubscribeYearly,
      primary: true,
      onPressed: buyYearly,
      loading: _loadingPlan == PremiumCheckoutPlan.yearly,
    );
    final PremiumPlanOffer monthlyOffer = PremiumPlanOffer(
      name: l10n.premiumMonthly,
      price: monthlyPrice,
      priceTemplate: l10n.premiumPageMonthlyPrice,
      buttonLabel: l10n.premiumPageSubscribeMonthly,
      primary: false,
      onPressed: buyMonthly,
      loading: _loadingPlan == PremiumCheckoutPlan.monthly,
    );
    final bool planBar = showPurchaseGrid && isMobileLayout(context);
    final Widget legal = Column(
      children: [
        if (distributionNote != null) ...[
          Text(distributionNote),
          const SizedBox(height: 4),
        ],
        if (status.isGiftSubscription) ...[
          Text(l10n.premiumGiftTimeAddedAfterSubscription),
          const SizedBox(height: 4),
        ],
        PremiumPurchaseDisclaimer(isPremium: status.isPremium),
      ],
    );

    final String? fallbackLead = status.shouldShowPremiumCard
        ? memberLead
        : null;
    final Widget? panel;
    if (!info.purchasesVisible) {
      panel = fallbackLead == null
          ? null
          : PremiumStoreSimplePanel(lead: fallbackLead);
    } else if (showPurchaseGrid) {
      final List<Widget> notes = [
        if (purchaseDisabled && purchaseDisabledMessage != null)
          PremiumStorePanelNotice(purchaseDisabledMessage),
        if (!planBar) PremiumStoreFinePrint(child: legal),
      ];
      final List<Widget> links = [
        if (onOpenGifts != null)
          PremiumStoreTextButton(
            icon: PhosphorIconsFill.ticket,
            label: l10n.premiumPageRedeemGiftCode,
            onPressed: onOpenGifts,
          ),
        if (onGift != null)
          PremiumStoreTextButton(
            icon: PhosphorIconsFill.gift,
            label: l10n.premiumPageGift(info.premiumProductName),
            onPressed: onGift,
          ),
      ];
      panel = PremiumStorePlansPanel(
        yearly: yearlyOffer,
        monthly: monthlyOffer,
        foot: [
          ...notes,
          if (links.isNotEmpty)
            PremiumStorePanelLinks(links: links)
          else if (notes.isNotEmpty)
            const SizedBox(height: 10),
        ],
      );
    } else {
      panel = PremiumStoreSimplePanel(
        lead: memberLead ?? premiumMemberLead(l10n, status, info),
        actions: [
          if (openManage != null)
            PremiumStoreButton(
              label: l10n.premiumManageSubscription,
              primary: true,
              directional: true,
              isLoading: _portalLoading,
              onPressed: openManage,
            ),
          if (onGift != null)
            PremiumStoreButton(
              label: l10n.premiumPageGift(info.premiumProductName),
              primary: false,
              onPressed: onGift,
            ),
        ],
      );
    }

    final List<Widget> management = [
      if (isMobileLayout(context)) const UserOperatorPassSection(),
      if (user?.hasUnreadGiftInventory ?? false)
        _GiftInventoryBanner(
          count: user?.unreadGiftInventoryCount ?? 1,
          onViewGifts:
              widget.onOpenGifts ??
              () => openUserBillingSettings(
                context,
                UserSettingsSection.giftsAndCodes,
              ),
        ),
      if (status.shouldShowPremiumCard) ...[
        PremiumStoreSectionHeading(l10n.storePlutoniumManageHeading),
        _SubscriptionSummary(
          status: status,
          l10n: l10n,
          title: info.fullName,
          portalLoading: _portalLoading,
          cancelLoading: _cancelLoading,
          reactivateLoading: _reactivateLoading,
          onManage: openManage,
          onCancel: () => unawaited(_confirmCancel(context, l10n)),
          onReactivate: () => unawaited(_reactivate(context)),
          onRedeemGift: widget.onOpenGifts,
        ),
      ],
      if (status.hasEverPurchased &&
          premiumState != null &&
          status.allowsStripeBilling) ...[
        _PurchaseHistorySection(
          onManagePayment: () => unawaited(
            _openManage(context, const PremiumManageAction.portal()),
          ),
          portalLoading: _portalLoading,
        ),
        if (premiumState.billing.refundEligibility.eligible)
          FluxerButton.secondary(
            label: l10n.premiumSelfServeRefundButton,
            onPressedAsync: () => _confirmRefund(context, l10n),
          ),
      ],
    ];

    PremiumBannerAction? bannerAction;
    String? bannerStatus;
    if (showPurchaseGrid) {
      bannerAction = PremiumBannerAction(
        label: l10n.premiumPageSubscribeYearly,
        onPressed: buyYearly,
      );
      bannerStatus = l10n.premiumPageYearlyPrice(yearlyPrice);
    } else if (openManage != null) {
      bannerAction = PremiumBannerAction(
        label: l10n.premiumManageSubscription,
        onPressed: openManage,
      );
    }

    final String? closing = showPurchaseGrid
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
      body: [
        if (management.isNotEmpty)
          PremiumStoreContent(
            maxWidth: PremiumStorePanelFrame.kWidth + 96,
            top: 32,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < management.length; i++) ...[
                  if (i > 0) SizedBox(height: layout.s4),
                  management[i],
                ],
              ],
            ),
          ),
        PremiumStoreSections(closing: closing),
      ],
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

  Future<void> _checkout(
    BuildContext context,
    PremiumCheckoutPlan plan,
    PriceIdsResponse priceIds,
  ) async {
    setState(() => _loadingPlan = plan);
    await startPremiumCheckout(
      context: context,
      ref: ref,
      plan: plan,
      priceIds: priceIds,
      countryCode: ref
          .read(premiumSettingsStateProvider)
          .value
          ?.pricing
          .countryCode,
    );
    if (mounted) {
      setState(() => _loadingPlan = null);
    }
  }

  PremiumManageAction? _manageAction(PremiumSubscriptionStatus status) {
    return premiumManageAction(
      surface: PremiumManageSurface.billing,
      provider: status.subscriptionProvider,
      manageUrl: status.manageUrl,
    );
  }

  Future<void> _openManage(
    BuildContext context,
    PremiumManageAction action,
  ) async {
    setState(() => _portalLoading = true);
    await openPremiumManageAction(context, ref, action);
    if (mounted) {
      setState(() => _portalLoading = false);
    }
  }

  Future<void> _reactivate(BuildContext context) async {
    setState(() => _reactivateLoading = true);
    await reactivatePremiumSubscription(ref);
    if (mounted) {
      setState(() => _reactivateLoading = false);
    }
  }

  Future<bool?> _confirmDanger(
    BuildContext context, {
    required String title,
    required String description,
    required String confirmLabel,
  }) {
    if (isMobileLayout(context)) {
      return FluxerConfirmSheet.show(
        context,
        title: title,
        description: description,
        confirmLabel: confirmLabel,
        isDanger: true,
      );
    }
    return FluxerConfirmModal.show(
      context,
      title: title,
      description: description,
      confirmLabel: confirmLabel,
      isDanger: true,
      onConfirm: () {},
    );
  }

  Future<void> _confirmRefund(
    BuildContext context,
    FluxerLocalizations l10n,
  ) async {
    final bool? confirmed = await _confirmDanger(
      context,
      title: l10n.premiumRefundConfirmTitle,
      description: l10n.premiumRefundConfirmBody,
      confirmLabel: l10n.premiumRefundConfirm,
    );
    if (confirmed != true) {
      return;
    }
    final bool refunded = await selfServeRefundLatest(ref);
    if (!refunded || !mounted) {
      return;
    }
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.premiumRefundIssuedToast,
            variant: FluxerToastVariant.success,
          ),
        );
  }

  Future<void> _confirmCancel(
    BuildContext context,
    FluxerLocalizations l10n,
  ) async {
    final bool? confirmed = await _confirmDanger(
      context,
      title: l10n.premiumCancelSubscriptionTitle,
      description: l10n.premiumCancelSubscriptionBody,
      confirmLabel: l10n.premiumCancelSubscriptionConfirm,
    );
    if (confirmed != true) {
      return;
    }
    setState(() => _cancelLoading = true);
    await cancelPremiumSubscription(ref);
    if (mounted) {
      setState(() => _cancelLoading = false);
    }
  }
}

class _GiftInventoryBanner extends StatelessWidget {
  const _GiftInventoryBanner({required this.count, required this.onViewGifts});

  final int count;
  final VoidCallback onViewGifts;

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final String message = count <= 1
        ? l10n.premiumGiftBannerOne
        : l10n.premiumGiftBannerMany(count);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: layout.radiusLg,
        border: Border.all(color: colors.backgroundHeaderSecondary),
      ),
      child: Padding(
        padding: EdgeInsets.all(layout.s4),
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.gift, color: colors.brandPrimary),
            SizedBox(width: layout.s3),
            Expanded(
              child: Text(
                message,
                style: context.textStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            FluxerButton.secondary(
              label: l10n.premiumViewGifts,
              fitContent: true,
              onPressed: onViewGifts,
            ),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionSummary extends StatelessWidget {
  const _SubscriptionSummary({
    required this.status,
    required this.l10n,
    required this.title,
    required this.portalLoading,
    required this.cancelLoading,
    required this.reactivateLoading,
    required this.onManage,
    required this.onCancel,
    required this.onReactivate,
    required this.onRedeemGift,
  });

  final PremiumSubscriptionStatus status;
  final FluxerLocalizations l10n;
  final String title;
  final bool portalLoading;
  final bool cancelLoading;
  final bool reactivateLoading;
  final VoidCallback? onManage;
  final VoidCallback onCancel;
  final VoidCallback onReactivate;
  final VoidCallback? onRedeemGift;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final String? until = status.actualPremiumUntil != null
        ? formatPremiumShortDate(status.actualPremiumUntil!, l10n.localeName)
        : null;
    return PremiumStoreCard(
      child: Padding(
        padding: EdgeInsets.all(layout.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (status.isGiftSubscription || status.isGiftGrace)
              Text(
                l10n.premiumGiftBadge,
                style: context.textStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.brandPrimary,
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: context.textStyles.heading.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (status.premiumWillCancel)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colors.statusWarning.withValues(alpha: 0.14),
                      borderRadius: layout.radiusFull,
                    ),
                    child: Text(
                      l10n.premiumSubscriptionCanceling,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        height: 1.33,
                        color: colors.statusWarning,
                      ),
                    ),
                  ),
              ],
            ),
            if (until != null) ...[
              SizedBox(height: layout.s2),
              Text(
                status.isGiftGrace
                    ? l10n.premiumGiftGraceEnded
                    : status.isGiftSubscription
                    ? l10n.premiumGiftedUntil(until)
                    : status.premiumWillCancel
                    ? l10n.premiumCancelsOn(until)
                    : l10n.premiumActiveUntil(until),
                style: context.textStyles.bodySmall.copyWith(
                  color: colors.textPrimaryMuted,
                ),
              ),
            ],
            SizedBox(height: layout.s4),
            Wrap(
              spacing: layout.s2,
              runSpacing: layout.s2,
              children: [
                if (onManage != null && !status.shouldUseReactivateQuickAction)
                  FluxerButton.secondary(
                    label: l10n.premiumManageSubscription,
                    isLoading: portalLoading,
                    fitContent: true,
                    onPressed: onManage,
                  ),
                if (status.shouldUseCancelQuickAction)
                  FluxerButton.secondary(
                    label: l10n.premiumCancelSubscriptionConfirm,
                    isLoading: cancelLoading,
                    fitContent: true,
                    onPressed: onCancel,
                  ),
                if (status.shouldUseReactivateQuickAction)
                  FluxerButton.primary(
                    label: l10n.premiumReactivateSubscription,
                    isLoading: reactivateLoading,
                    fitContent: true,
                    onPressed: onReactivate,
                  ),
                if (onRedeemGift != null)
                  FluxerButton.secondary(
                    label: l10n.premiumRedeemGiftCode,
                    fitContent: true,
                    onPressed: onRedeemGift,
                  ),
              ],
            ),
            SizedBox(height: layout.s4),
            PremiumPurchaseDisclaimer(
              isPremium: true,
              alignCenter: false,
              showRefundNote: status.allowsStripeBilling,
            ),
          ],
        ),
      ),
    );
  }
}

class _PurchaseHistorySection extends StatelessWidget {
  const _PurchaseHistorySection({
    required this.onManagePayment,
    required this.portalLoading,
  });

  final VoidCallback onManagePayment;
  final bool portalLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.premiumPurchaseHistoryTitle,
          style: context.textStyles.heading.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: layout.s2),
        Text(
          l10n.premiumPurchaseHistoryDescription,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textPrimaryMuted,
          ),
        ),
        SizedBox(height: layout.s4),
        FluxerButton.secondary(
          label: l10n.premiumManagePaymentMethods,
          isLoading: portalLoading,
          onPressed: onManagePayment,
        ),
      ],
    );
  }
}
