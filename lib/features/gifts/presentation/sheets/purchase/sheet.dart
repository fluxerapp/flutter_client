import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/domain/limits.dart';
import 'package:fluxer_app/features/gifts/domain/purchase_choice.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/quantity_stepper.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/sheet_frame.dart';
import 'package:fluxer_app/features/gifts/providers/chat_send_provider.dart';
import 'package:fluxer_app/features/gifts/providers/purchase_choice_provider.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/plutonium/premium_purchase_disclaimer.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_settings_state_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/services/premium_checkout_service.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

Future<void> showGiftPurchaseSheet(
  BuildContext context, {
  String? chatChannelId,
  PremiumCheckoutPlan? initialPlan,
  bool reuseLastChoice = false,
}) {
  return FluxerBottomSheet.show<void>(
    context,
    useRootNavigator: true,
    bottomGap: false,
    desktop: const FluxerDesktopPresentation(
      surface: FluxerDesktopSurface.modal,
      width: 440,
    ),
    builder: (BuildContext sheetContext, VoidCallback close) =>
        GiftPurchaseSheet(
          chatChannelId: chatChannelId,
          initialPlan: initialPlan,
          reuseLastChoice: reuseLastChoice,
        ),
  );
}

class GiftPurchaseSheet extends ConsumerStatefulWidget {
  const GiftPurchaseSheet({
    this.chatChannelId,
    this.initialPlan,
    this.reuseLastChoice = false,
    super.key,
  });

  final String? chatChannelId;
  final PremiumCheckoutPlan? initialPlan;
  final bool reuseLastChoice;

  @override
  ConsumerState<GiftPurchaseSheet> createState() => _GiftPurchaseSheetState();
}

class _GiftPurchaseSheetState extends ConsumerState<GiftPurchaseSheet> {
  late PremiumCheckoutPlan _plan;
  late int _quantity;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final GiftPurchaseChoice? last = widget.reuseLastChoice
        ? ref.read(giftLastPurchaseChoiceProvider)
        : null;
    _plan = widget.initialPlan ?? last?.plan ?? PremiumCheckoutPlan.gift1Year;
    _quantity = last?.quantity ?? 1;
  }

  int? _amountFor(PriceIdsResponse priceIds, PremiumCheckoutPlan plan) {
    return switch (plan) {
      PremiumCheckoutPlan.gift1Month => priceIds.gift1MonthAmountMinor,
      PremiumCheckoutPlan.gift6Month => priceIds.gift6MonthAmountMinor,
      PremiumCheckoutPlan.gift1Year => priceIds.gift1YearAmountMinor,
      PremiumCheckoutPlan.monthly || PremiumCheckoutPlan.yearly => null,
    };
  }

  int _monthsFor(PremiumCheckoutPlan plan) {
    return switch (plan) {
      PremiumCheckoutPlan.gift6Month => 6,
      PremiumCheckoutPlan.gift1Year || PremiumCheckoutPlan.yearly => 12,
      PremiumCheckoutPlan.gift1Month || PremiumCheckoutPlan.monthly => 1,
    };
  }

  String _planName(FluxerLocalizations l10n, PremiumCheckoutPlan plan) {
    return switch (plan) {
      PremiumCheckoutPlan.gift6Month => l10n.giftPurchaseSixMonths,
      PremiumCheckoutPlan.gift1Month ||
      PremiumCheckoutPlan.monthly => l10n.giftPurchaseOneMonth,
      PremiumCheckoutPlan.gift1Year ||
      PremiumCheckoutPlan.yearly => l10n.giftPurchaseOneYear,
    };
  }

  Future<void> _buy(PriceIdsResponse priceIds, PremiumCheckoutPlan plan) async {
    final int quantity = _quantity;
    ref
        .read(giftLastPurchaseChoiceProvider.notifier)
        .remember(GiftPurchaseChoice(plan: plan, quantity: quantity));
    final GiftChatSend chatSend = ref.read(giftChatSendProvider.notifier);
    final String? chatChannelId = widget.chatChannelId;
    if (chatChannelId != null) {
      unawaited(chatSend.begin(chatChannelId));
    } else {
      chatSend.clear();
    }
    setState(() => _loading = true);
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
      quantity: quantity,
    );
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final AsyncValue<PremiumStateResponse?> premium = ref.watch(
      premiumSettingsStateProvider,
    );
    final PriceIdsResponse? priceIds = premium.value?.pricing.localized;
    final String title = l10n.giftPurchaseTitle(kPremiumProductName);
    if (priceIds == null) {
      return GiftSheetFrame(
        title: title,
        body: premium.isLoading
            ? const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: FluxerLoadingSpinner()),
              )
            : _note(context, l10n.giftPurchaseUnavailable),
      );
    }
    final bool hasSixMonth = priceIds.gift6Month != null;
    final List<PremiumCheckoutPlan> plans = <PremiumCheckoutPlan>[
      if (priceIds.gift1Year != null) PremiumCheckoutPlan.gift1Year,
      if (hasSixMonth) PremiumCheckoutPlan.gift6Month,
      if (priceIds.gift1Month != null) PremiumCheckoutPlan.gift1Month,
    ];
    if (plans.isEmpty) {
      return GiftSheetFrame(
        title: title,
        body: _note(context, l10n.giftPurchaseUnavailable),
      );
    }
    final PremiumCheckoutPlan plan = plans.contains(_plan)
        ? _plan
        : plans.first;
    final String currency =
        giftCurrencyCode(priceIds.giftCurrency) ??
        priceIdsCurrencyCode(priceIds.currency) ??
        'USD';
    String priceOf(PremiumCheckoutPlan option) => formatPremiumPriceLabel(
      amountMinor: _amountFor(priceIds, option),
      currency: currency,
      locale: l10n.localeName,
    );
    final int maxQuantity = math.min(
      kGiftMaxQuantity,
      math.max(1, priceIds.giftMaxQuantity ?? 1),
    );
    final int quantity = math.min(_quantity, maxQuantity);
    final int? amount = _amountFor(priceIds, plan);
    final String? total = quantity > 1 && amount != null
        ? formatPremiumMinorUnitPrice(
            amountMinor: amount * quantity,
            currency: currency,
            locale: l10n.localeName,
          )
        : null;
    final bool isUnclaimed = ref.watch(
      userSettingsViewModelProvider.select(
        (UserSettingsViewState state) => state.isKnownUnclaimed,
      ),
    );
    final UserPrivateResponse? user = ref.watch(
      currentUserPrivateReadProvider(watchAccountUserId(ref)),
    );
    final String? blockedNote = isUnclaimed
        ? l10n.premiumClaimAccountToPurchase
        : !(user?.verified ?? false)
        ? l10n.premiumVerifyEmailToPurchase
        : null;
    return GiftSheetFrame(
      title: title,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: layout.s4,
        children: <Widget>[
          Row(
            spacing: layout.s3,
            children: <Widget>[
              Expanded(
                child: FluxerSelect<PremiumCheckoutPlan>(
                  semanticLabel: l10n.giftPurchaseLength,
                  sheetTitle: l10n.giftPurchaseLength,
                  value: plan,
                  stretch: true,
                  enabled: !_loading,
                  enableSearch: false,
                  items: <FluxerSelectItem<PremiumCheckoutPlan>>[
                    for (final PremiumCheckoutPlan option in plans)
                      FluxerSelectItem<PremiumCheckoutPlan>(
                        value: option,
                        label:
                            '${_planName(l10n, option)} · ${priceOf(option)}',
                        description: switch (premiumSavingsPercent(
                          monthlyMinor: priceIds.gift1MonthAmountMinor,
                          totalMinor: _amountFor(priceIds, option),
                          months: _monthsFor(option),
                        )) {
                          final int percent => l10n.giftPurchaseSavePercent(
                            percent,
                          ),
                          null => null,
                        },
                      ),
                  ],
                  onChanged: (PremiumCheckoutPlan value) =>
                      setState(() => _plan = value),
                ),
              ),
              if (maxQuantity > 1)
                GiftQuantityStepper(
                  value: quantity,
                  max: maxQuantity,
                  enabled: !_loading,
                  onChanged: (int value) => setState(() => _quantity = value),
                ),
            ],
          ),
          if (blockedNote != null) _note(context, blockedNote),
          PremiumPurchaseDisclaimer(
            isPremium: ref.watch(isEffectivelyPremiumProvider),
            alignCenter: false,
          ),
        ],
      ),
      actions: <Widget>[
        FluxerButton.secondary(
          fitContent: true,
          label: l10n.giftSendCancel,
          onPressed: _loading
              ? null
              : () => Navigator.of(context, rootNavigator: true).pop(),
        ),
        FluxerButton.primary(
          fitContent: true,
          isLoading: _loading,
          label: total == null
              ? l10n.premiumBuyGift
              : l10n.giftPurchaseBuyGifts(quantity, total),
          onPressed: blockedNote != null || amount == null || _loading
              ? null
              : () => unawaited(_buy(priceIds, plan)),
        ),
      ],
    );
  }

  Widget _note(BuildContext context, String text) {
    return Text(
      text,
      style: context.textStyles.bodySmall.copyWith(
        color: context.colors.textSecondary,
      ),
    );
  }
}
