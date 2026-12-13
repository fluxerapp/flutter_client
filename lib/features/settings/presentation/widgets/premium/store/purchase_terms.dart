import 'package:fluxer_app/core/instance/legal_links.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/fine_print.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStorePurchaseTerms extends StatelessWidget {
  const PremiumStorePurchaseTerms({super.key});

  @override
  Widget build(BuildContext context) {
    final TextStyle style = PremiumStoreFinePrint.styleOf(context);
    return InstanceLegalAgreementText(
      message: FluxerLocalizations.of(context).premiumDisclaimerAgreement,
      baseStyle: style,
      linkStyle: style.copyWith(
        color: context.colors.textSecondary,
        decoration: TextDecoration.underline,
      ),
    );
  }
}
