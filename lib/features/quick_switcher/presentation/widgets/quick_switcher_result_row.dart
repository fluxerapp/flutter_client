import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_avatar.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/navigation_item_semantics.dart';

const double _kLeadingSlotSize = 32;
const double _kAvatarRenderSize = 24;
const double _kChannelIconSize = 28;
const double _kPhosphorIconSize = 28;

class QuickSwitcherResultRow extends StatelessWidget {
  const QuickSwitcherResultRow({
    required this.result,
    required this.onTap,
    this.unreadState = const QuickSwitcherResultUnreadState(),
    super.key,
  });

  final QuickSwitcherResult result;
  final VoidCallback onTap;
  final QuickSwitcherResultUnreadState unreadState;

  @override
  Widget build(BuildContext context) {
    if (result is QuickSwitcherHeaderResult) {
      return const SizedBox.shrink();
    }
    final bool isHighlighted = unreadState.shouldHighlight;
    final String title = _title;
    final String semanticLabel = navigationItemSemanticLabel(
      l10n: FluxerLocalizations.of(context),
      name: title,
      hasUnread: unreadState.hasUnread && unreadState.mentionCount == 0,
      mentionCount: unreadState.mentionCount,
    );
    return Semantics(
      button: true,
      label: semanticLabel,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: context.layout.radiusMd,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                children: <Widget>[
                  _buildLeading(context, isHighlighted: isHighlighted),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildText(context, isHighlighted: isHighlighted),
                  ),
                  if (unreadState.mentionCount > 0)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 8),
                      child: FluxerBadge.count(count: unreadState.mentionCount),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String get _title => switch (result) {
    QuickSwitcherUserResult(:final title) => title,
    QuickSwitcherGroupDmResult(:final title) => title,
    QuickSwitcherTextChannelResult(:final title) => title,
    QuickSwitcherVoiceChannelResult(:final title) => title,
    QuickSwitcherGuildResult(:final title) => title,
    QuickSwitcherVirtualGuildResult(:final title) => title,
    QuickSwitcherSettingsResult(:final title) => title,
    QuickSwitcherLinkResult(:final title) => title,
    QuickSwitcherAccountResult(:final title) => title,
    QuickSwitcherHeaderResult(:final title) => title,
  };

  Widget _buildLeading(BuildContext context, {required bool isHighlighted}) {
    final Color mutedColor = context.colors.textPrimaryMuted;
    final Color iconColor = isHighlighted
        ? context.colors.textSecondary
        : mutedColor;
    return SizedBox(
      width: _kLeadingSlotSize,
      height: _kLeadingSlotSize,
      child: Center(
        child: switch (result) {
          QuickSwitcherUserResult(
            :final userId,
            :final avatar,
            :final avatarColor,
            :final title,
          ) =>
            FluxerAvatar.userPresence(
              fallbackText: title,
              userId: userId,
              imageUrl: FluxerMediaUrl.userAvatar(userId: userId, hash: avatar),
              avatarColor: avatarColor,
              size: _kAvatarRenderSize,
            ),
          QuickSwitcherGroupDmResult(
            :final channelId,
            :final icon,
            :final groupMembers,
          ) =>
            GroupDmAvatar(
              iconUrl: FluxerMediaUrl.guildIcon(guildId: channelId, hash: icon),
              members: groupMembers,
              size: _kAvatarRenderSize,
            ),
          QuickSwitcherTextChannelResult(:final channelType) => ChannelIcon(
            type: channelType,
            size: _kChannelIconSize,
            color: iconColor,
          ),
          QuickSwitcherVoiceChannelResult() => ChannelIcon(
            type: ChannelType.guildVoice,
            size: _kChannelIconSize,
            color: iconColor,
          ),
          QuickSwitcherGuildResult(:final guild) => FluxerGuildIconAvatar(
            name: guild.name,
            imageUrl: guild.iconUrl,
            isCircle: true,
            size: _kAvatarRenderSize,
          ),
          QuickSwitcherVirtualGuildResult(:final virtualGuildType) =>
            _phosphorIcon(
              virtualGuildType == QuickSwitcherVirtualGuildType.favorites
                  ? PhosphorIconsFill.star
                  : PhosphorIconsFill.house,
              color: iconColor,
            ),
          QuickSwitcherSettingsResult(:final target) => _phosphorIcon(
            _settingsIcon(target),
            color: iconColor,
          ),
          QuickSwitcherLinkResult() => _phosphorIcon(
            PhosphorIconsBold.arrowRight,
            color: iconColor,
          ),
          QuickSwitcherAccountResult(:final account, :final title) =>
            FluxerAvatar(
              imageUrl: account.avatarUrl(),
              fallbackText: title,
              size: _kAvatarRenderSize,
            ),
          QuickSwitcherHeaderResult() => const SizedBox.shrink(),
        },
      ),
    );
  }

  Widget _buildText(BuildContext context, {required bool isHighlighted}) {
    final colors = context.colors;
    final String title = _title;
    final String? subtitle = switch (result) {
      QuickSwitcherUserResult(:final subtitle) => subtitle,
      QuickSwitcherGroupDmResult(:final subtitle) => subtitle,
      QuickSwitcherTextChannelResult(:final subtitle) => subtitle,
      QuickSwitcherVoiceChannelResult(:final subtitle) => subtitle,
      QuickSwitcherGuildResult(:final subtitle) => subtitle,
      QuickSwitcherVirtualGuildResult(:final subtitle) => subtitle,
      QuickSwitcherSettingsResult(:final subtitle) => subtitle,
      QuickSwitcherLinkResult(:final subtitle) => subtitle,
      QuickSwitcherAccountResult(:final subtitle) => subtitle,
      QuickSwitcherHeaderResult() => null,
    };
    final Color titleColor = isHighlighted
        ? colors.textSecondary
        : colors.textPrimary;
    final Color subtitleColor = isHighlighted
        ? colors.textSecondary.withValues(alpha: 0.8)
        : colors.textPrimaryMuted.withValues(alpha: 0.8);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: context.textStyles.username.copyWith(
            color: titleColor,
            fontSize: 15,
            height: 18 / 15,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (subtitle != null && subtitle.isNotEmpty) ...<Widget>[
          const SizedBox(height: 1),
          Text(
            subtitle,
            style: context.textStyles.bodySmall.copyWith(
              color: subtitleColor,
              fontSize: 13,
              height: 16 / 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _phosphorIcon(IconData icon, {required Color color}) {
    return PhosphorIcon(icon, size: _kPhosphorIconSize, color: color);
  }

  IconData _settingsIcon(QuickSwitcherSettingsTarget target) =>
      switch (target) {
        QuickSwitcherSettingsTarget.userSettings => PhosphorIconsFill.userGear,
        QuickSwitcherSettingsTarget.notifications => PhosphorIconsFill.bell,
        QuickSwitcherSettingsTarget.bookmarks => PhosphorIconsFill.bookmark,
        QuickSwitcherSettingsTarget.mentions => PhosphorIconsFill.at,
      };
}
