import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/grid.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/section_heading.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/way_card.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreSupport extends ConsumerWidget {
  const PremiumStoreSupport({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final String? operatorPassUrl = info.operatorPassUrl;
    final String? donateUrl = info.donateUrl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PremiumStoreSectionHeading(
          l10n.premiumPageSupportTitle(info.productName),
        ),
        Transform.translate(
          offset: const Offset(0, -8),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Text(
                l10n.premiumPageSupportLead(info.productName),
                textAlign: TextAlign.center,
                style: context.textStyles.display.copyWith(
                  fontSize: 16,
                  height: 1.6,
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        PremiumStoreGrid(
          columns: PremiumStorePageScope.sizeOf(context).width >= 832 ? 3 : 1,
          children: [
            if (operatorPassUrl != null)
              PremiumStoreWayCard(
                icon: PhosphorIconsFill.certificate,
                title: l10n.operatorPassName,
                body: l10n.premiumPageOperatorPassBody,
                url: operatorPassUrl,
              ),
            if (donateUrl != null)
              PremiumStoreWayCard(
                icon: PhosphorIconsFill.heart,
                title: l10n.premiumPageDonateTitle,
                body: l10n.premiumPageDonateBody,
                url: donateUrl,
              ),
          ],
        ),
      ],
    );
  }
}
