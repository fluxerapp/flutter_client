import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/domain/premium_plan_offer.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/fine_print.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStorePlanBar extends StatelessWidget {
  const PremiumStorePlanBar({
    required this.yearly,
    required this.monthly,
    this.yearlyTag,
    this.finePrint,
    super.key,
  });

  static const double _kGap = 12;
  static const double _kTagOffset = 9;
  static const double _kMaxPageShare = 0.5;

  final PremiumPlanOffer yearly;
  final PremiumPlanOffer monthly;
  final String? yearlyTag;
  final Widget? finePrint;

  @override
  Widget build(BuildContext context) {
    final Size page = PremiumStorePageScope.sizeOf(context);
    final double pageWidth = page.width;
    final double gutter = PremiumStorePageScope.gutterFor(pageWidth);
    final double bottom = MediaQuery.paddingOf(context).bottom;
    final String? yearlyTag = this.yearlyTag;
    final Widget? finePrint = this.finePrint;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: PremiumStoreCard.surfaceColor(context),
        border: Border(
          top: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: PremiumStorePanelFrame.kWidth,
            maxHeight: page.height * _kMaxPageShare,
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(gutter, 14, gutter, 12 + bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _PlanButton(plan: yearly, tag: yearlyTag),
                          if (yearlyTag != null)
                            PositionedDirectional(
                              top: -_kTagOffset,
                              end: 10,
                              child: ExcludeSemantics(
                                child: _SavingTag(yearlyTag),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: _kGap),
                    Expanded(child: _PlanButton(plan: monthly)),
                  ],
                ),
                if (finePrint != null) PremiumStoreFinePrint(child: finePrint),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PlanButton extends StatelessWidget {
  const _PlanButton({required this.plan, this.tag});

  final PremiumPlanOffer plan;
  final String? tag;

  @override
  Widget build(BuildContext context) {
    final String? price = plan.price;
    final String? priceLine = price == null ? null : plan.priceTemplate(price);
    return PremiumStoreButton(
      label: plan.name,
      detail: priceLine,
      semanticLabel: [plan.buttonLabel, ?priceLine, ?tag].join(', '),
      primary: plan.primary,
      onPressed: plan.onPressed,
      isLoading: plan.loading,
    );
  }
}

class _SavingTag extends StatelessWidget {
  const _SavingTag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final PremiumPagePalette palette = PremiumStorePageScope.paletteOf(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.bandTop(Theme.of(context).brightness),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: PremiumStoreCard.surfaceColor(context)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          text,
          maxLines: 1,
          style: context.textStyles.display.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            height: 1.3,
            color: palette.bandInk,
          ),
        ),
      ),
    );
  }
}
