import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_channel_icon.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_item.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class OtherAccountChannelRow extends StatefulWidget {
  const OtherAccountChannelRow({
    required this.account,
    required this.channel,
    required this.onTap,
    required this.onMarkRead,
    super.key,
  });

  final StoredAccount account;
  final AccountInboxChannel channel;
  final VoidCallback onTap;
  final VoidCallback onMarkRead;

  @override
  State<OtherAccountChannelRow> createState() => _OtherAccountChannelRowState();
}

class _OtherAccountChannelRowState extends State<OtherAccountChannelRow> {
  static const double _kMinHeight = 40;
  static const double _kTouchMinHeight = 48;
  static const double _kIconSize = 24;
  static const double _kButtonSize = 30;
  static const double _kTouchButtonSize = 44;

  bool _rowHovered = false;
  bool _buttonHovered = false;

  String _label(FluxerLocalizations l10n) {
    final AccountInboxChannel channel = widget.channel;
    final String accountName = widget.account.displayName;
    final String? community = channel.guildName;
    return <String>[
      if (community == null || community.isEmpty)
        l10n.inboxConversationOnAccount(channel.name, accountName)
      else
        l10n.inboxChannelOnAccount(channel.name, community, accountName),
      if (channel.mentionCount > 0)
        l10n.accountsRailMentions(channel.mentionCount)
      else
        l10n.accountsRailUnread,
    ].join(', ');
  }

  Widget _buildNames(BuildContext context) {
    final String? community = widget.channel.guildName;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          widget.channel.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.label.copyWith(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (community != null && community.isNotEmpty)
          Text(
            community,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.timestamp.copyWith(
              color: context.colors.textTertiary,
            ),
          ),
      ],
    );
  }

  Widget _buildMarkRead(
    BuildContext context,
    FluxerLocalizations l10n, {
    required bool desktop,
  }) => FluxerTooltip(
    message: l10n.notificationsMarkAsRead,
    excludeFromSemantics: true,
    child: FluxerTappable(
      onTap: widget.onMarkRead,
      enabled: widget.channel.lastMessageId != null,
      semanticLabel: l10n.inboxMarkChannelRead(
        widget.channel.name,
        widget.account.displayName,
      ),
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusMd,
      onHoverChange: (bool hovered) => setState(() => _buttonHovered = hovered),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        final double size = desktop ? _kButtonSize : _kTouchButtonSize;
        return Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: hovered ? context.colors.backgroundModifierSelected : null,
            borderRadius: context.layout.radiusMd,
          ),
          child: PhosphorIcon(
            PhosphorIconsBold.check,
            size: desktop ? 16 : 20,
            color: hovered
                ? context.colors.textPrimary
                : context.colors.textPrimaryMuted,
          ),
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool desktop = usesDesktopPointerUi(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _rowHovered || _buttonHovered
            ? context.colors.backgroundModifierHover
            : null,
        borderRadius: context.layout.radiusMd,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: FluxerRovingFocusItem(
              child: FluxerTappable(
                onTap: widget.onTap,
                semanticLabel: _label(l10n),
                excludeChildSemantics: true,
                focusRingRadius: context.layout.radiusMd,
                onHoverChange: (bool hovered) =>
                    setState(() => _rowHovered = hovered),
                builder: (BuildContext context, _) => Container(
                  constraints: BoxConstraints(
                    minHeight: desktop ? _kMinHeight : _kTouchMinHeight,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Row(
                    spacing: 10,
                    children: <Widget>[
                      AccountChannelIcon(
                        account: widget.account,
                        channelType: widget.channel.type,
                        color: context.colors.textPrimary,
                        size: _kIconSize,
                      ),
                      Expanded(child: _buildNames(context)),
                      if (widget.channel.mentionCount > 0)
                        FluxerBadge.count(count: widget.channel.mentionCount)
                      else
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4),
                          child: FluxerBadge.dot(),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          _buildMarkRead(context, l10n, desktop: desktop),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
