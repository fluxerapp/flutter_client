import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreFinePrint extends StatelessWidget {
  const PremiumStoreFinePrint({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: DefaultTextStyle.merge(
        textAlign: TextAlign.center,
        style: styleOf(context),
        child: child,
      ),
    );
  }

  static TextStyle styleOf(BuildContext context) {
    return context.textStyles.display.copyWith(
      fontSize: 13,
      color: context.colors.textTertiary,
    );
  }
}
