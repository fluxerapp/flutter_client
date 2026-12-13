import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreSectionHeading extends StatelessWidget {
  const PremiumStoreSectionHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final double size =
        (20.8 + PremiumStorePageScope.sizeOf(context).width * 0.006).clamp(
          24,
          30,
        );
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Semantics(
        header: true,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: context.textStyles.display.copyWith(
            fontSize: size,
            fontWeight: FontWeight.w700,
            height: 1.2,
            letterSpacing: size * -0.01,
          ),
        ),
      ),
    );
  }
}
