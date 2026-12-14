import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_perk_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PremiumStoreNumberCard extends StatelessWidget {
  const PremiumStoreNumberCard({required this.row, super.key});

  static const double _kValueShare = 0.45;

  final PremiumPerkRow row;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double page = PremiumStorePageScope.sizeOf(context).width;
    final bool stacked = page >= 480 || page <= 256;
    final double valueSize = (20 + page * 0.008).clamp(24, 32);
    final Widget icon = PhosphorIcon(
      row.icon,
      size: 22,
      color: PremiumStorePageScope.iconColorOf(context),
    );
    final Widget value = Text(
      row.premium!,
      textAlign: stacked ? TextAlign.start : TextAlign.end,
      style: context.textStyles.display.copyWith(
        fontSize: valueSize,
        fontWeight: FontWeight.w700,
        height: 1.1,
        color: context.colors.textPrimary,
      ),
    );
    final Widget label = Text(
      row.label,
      style: context.textStyles.display.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: context.colors.textPrimary,
      ),
    );
    final Widget free = Text(
      '${l10n.premiumFreeColumn} ${row.free}',
      style: context.textStyles.display.copyWith(
        fontSize: 14,
        height: 1.45,
        color: context.colors.textTertiary,
      ),
    );
    return MergeSemantics(
      child: PremiumStoreCard(
        child: Padding(
          padding: stacked
              ? const EdgeInsets.fromLTRB(20, 18, 20, 20)
              : const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: icon,
                    ),
                    const SizedBox(height: 12),
                    value,
                    const SizedBox(height: 4),
                    label,
                    const Spacer(),
                    const SizedBox(height: 8),
                    free,
                  ],
                )
              : Row(
                  children: [
                    icon,
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [label, free],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth:
                            (page - PremiumStorePageScope.gutterFor(page) * 2) *
                            _kValueShare,
                      ),
                      child: value,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
