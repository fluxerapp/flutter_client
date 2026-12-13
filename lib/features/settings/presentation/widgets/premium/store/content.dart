import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreContent extends StatelessWidget {
  const PremiumStoreContent({
    required this.child,
    this.maxWidth,
    this.top = 0,
    this.bottom = 0,
    super.key,
  });

  final Widget child;
  final double? maxWidth;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double gutter = PremiumStorePageScope.gutterFor(width);
        final double limit =
            maxWidth ?? PremiumStorePageScope.contentMaxFor(width);
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: limit),
            child: Padding(
              padding: EdgeInsets.fromLTRB(gutter, top, gutter, bottom),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
