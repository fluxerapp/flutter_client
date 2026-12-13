import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_tier_limits.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/free_group.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/grid.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/section_heading.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart';

class PremiumStoreFree extends ConsumerWidget {
  const PremiumStoreFree({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final PremiumTierLimits limits = info.limits;
    final String locale = l10n.localeName;
    String number(int value) => formatPremiumCount(value, locale);
    final int communities = limits.free(LimitKeys.maxGuilds);
    final int messageLength = limits.free(LimitKeys.maxMessageLength);
    final int emojis = limits.free(LimitKeys.maxGuildEmojis);
    final int stickers = limits.free(LimitKeys.maxGuildStickers);
    final int roles = limits.free(LimitKeys.maxGuildRoles);
    final int channels = limits.free(LimitKeys.maxGuildChannels);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PremiumStoreSectionHeading(l10n.premiumPageFreeTitle),
        PremiumStoreGrid(
          columns: PremiumStorePageScope.sizeOf(context).width >= 640 ? 2 : 1,
          children: [
            PremiumStoreFreeGroup(
              title: l10n.premiumPageFreeAccountTitle,
              items: [
                l10n.premiumPageFreeCommunities(
                  communities,
                  number(communities),
                ),
                l10n.premiumPageShowcaseUpload(
                  formatPremiumFileSize(
                    limits.free(LimitKeys.maxAttachmentFileSize),
                  ),
                ),
                l10n.premiumPageFreeMessageLength(
                  messageLength,
                  number(messageLength),
                ),
                l10n.premiumPageFreeCalls,
                l10n.storePlutoniumCompareAnimatedEmoji,
                l10n.storePlutoniumCompareThemes,
              ],
            ),
            PremiumStoreFreeGroup(
              title: l10n.premiumPageFreeCommunityTitle,
              items: [
                l10n.premiumPageFreeEmojis(emojis, number(emojis)),
                l10n.premiumPageFreeStickers(stickers, number(stickers)),
                l10n.premiumPageFreeRoleIcons,
                l10n.premiumPageFreeAnimatedIcon,
                l10n.premiumPageFreeRoles(roles, number(roles)),
                l10n.premiumPageFreeChannels(channels, number(channels)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.premiumPageFreeNoBoosts(info.premiumProductName),
          textAlign: TextAlign.center,
          style: context.textStyles.display.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
