import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_art.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_slot.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/perk_art.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreShowcaseCard extends StatelessWidget {
  const PremiumStoreShowcaseCard({
    super.key,
    required this.slot,
    required this.icon,
    required this.caption,
    required this.badge,
    this.customUrl,
    this.free,
  });

  final PremiumShowcaseSlot slot;
  final IconData icon;
  final String caption;
  final String badge;
  final String? customUrl;
  final String? free;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? free = this.free;
    return PremiumStoreCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final double width = constraints.maxWidth;
                final double pad = (width * 0.05).clamp(12, 24);
                final double artWidth =
                    ((width * 0.625 - 2 * pad) *
                            PremiumShowcaseArt.bySlot[slot]!.ratio)
                        .clamp(0, width - 2 * pad);
                return ColoredBox(
                  color: context.colors.backgroundPrimary,
                  child: Padding(
                    padding: EdgeInsets.all(pad),
                    child: Center(
                      child: SizedBox(
                        width: artWidth,
                        child: PremiumStorePerkArt(
                          slot: slot,
                          customUrl: customUrl,
                          placeholderIcon: icon,
                          badge: badge,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: PremiumStoreCard.surfaceColor(context),
                border: Border(
                  top: BorderSide(
                    color: context.colors.backgroundModifierAccent,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                child: MergeSemantics(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: PhosphorIcon(
                          icon,
                          size: 22,
                          color: PremiumStorePageScope.iconColorOf(context),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              caption,
                              style: context.textStyles.display.copyWith(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                                color: context.colors.textPrimary,
                              ),
                            ),
                            if (free != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                '${l10n.premiumFreeColumn} $free',
                                style: context.textStyles.display.copyWith(
                                  fontSize: 14,
                                  height: 1.45,
                                  color: context.colors.textTertiary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
