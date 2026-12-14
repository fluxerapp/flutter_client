import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_preferences_provider.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_attribution.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/features/emoji/presentation/widgets/emoji_info_preview.dart';
import 'package:fluxer_app/features/emoji/providers/emoji_info_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/bottom_sheet_avatar.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/search_provider/menu_items.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_app/shared/widgets/unicode_emoji_widget.dart';

const double _kEmojiPreviewSize = 36.7;
const double _kCardWidth = 320;
const double _kCardPadding = 14;
const double _kCardPreviewSize = 48;

const Color kEmojiInfoScrimColor = Color(0xB0000000);

class EmojiInfoBottomSheet {
  EmojiInfoBottomSheet._();

  static Future<void> show(
    BuildContext context, {
    required EmojiInfoData emoji,
  }) {
    FluxerHaptics.medium();
    return FluxerBottomSheet.show<void>(
      context,
      barrierColor: usesDesktopPointerUi(context) ? null : kEmojiInfoScrimColor,
      desktop: const FluxerDesktopPresentation(
        surface: FluxerDesktopSurface.popout,
        width: _kCardWidth,
        placement: FluxerDesktopPlacement.rightStart,
      ),
      builder: (sheetContext, close) {
        return _EmojiInfoBottomSheetContent(
          emoji: emoji,
          runOnHost: (SearchProviderHostTask task) {
            close();
            if (context.mounted) {
              unawaited(task(context));
            }
          },
        );
      },
    );
  }
}

void openEmojiInfoBottomSheet(
  BuildContext context, {
  required EmojiInfoData emoji,
}) {
  unawaited(EmojiInfoBottomSheet.show(context, emoji: emoji));
}

Future<void> showMessageEmojiInfo(
  BuildContext context, {
  required EmojiInfoData emoji,
}) {
  FocusManager.instance.primaryFocus?.unfocus();
  return EmojiInfoBottomSheet.show(context, emoji: emoji);
}

class _EmojiInfoBottomSheetContent extends ConsumerWidget {
  const _EmojiInfoBottomSheetContent({
    required this.emoji,
    required this.runOnHost,
  });

  final EmojiInfoData emoji;
  final SearchProviderHostRunner runOnHost;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layout = context.layout;
    final l10n = FluxerLocalizations.of(context);
    final resolvedAsync = ref.watch(emojiInfoResolvedProvider(emoji));
    final favoriteKeys =
        ref.watch(favoriteEmojiKeysProvider).value ?? const <String>[];

    final resolved =
        resolvedAsync.value ??
        const EmojiInfoResolved(
          attribution: EmojiAttribution(
            type: EmojiAttributionType.defaultEmoji,
          ),
        );
    final favoriteKey = resolved.favoriteKey;
    final isFavorite =
        favoriteKey != null && favoriteKeys.contains(favoriteKey);

    final EmojiEntry? toneEntry = emoji.unicodeEntry;
    final bool showSkinTones = toneEntry != null && toneEntry.hasDiversity;

    final bool card =
        FluxerDesktopSurfaceScope.maybeOf(context) ==
        FluxerDesktopSurface.popout;
    final String description = emojiAttributionDescription(
      l10n,
      resolved.attribution,
    );
    final Guild? guild = resolved.attribution.guild;
    final Widget? favoriteButton = favoriteKey == null
        ? null
        : isFavorite
        ? FluxerButton.secondary(
            label: l10n.emojiInfoRemoveFromFavorites,
            size: FluxerButtonSize.small,
            onPressed: () => _toggleFavorite(ref, favoriteKey),
          )
        : FluxerButton.primary(
            label: l10n.emojiInfoAddToFavorites,
            size: FluxerButtonSize.small,
            onPressed: () => _toggleFavorite(ref, favoriteKey),
          );

    if (card) {
      return _buildCard(
        context,
        description: description,
        guild: guild,
        isVerified: resolved.attribution.isVerified,
        toneEntry: showSkinTones ? toneEntry : null,
        favoriteButton: favoriteButton,
      );
    }

    final String? customId = emoji.isCustom ? emoji.id : null;
    final List<Widget> reverseSearchItems = customId == null
        ? const <Widget>[]
        : buildSearchProviderSheetItems(
            mode: SearchProviderMode.image,
            category: ref.watch(
              advancedPreferencesProvider.select(
                (AdvancedPreferencesState state) =>
                    state.searchEngines.reverseImage,
              ),
            ),
            defaultLabel: l10n.chatMediaReverseImageSearch,
            icon: PhosphorIconsBold.magnifyingGlass,
            query: FluxerMediaUrl.customEmoji(
              id: customId,
              animated: emoji.animated,
            ),
            runOnHost: runOnHost,
          );

    return Padding(
      padding: EdgeInsets.fromLTRB(layout.s4, 0, layout.s4, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 2, top: 2),
                child: EmojiInfoPreview(emoji: emoji, size: _kEmojiPreviewSize),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        emoji.displayName,
                        style: context.textStyles.heading.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: context.colors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: 16,
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (guild != null) ...[
            SizedBox(height: layout.s4),
            Divider(color: context.colors.borderColor, height: 1),
            SizedBox(height: layout.s4),
            Semantics(
              header: true,
              child: Text(
                l10n.emojiInfoFromHeader,
                style: context.textStyles.label.copyWith(
                  color: context.colors.textPrimaryMuted,
                ),
              ),
            ),
            SizedBox(height: layout.s3),
            _GuildSourceRow(
              guild: guild,
              l10n: l10n,
              isVerified: resolved.attribution.isVerified,
            ),
          ],
          if (showSkinTones) ...[
            SizedBox(height: layout.s4),
            _SkinToneRow(entry: toneEntry),
          ],
          if (favoriteButton != null) ...[
            SizedBox(height: layout.s4),
            Divider(color: context.colors.borderColor, height: 1),
            SizedBox(height: layout.s4),
            favoriteButton,
          ],
          if (reverseSearchItems.isNotEmpty) ...[
            SizedBox(height: layout.s4),
            FluxerMenuGroup(children: reverseSearchItems),
          ],
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String description,
    required Guild? guild,
    required bool isVerified,
    required EmojiEntry? toneEntry,
    required Widget? favoriteButton,
  }) {
    final colors = context.colors;
    final l10n = FluxerLocalizations.of(context);
    final BorderSide divider = BorderSide(
      color: colors.backgroundModifierAccent,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(_kCardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EmojiInfoPreview(emoji: emoji, size: _kCardPreviewSize),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        emoji.displayName,
                        style: context.textStyles.label.copyWith(
                          fontSize: 15,
                          height: 1.25,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: 13,
                        height: 1.4,
                        fontWeight: FontWeight.w400,
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (guild != null)
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.textPrimary.withValues(alpha: 0.04),
              border: Border(top: divider),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _kCardPadding,
                vertical: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.emojiInfoFromHeader,
                      style: context.textStyles.label.copyWith(
                        fontSize: 12,
                        height: 1.25,
                        fontWeight: FontWeight.w600,
                        color: colors.textPrimaryMuted,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _GuildSourceRow(
                    guild: guild,
                    l10n: l10n,
                    isVerified: isVerified,
                    compact: true,
                  ),
                ],
              ),
            ),
          ),
        if (toneEntry != null || favoriteButton != null)
          DecoratedBox(
            decoration: BoxDecoration(border: Border(top: divider)),
            child: Padding(
              padding: const EdgeInsets.all(_kCardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (toneEntry != null) _SkinToneRow(entry: toneEntry),
                  if (toneEntry != null && favoriteButton != null)
                    const SizedBox(height: 12),
                  ?favoriteButton,
                ],
              ),
            ),
          ),
      ],
    );
  }
}

void _toggleFavorite(WidgetRef ref, String favoriteKey) {
  FluxerHaptics.selection();
  unawaited(ref.read(favoriteEmojiKeysProvider.notifier).toggle(favoriteKey));
}

class _SkinToneRow extends ConsumerWidget {
  const _SkinToneRow({required this.entry});

  final EmojiEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String selected = ref.watch(emojiSkinToneProvider).value ?? '';
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        for (final String tone in <String>['', ...kSkinToneSurrogates])
          Semantics(
            button: true,
            selected: tone == selected,
            inMutuallyExclusiveGroup: true,
            label: skinToneSemanticLabel(l10n, tone),
            onTap: () => _selectTone(ref, tone),
            excludeSemantics: true,
            child: FluxerGestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _selectTone(ref, tone),
              child: Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone == selected
                      ? context.colors.backgroundModifierSelected
                      : null,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: UnicodeEmojiWidget(
                  emoji: EmojiRegistry.resolveSkinToneSurrogates(entry, tone),
                  size: 32,
                ),
              ),
            ),
          ),
      ],
    );
  }

  void _selectTone(WidgetRef ref, String tone) {
    FluxerHaptics.selection();
    unawaited(ref.read(emojiSkinToneProvider.notifier).set(tone));
  }
}

class _GuildSourceRow extends StatelessWidget {
  const _GuildSourceRow({
    required this.guild,
    required this.l10n,
    required this.isVerified,
    this.compact = false,
  });

  final Guild guild;
  final FluxerLocalizations l10n;
  final bool isVerified;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final subtitle = guild.isDiscoverable
        ? l10n.emojiInfoDiscoverableCommunity
        : l10n.emojiInfoPrivateCommunity;

    return Row(
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: GuildBottomSheetAvatar(guild: guild),
        ),
        SizedBox(width: compact ? 10 : layout.s3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      guild.name,
                      style: context.textStyles.label.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: compact ? FontWeight.w600 : FontWeight.w700,
                        fontSize: compact ? 14 : null,
                        height: compact ? 1.25 : null,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isVerified) ...[
                    SizedBox(width: layout.s1),
                    Tooltip(
                      message: l10n.emojiInfoVerifiedCommunity,
                      child: Icon(
                        PhosphorIconsFill.sealCheck,
                        size: 16,
                        color: context.colors.textPrimary,
                      ),
                    ),
                  ],
                ],
              ),
              SizedBox(height: compact ? 2 : layout.s1_5),
              Text(
                subtitle,
                maxLines: compact ? 1 : null,
                overflow: compact ? TextOverflow.ellipsis : null,
                style: compact
                    ? context.textStyles.bodySmall.copyWith(
                        fontSize: 12,
                        height: 1.25,
                        color: context.colors.textPrimaryMuted,
                      )
                    : context.textStyles.bodySmall.copyWith(
                        color: context.colors.textSecondary,
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
