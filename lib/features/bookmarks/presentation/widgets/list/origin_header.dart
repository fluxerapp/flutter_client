import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_icon_avatar.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

class BookmarkOriginHeader extends ConsumerWidget {
  const BookmarkOriginHeader({
    required this.item,
    required this.mobile,
    this.onJump,
    super.key,
  });

  final BookmarkItem item;
  final bool mobile;
  final VoidCallback? onJump;

  static const double _kAvatarSize = 32;
  static const double _kAvatarGap = 10;
  static const double _kPaddingVertical = 10;
  static const double _kDesktopInset = 17;
  static const double _kMobileInset = 4;
  static const double _kNameFontSize = 15.2;
  static const double _kChannelIconSize = 16;
  static const double _kChannelIconGap = 2;
  static const double _kSubtextFontSize = 12;
  static const double _kSubtextLineHeight = 16;
  static const double _kChevronSize = 12;
  static const double _kDividerAlpha = 0.05;

  bool get _isGuild => item.source.guildId?.isNotEmpty ?? false;

  sdk.SavedMessageItemResponseOriginKindKind get _kind => item.origin.kind;

  String _recipientName(sdk.SavedMessageItemResponseOriginRecipients user) {
    final String? global = user.globalName?.trim();
    return global == null || global.isEmpty ? user.username : global;
  }

  String _displayName(FluxerLocalizations l10n, Channel? live) {
    final List<sdk.SavedMessageItemResponseOriginRecipients> recipients =
        item.origin.recipients ??
        const <sdk.SavedMessageItemResponseOriginRecipients>[];
    final String? originName = item.origin.channel.name?.trim();
    if (_isGuild) {
      final String? liveName = live?.name.trim();
      if (liveName != null && liveName.isNotEmpty) {
        return liveName;
      }
      return originName ?? '';
    }
    if (_kind == sdk.SavedMessageItemResponseOriginKindKind.groupDm) {
      if (originName != null && originName.isNotEmpty) {
        return originName;
      }
      return recipients.map(_recipientName).join(', ');
    }
    if (recipients.isEmpty) {
      return l10n.bookmarksDirectMessage;
    }
    return '@${_recipientName(recipients.first)}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final Channel? live = _isGuild && item.available
        ? ref.watch(channelByIdProvider(item.source.channelId)).value
        : null;
    final String? liveParentId = item.origin.threadParent == null
        ? live?.parentId
        : null;
    final Channel? liveParent = liveParentId == null || liveParentId.isEmpty
        ? null
        : ref.watch(channelByIdProvider(liveParentId)).value;
    final Guild? liveGuild = _isGuild && item.available
        ? ref.watch(guildByIdProvider(item.source.guildId!)).value
        : null;
    final String name = _displayName(l10n, live);
    final String? guildName = liveGuild?.name ?? item.origin.guild?.name;
    final String? parentName =
        item.origin.threadParent?.name ?? liveParent?.name;
    final TextStyle subtextStyle = context.textStyles.bodySmall.copyWith(
      fontSize: _kSubtextFontSize,
      height: _kSubtextLineHeight / _kSubtextFontSize,
      fontWeight: FontWeight.w400,
      color: colors.textPrimaryMuted,
    );
    final Widget? subtext = _subtext(
      context,
      l10n,
      style: subtextStyle,
      guildName: guildName,
      parentName: parentName,
    );
    final VoidCallback? jump = onJump;
    final TextStyle nameStyle = context.textStyles.bodyMedium.copyWith(
      fontSize: _kNameFontSize,
      fontWeight: FontWeight.w700,
      color: colors.textPrimary,
    );
    final Widget nameText = jump == null
        ? Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: nameStyle,
          )
        : FluxerTappable(
            semanticLabel: l10n.bookmarksJumpTo(name),
            excludeChildSemantics: true,
            onTap: jump,
            builder: (BuildContext context, Set<WidgetState> states) => Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: nameStyle.copyWith(
                decoration: states.contains(WidgetState.hovered)
                    ? TextDecoration.underline
                    : null,
                decorationColor: nameStyle.color,
              ),
            ),
          );
    return Container(
      padding: EdgeInsetsDirectional.only(
        start: mobile ? _kMobileInset : _kDesktopInset,
        top: _kPaddingVertical,
        bottom: _kPaddingVertical,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: mobile
                ? const Color(0x00000000)
                : colors.textPrimary.withValues(alpha: _kDividerAlpha),
          ),
        ),
      ),
      child: Semantics(
        header: true,
        child: Row(
          children: <Widget>[
            ExcludeSemantics(child: _avatar(context, ref, liveGuild)),
            const SizedBox(width: _kAvatarGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      if (_isGuild) ...<Widget>[
                        ExcludeSemantics(
                          child: ChannelIcon(
                            type: ChannelType.fromWire(
                              item.origin.channel.type,
                            ),
                            size: _kChannelIconSize,
                            color: colors.textPrimaryMuted,
                          ),
                        ),
                        const SizedBox(width: _kChannelIconGap),
                      ],
                      Flexible(child: nameText),
                    ],
                  ),
                  ?subtext,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _subtext(
    BuildContext context,
    FluxerLocalizations l10n, {
    required TextStyle style,
    required String? guildName,
    required String? parentName,
  }) {
    final colors = context.colors;
    if (_kind == sdk.SavedMessageItemResponseOriginKindKind.groupDm) {
      final int count = (item.origin.recipients?.length ?? 0) + 1;
      return Text(
        l10n.bookmarksGroupMembers(count),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style.copyWith(color: colors.textPrimary),
      );
    }
    if (!_isGuild || guildName == null || guildName.isEmpty) {
      return null;
    }
    if (parentName == null || parentName.isEmpty) {
      return Text(
        guildName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      );
    }
    return Row(
      spacing: 4,
      children: <Widget>[
        Flexible(
          child: Text(
            guildName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        ExcludeSemantics(
          child: Icon(
            Directionality.of(context) == TextDirection.rtl
                ? PhosphorIconsBold.caretLeft
                : PhosphorIconsBold.caretRight,
            size: _kChevronSize,
            color: colors.textPrimaryMuted,
          ),
        ),
        Flexible(
          child: Text(
            parentName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );
  }

  Widget _avatar(BuildContext context, WidgetRef ref, Guild? liveGuild) {
    final colors = context.colors;
    if (_isGuild) {
      final sdk.SavedMessageItemResponseOriginGuild? guild = item.origin.guild;
      final String guildName = liveGuild?.name ?? guild?.name ?? '';
      if (guildName.isEmpty) {
        return FluxerAvatar.icon(
          icon: PhosphorIconsBold.hash,
          size: _kAvatarSize,
          iconColor: colors.textPrimary,
          iconBackgroundColor: colors.backgroundTertiary,
        );
      }
      final String? iconUrl =
          liveGuild?.iconUrl ??
          (guild == null
              ? null
              : FluxerMediaUrl.guildIcon(guildId: guild.id, hash: guild.icon));
      return FluxerGuildIconAvatar(
        name: guildName,
        imageUrl: item.available ? iconUrl : null,
        size: _kAvatarSize,
        backgroundColor: colors.backgroundModifierAccent,
        initialsColor: colors.textPrimaryMuted,
      );
    }
    if (_kind == sdk.SavedMessageItemResponseOriginKindKind.groupDm) {
      return FluxerAvatar.icon(
        icon: PhosphorIconsBold.users,
        size: _kAvatarSize,
        iconColor: colors.textPrimary,
        iconBackgroundColor: colors.backgroundTertiary,
      );
    }
    final List<sdk.SavedMessageItemResponseOriginRecipients> recipients =
        item.origin.recipients ??
        const <sdk.SavedMessageItemResponseOriginRecipients>[];
    final db.User? user = recipients.isEmpty
        ? null
        : ref.watch(userRowProvider(recipients.first.id)).value;
    if (user != null) {
      return FluxerAvatar.fromUserRow(
        user,
        size: _kAvatarSize,
        showStatus: false,
      );
    }
    return FluxerAvatar.icon(
      icon: PhosphorIconsBold.user,
      size: _kAvatarSize,
      iconColor: colors.textPrimary,
      iconBackgroundColor: colors.backgroundTertiary,
    );
  }
}
