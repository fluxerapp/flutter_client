import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreHeroInfoLink extends StatelessWidget {
  const PremiumStoreHeroInfoLink._({required this.info, required this.url});

  static Widget? forInfo(PremiumPageInfo info) {
    final String? url = info.premiumInfoUrl;
    if (!info.selfHosted || !info.purchasesVisible || url == null) {
      return null;
    }
    return PremiumStoreHeroInfoLink._(info: info, url: url);
  }

  final PremiumPageInfo info;
  final String url;

  @override
  Widget build(BuildContext context) {
    final Color ink = PremiumStorePageScope.paletteOf(context).bandInkMuted;
    return FluxerTextLink(
      text: FluxerLocalizations.of(
        context,
      ).premiumPagePremiumInfoLink(info.premiumProductName),
      url: url,
      color: ink,
      underline: true,
      style: context.textStyles.display.copyWith(
        fontSize: PremiumStorePageScope.sizeOf(context).width <= 352 ? 16 : 17,
        height: 1.55,
        color: ink,
      ),
    );
  }
}
