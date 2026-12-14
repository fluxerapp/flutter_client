import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_plan_offer.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/plan_card.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStorePlansPanel extends StatelessWidget {
  const PremiumStorePlansPanel({
    required this.yearly,
    required this.monthly,
    this.foot = const [],
    super.key,
  });

  final PremiumPlanOffer yearly;
  final PremiumPlanOffer monthly;
  final List<Widget> foot;

  @override
  Widget build(BuildContext context) {
    final bool twoUp = PremiumStorePageScope.sizeOf(context).width >= 512;
    final BorderSide edge = BorderSide(
      color: context.colors.backgroundModifierAccent,
    );
    final Widget yearlyCard = PremiumStorePlanCard(plan: yearly, wide: twoUp);
    final Widget monthlyCard = PremiumStorePlanCard(plan: monthly, wide: twoUp);
    return PremiumStorePanelFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (twoUp)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: yearlyCard),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: context.colors.backgroundModifierAccent,
                  ),
                  Expanded(child: monthlyCard),
                ],
              ),
            )
          else ...[
            yearlyCard,
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: edge)),
              child: monthlyCard,
            ),
          ],
          if (foot.isNotEmpty)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(top: edge)),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: foot,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
