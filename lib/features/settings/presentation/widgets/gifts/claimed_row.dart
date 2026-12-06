import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/gifts/list_row.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

class GiftClaimedRow extends StatelessWidget {
  const GiftClaimedRow({required this.gift, super.key});

  final GiftCodeMetadataResponse gift;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String date = formatPremiumShortDate(
      gift.redeemedAt ?? gift.createdAt,
      l10n.localeName,
    );
    final UserPartialResponse? redeemer = gift.redeemedBy;
    return GiftListRow(
      claimed: true,
      title: giftMetadataLengthText(l10n, gift),
      meta: <String>[
        if (redeemer != null)
          l10n.giftInventoryClaimedBy(giftCreatorDisplayName(redeemer), date)
        else
          l10n.giftInventoryClaimedOn(date),
      ],
    );
  }
}
