import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/sheet.dart';
import 'package:fluxer_app/features/gifts/services/gift_redeem_service.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/gifts/list_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/gifts/more_button.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

class GiftReadyRow extends ConsumerWidget {
  const GiftReadyRow({required this.gifts, required this.onChanged, super.key});

  final List<GiftCodeMetadataResponse> gifts;
  final VoidCallback onChanged;

  Future<void> _send(BuildContext context, {required bool bulk}) async {
    await showGiftSendSheet(context, giftCode: gifts.first.code, bulk: bulk);
    onChanged();
  }

  Future<void> _redeemForSelf(BuildContext context, WidgetRef ref) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GiftCodeMetadataResponse first = gifts.first;
    final bool? confirmed = await FluxerConfirmModal.show(
      context,
      title: l10n.giftInventoryRedeemConfirmTitle,
      description: l10n.giftInventoryRedeemConfirmBody(
        giftMetadataDurationText(l10n, first),
      ),
      confirmLabel: l10n.giftSettingsRedeemButton,
      onConfirm: () {},
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    await redeemGiftCode(context: context, ref: ref, code: first.code);
    onChanged();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GiftCodeMetadataResponse first = gifts.first;
    final bool isLifetimeUser =
        ref
            .watch(currentUserEntitlementsProvider(watchAccountUserId(ref)))
            .premiumType ==
        UserPremiumTypes.lifetime.json;
    final bool canRedeemForSelf =
        !isLifetimeUser && first.durationQuantity != 0;
    final bool canSendSeveral = gifts.length > 1;
    final bool sendSeveralInMenu = canSendSeveral && isMobileLayout(context);
    final String title = giftMetadataLengthText(l10n, first);
    return GiftListRow(
      title: title,
      aside: l10n.giftInventoryReadyCount(gifts.length),
      actions: <Widget>[
        if (canSendSeveral && !sendSeveralInMenu)
          FluxerButton.secondary(
            size: giftRowButtonSize(context),
            fitContent: true,
            label: l10n.giftInventorySendSeveral,
            onPressed: () => unawaited(_send(context, bulk: true)),
          ),
        FluxerButton.primary(
          size: giftRowButtonSize(context),
          fitContent: true,
          label: l10n.giftInventorySendOne,
          onPressed: () => unawaited(_send(context, bulk: false)),
        ),
        if (canRedeemForSelf || sendSeveralInMenu)
          GiftMoreButton(
            title: l10n.giftInventoryReadyMenuTitle(title, gifts.length),
            builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
              if (sendSeveralInMenu)
                FluxerMenuItem(
                  label: l10n.giftInventorySendSeveral,
                  onPressed: () {
                    close();
                    unawaited(_send(context, bulk: true));
                  },
                ),
              if (canRedeemForSelf)
                FluxerMenuItem(
                  label: l10n.giftInventoryRedeemOneForYourself,
                  onPressed: () {
                    close();
                    unawaited(_redeemForSelf(context, ref));
                  },
                ),
            ],
          ),
      ],
    );
  }
}
