import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_perk.dart';
import 'package:fluxer_app/features/settings/domain/premium_perk_row.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_slot.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/extra_card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/grid.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/number_card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/section_heading.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/showcase_card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/tag_footnote.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_formatting.dart';
import 'package:fluxer_app/features/settings/utils/commerce/premium_perk_rows.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/constants.dart';

class PremiumStorePerks extends ConsumerStatefulWidget {
  const PremiumStorePerks({super.key});

  @override
  ConsumerState<PremiumStorePerks> createState() => _PremiumStorePerksState();
}

class _PremiumStorePerksState extends ConsumerState<PremiumStorePerks> {
  static const Map<PremiumShowcaseSlot, IconData> _kShowcaseIcons = {
    PremiumShowcaseSlot.expressions: PhosphorIconsFill.smiley,
    PremiumShowcaseSlot.profile: PhosphorIconsFill.userCircle,
    PremiumShowcaseSlot.stream: PhosphorIconsFill.monitor,
    PremiumShowcaseSlot.upload: PhosphorIconsFill.paperclip,
  };
  static const Cubic _kEase = Cubic(0.22, 1, 0.36, 1);

  final GlobalKey _footnoteKey = GlobalKey();

  void _jumpToFootnote() {
    final BuildContext? target = _footnoteKey.currentContext;
    if (target == null) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      alignment: 0.5,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 300),
      curve: _kEase,
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool ios = defaultTargetPlatform == TargetPlatform.iOS;
    final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
    final List<PremiumPerkRow> rows = premiumPerkRows(
      l10n: l10n,
      limits: info.limits,
      ios: ios,
      favoritesEnabled: ref.watch(favoritesEnabledProvider),
      uniqueUsernames: info.uniqueUsernames,
      selfHosted: info.selfHosted,
    );
    final Map<PremiumPerk, PremiumPerkRow> byPerk = {
      for (final PremiumPerkRow row in rows) row.perk: row,
    };
    final List<PremiumShowcaseSlot> showcases = PremiumShowcaseSlot.values
        .where(info.showsShowcase)
        .toList();
    final Set<PremiumPerk> shown = {
      for (final PremiumShowcaseSlot slot in showcases) slot.perk,
    };
    final List<PremiumPerkRow> numbers = rows
        .where((row) => row.numeric && !shown.contains(row.perk))
        .toList();
    final List<PremiumPerkRow> extras = rows
        .where((row) => !row.numeric && !shown.contains(row.perk))
        .toList();
    if (rows.isEmpty) {
      return const SizedBox.shrink();
    }
    final VideoQualityCaps streamCaps = premiumVideoCaps(
      info.limits,
      premium: true,
    );
    final String resolution = formatPremiumVideoResolution(
      streamCaps.screenShareMaxHeight,
    );
    final String fps = formatPremiumCount(
      streamCaps.screenShareMaxFrameRate,
      l10n.localeName,
    );
    final String uploadSize = formatPremiumFileSize(
      info.limits.premium(LimitKeys.maxAttachmentFileSize),
    );
    final double page = PremiumStorePageScope.sizeOf(context).width;
    final int wideColumns = page >= 960
        ? 4
        : page >= 480
        ? 2
        : 1;
    final int numberColumns = numbers.length == 4
        ? wideColumns
        : page >= 768
        ? 3
        : page >= 480
        ? 2
        : 1;
    final int extraColumns = wideColumns;
    final bool tagFootnote = extras.any(
      (row) => row.perk == PremiumPerk.customTag,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PremiumStoreSectionHeading(
          l10n.premiumPageAddsTitle(info.premiumProductName),
        ),
        if (showcases.isNotEmpty)
          PremiumStoreGrid(
            columns: page >= 640 ? 2 : 1,
            children: [
              for (final PremiumShowcaseSlot slot in showcases)
                PremiumStoreShowcaseCard(
                  slot: slot,
                  customUrl: info.showcaseUrl(slot),
                  icon: _kShowcaseIcons[slot]!,
                  free: byPerk[slot.perk]?.free,
                  caption: switch (slot) {
                    PremiumShowcaseSlot.expressions =>
                      l10n.storePlutoniumCompareCustomEmoji,
                    PremiumShowcaseSlot.profile =>
                      l10n.storePlutoniumCompareAvatar,
                    PremiumShowcaseSlot.stream =>
                      ios
                          ? l10n.premiumPageShowcaseStreamIos(resolution, fps)
                          : l10n.premiumPageShowcaseStream(resolution, fps),
                    PremiumShowcaseSlot.upload =>
                      l10n.premiumPageShowcaseUpload(uploadSize),
                  },
                  badge: l10n.premiumPageStreamBadge(resolution, fps),
                ),
            ],
          ),
        if (numbers.isNotEmpty) ...[
          const SizedBox(height: 16),
          PremiumStoreGrid(
            columns: numberColumns,
            children: [
              for (final PremiumPerkRow row in numbers)
                PremiumStoreNumberCard(row: row),
            ],
          ),
        ],
        if (extras.isNotEmpty) ...[
          const SizedBox(height: 16),
          PremiumStoreGrid(
            columns: extraColumns,
            children: [
              for (final PremiumPerkRow row in extras)
                PremiumStoreExtraCard(
                  row: row,
                  onFootnote: row.perk == PremiumPerk.customTag
                      ? _jumpToFootnote
                      : null,
                ),
            ],
          ),
        ],
        if (tagFootnote)
          KeyedSubtree(
            key: _footnoteKey,
            child: PremiumStoreTagFootnote(info: info, ios: ios),
          ),
      ],
    );
  }
}
