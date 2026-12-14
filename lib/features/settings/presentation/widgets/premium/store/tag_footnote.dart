import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreTagFootnote extends StatelessWidget {
  const PremiumStoreTagFootnote({
    super.key,
    required this.info,
    required this.ios,
  });

  final PremiumPageInfo info;
  final bool ios;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle muted = context.textStyles.display.copyWith(
      fontSize: 13,
      color: context.colors.textTertiary,
    );
    final String? visionaryUrl = ios ? null : info.helpArticleUrl('visionary');
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PremiumStorePanelFrame.kWidth,
          ),
          child: Text.rich(
            TextSpan(
              style: muted,
              children: [
                TextSpan(text: '* ${l10n.premiumPageTagFootnoteTags}'),
                if (visionaryUrl != null) ...[
                  TextSpan(
                    text:
                        ' ${l10n.premiumPageTagFootnoteVisionary(info.productName)} ',
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: MediaQuery.withNoTextScaling(
                      child: FluxerTextLink(
                        text: l10n.storePlutoniumLearnVisionary,
                        url: visionaryUrl,
                        style: muted,
                        color: context.colors.textTertiary,
                        underline: true,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
