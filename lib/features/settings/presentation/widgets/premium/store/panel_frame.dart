import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/overlap.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStorePanelFrame extends StatelessWidget {
  const PremiumStorePanelFrame({required this.child, super.key});

  static const double kWidth = 704;
  static const double kOverlap = 48;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double gutter = PremiumStorePageScope.gutterFor(
      PremiumStorePageScope.sizeOf(context).width,
    );
    return PremiumStoreOverlap(
      overlap: kOverlap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: gutter),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kWidth),
            child: PremiumStoreCard(child: child),
          ),
        ),
      ),
    );
  }
}
