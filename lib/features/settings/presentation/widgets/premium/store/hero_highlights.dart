import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_tier_limits.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/constants.dart';

class PremiumStoreHeroHighlights extends ConsumerWidget {
  const PremiumStoreHeroHighlights({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final PremiumTierLimits limits = info.limits;
    bool premiumOnly(String key) =>
        limits.premiumHas(key) && !limits.freeHas(key);
    bool raised(String key) => limits.premium(key) > limits.free(key);
    final int messageLength = limits.premium(LimitKeys.maxMessageLength);
    final List<(IconData, String)> items = [
      if (premiumOnly(LimitKeys.featureGlobalExpressions))
        (PhosphorIconsFill.smiley, l10n.storePlutoniumHighlightEmoji),
      if (premiumOnly(LimitKeys.featureAnimatedAvatar))
        (PhosphorIconsFill.userCircle, l10n.storePlutoniumHighlightProfile),
      if (raised(LimitKeys.maxAttachmentFileSize))
        (
          PhosphorIconsFill.paperclip,
          l10n.premiumPageSummaryFiles(
            formatPremiumFileSize(
              limits.premium(LimitKeys.maxAttachmentFileSize),
            ),
          ),
        ),
      if (raised(LimitKeys.maxMessageLength))
        (
          PhosphorIconsFill.chatCenteredText,
          l10n.premiumPageSummaryMessages(
            messageLength,
            formatPremiumCount(messageLength, l10n.localeName),
          ),
        ),
      if (premiumOnly(LimitKeys.featurePerGuildProfiles))
        (
          PhosphorIconsFill.usersThree,
          l10n.storePlutoniumHighlightCommunityProfile,
        ),
    ];
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool compact = PremiumStorePageScope.sizeOf(context).width <= 352;
        return PremiumStoreCard(
          child: Padding(
            padding: compact
                ? const EdgeInsets.all(16)
                : const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.premiumPageSummaryLead(info.productName),
                    textAlign: TextAlign.center,
                    style: context.textStyles.display.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (int i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  _Highlight(icon: items[i].$1, label: items[i].$2),
                ],
                const SizedBox(height: 14),
                Text(
                  l10n.storePlutoniumHighlightsMore,
                  textAlign: TextAlign.center,
                  style: context.textStyles.display.copyWith(
                    fontSize: 14,
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Highlight extends StatelessWidget {
  const _Highlight({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PhosphorIcon(
          icon,
          size: 22,
          color: PremiumStorePageScope.iconColorOf(context),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: context.textStyles.display.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              height: 1.4,
              color: context.colors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
