import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_plan_offer.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';

const String _kPriceToken = '\u0000';

class PremiumStorePlanCard extends StatelessWidget {
  const PremiumStorePlanCard({
    super.key,
    required this.plan,
    required this.wide,
  });

  final PremiumPlanOffer plan;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final double pageWidth = PremiumStorePageScope.sizeOf(context).width;
    final double priceSize = pageWidth <= 256
        ? 26
        : (25.6 + pageWidth * 0.01).clamp(30, 36);
    final String? price = plan.price;
    final String template = plan.priceTemplate(_kPriceToken);
    final int split = template.indexOf(_kPriceToken);
    final String before = split < 0 ? '' : template.substring(0, split);
    final String after = split < 0
        ? ''
        : template.substring(split + _kPriceToken.length);
    final TextStyle periodStyle = context.textStyles.display.copyWith(
      fontSize: priceSize / 2,
      fontWeight: FontWeight.w600,
      height: 1.15,
      color: context.colors.textTertiary,
    );
    final TextStyle amountStyle = context.textStyles.display.copyWith(
      fontSize: priceSize,
      fontWeight: FontWeight.w700,
      height: 1.15,
      color: context.colors.textPrimary,
    );
    final String? note = plan.note;
    final bool showNote = note != null || wide;

    return Padding(
      padding: wide
          ? const EdgeInsets.fromLTRB(24, 24, 24, 20)
          : const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              plan.name,
              style: context.textStyles.display.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                height: 1.4,
                color: context.colors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Visibility(
            visible: price != null,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: Semantics(
              label: price == null
                  ? null
                  : template.replaceAll(_kPriceToken, price),
              excludeSemantics: true,
              child: Wrap(
                spacing: 3,
                crossAxisAlignment: WrapCrossAlignment.end,
                children: [
                  if (before.trim().isNotEmpty)
                    Text(before.trim(), style: periodStyle),
                  Text(price ?? '...', style: amountStyle),
                  if (after.trim().isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(bottom: priceSize * 0.08),
                      child: Text(after.trim(), style: periodStyle),
                    ),
                ],
              ),
            ),
          ),
          if (showNote) ...[
            const SizedBox(height: 4),
            Expanded(
              flex: wide ? 1 : 0,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 14 * 2.7),
                child: Text(
                  note ?? '',
                  style: context.textStyles.display.copyWith(
                    fontSize: 14,
                    height: 1.35,
                    color: context.colors.textSecondary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ] else
            const SizedBox(height: 4),
          PremiumStoreButton(
            label: plan.buttonLabel,
            primary: plan.primary,
            onPressed: plan.onPressed,
            isLoading: plan.loading,
          ),
        ],
      ),
    );
  }
}
