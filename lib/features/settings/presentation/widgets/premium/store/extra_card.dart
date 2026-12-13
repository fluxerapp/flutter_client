import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_perk_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreExtraCard extends StatelessWidget {
  const PremiumStoreExtraCard({super.key, required this.row, this.onFootnote});

  final PremiumPerkRow row;
  final VoidCallback? onFootnote;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool stacked = PremiumStorePageScope.sizeOf(context).width >= 480;
    final TextStyle labelStyle = context.textStyles.display.copyWith(
      fontSize: 15,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: context.colors.textPrimary,
    );
    final Widget label = onFootnote == null
        ? Text(row.label, style: labelStyle)
        : Text.rich(
            TextSpan(
              style: labelStyle,
              children: [
                TextSpan(text: row.label),
                WidgetSpan(
                  alignment: PlaceholderAlignment.top,
                  child: Semantics(
                    link: true,
                    label: l10n.premiumPageTagFootnoteMarker,
                    excludeSemantics: true,
                    onTap: onFootnote,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onFootnote,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 1),
                        child: Text(
                          '*',
                          style: labelStyle.copyWith(
                            fontSize: 12,
                            color: PremiumStorePageScope.iconColorOf(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
    final Widget icon = PhosphorIcon(
      row.icon,
      size: 22,
      color: PremiumStorePageScope.iconColorOf(context),
    );
    return PremiumStoreCard(
      child: Padding(
        padding: stacked
            ? const EdgeInsets.symmetric(horizontal: 20, vertical: 18)
            : const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: stacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [icon, const SizedBox(height: 10), label],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  icon,
                  const SizedBox(width: 12),
                  Expanded(child: label),
                ],
              ),
      ),
    );
  }
}
