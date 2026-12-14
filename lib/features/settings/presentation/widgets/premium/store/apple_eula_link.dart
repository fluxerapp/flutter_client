import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/fine_print.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreAppleEulaLink extends StatelessWidget {
  const PremiumStoreAppleEulaLink({super.key});

  static const String _kUrl =
      'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FluxerTextLink(
        text: FluxerLocalizations.of(context).storePlutoniumAppleEula,
        url: _kUrl,
        style: PremiumStoreFinePrint.styleOf(context),
        color: context.colors.textSecondary,
        underline: true,
      ),
    );
  }
}
