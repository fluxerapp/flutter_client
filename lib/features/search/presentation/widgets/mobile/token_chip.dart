import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/features/search/utils/privacy.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_app/shared/utils/mention_display_utils.dart';

class ChannelSearchTokenChip extends ConsumerWidget {
  const ChannelSearchTokenChip({
    required this.token,
    required this.guildId,
    this.onRemove,
    super.key,
  });

  final SearchToken token;
  final String? guildId;
  final VoidCallback? onRemove;

  String _valueLabel(WidgetRef ref, FluxerLocalizations l10n) {
    switch (token.kind) {
      case SearchTokenKind.from:
      case SearchTokenKind.mentions:
        final GuildUserDisplay? display = ref
            .watch(guildUserDisplayProvider((token.value, guildId)))
            .value;
        final String name =
            display?.displayName ??
            token.label ??
            shortMentionWireIdFallback(token.value);
        final bool hidePersonalInformation = ref.watch(
          streamerModeProvider.select(
            (StreamerModeState state) => state.shouldHidePersonalInformation,
          ),
        );
        return hidePersonalInformation
            ? truncateNameForStreamerMode(name)
            : name;
      case SearchTokenKind.channel:
        final String? name = ref
            .watch(channelByIdProvider(token.value))
            .value
            ?.name;
        return '#${name ?? token.label ?? shortMentionWireIdFallback(token.value)}';
      case SearchTokenKind.has:
        final MessageSearchContentFilter? filter =
            MessageSearchContentFilter.fromHasValue(token.value);
        return filter == null ? token.value : searchContentLabel(l10n, filter);
      case SearchTokenKind.pinned:
        return token.value == 'false'
            ? l10n.channelDetailsSearchPinnedFalse
            : l10n.channelDetailsSearchPinnedTrue;
      case SearchTokenKind.authorType:
        return searchAuthorTypeLabel(l10n, token.value);
      case SearchTokenKind.before:
      case SearchTokenKind.during:
      case SearchTokenKind.after:
        return token.value;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String value = _valueLabel(ref, l10n);
    final TextStyle base = context.textStyles.label;
    final Widget label = Text.rich(
      TextSpan(
        children: <InlineSpan>[
          TextSpan(
            text: '${token.kind.key}: ',
            style: base.copyWith(color: colors.textSecondary),
          ),
          TextSpan(
            text: value,
            style: base.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    final VoidCallback? remove = onRemove;
    return Semantics(
      container: true,
      label: '${token.kind.key}: $value',
      child: Container(
        constraints: const BoxConstraints(maxWidth: 220, minHeight: 26),
        padding: EdgeInsetsDirectional.only(
          start: 8,
          end: remove == null ? 8 : 2,
        ),
        decoration: BoxDecoration(
          color: colors.brandPrimary.withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Flexible(child: ExcludeSemantics(child: label)),
            if (remove != null)
              Semantics(
                button: true,
                label: MaterialLocalizations.of(context).deleteButtonTooltip,
                child: FluxerGestureDetector(
                  key: ValueKey<String>(
                    'search-token-remove-${token.signature}',
                  ),
                  behavior: HitTestBehavior.opaque,
                  onTap: remove,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    child: PhosphorIcon(
                      PhosphorIconsBold.x,
                      size: 12,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
