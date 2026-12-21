import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/channel_row.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/loading_row.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/mention_row.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/notice.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class OtherAccountGroup extends StatelessWidget {
  const OtherAccountGroup({
    required this.entry,
    required this.activity,
    required this.showsInstance,
    required this.onOpen,
    required this.onMarkRead,
    required this.onRetryMentions,
    super.key,
  });

  static const double _kAvatarSize = 24;

  final AccountEntry entry;
  final AccountInboxActivity? activity;
  final bool showsInstance;
  final ValueChanged<String?> onOpen;
  final ValueChanged<AccountInboxChannel> onMarkRead;
  final VoidCallback onRetryMentions;

  FluxerButtonSize _buttonSize(BuildContext context) =>
      usesDesktopPointerUi(context)
      ? FluxerButtonSize.compact
      : FluxerButtonSize.regular;

  Widget _buildHeader(BuildContext context, FluxerLocalizations l10n) {
    final String name = entry.account.displayName;
    final bool showsBadge =
        entry.mentionCount > 0 && (activity?.isEmpty ?? true);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
      child: Row(
        children: <Widget>[
          ExcludeSemantics(
            child: FluxerAvatar.user(
              userId: entry.account.userId,
              imageUrl: entry.account.avatarUrl(),
              fallbackText: name,
              size: _kAvatarSize,
              showStatus: false,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              header: true,
              container: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.label.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (showsInstance)
                    Text(
                      entry.account.instanceDomain,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.timestamp.copyWith(
                        color: context.colors.textTertiary,
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (showsBadge) ...<Widget>[
            const SizedBox(width: 10),
            FluxerBadge.count(
              count: entry.mentionCount,
              semanticLabel: l10n.accountsRailMentions(entry.mentionCount),
            ),
          ],
          const SizedBox(width: 10),
          FluxerButton.secondary(
            label: l10n.inboxSwitch,
            semanticLabel: l10n.inboxSwitchTo(name),
            size: _buttonSize(context),
            fitContent: true,
            onPressed: () => onOpen(null),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMentions(
    BuildContext context,
    FluxerLocalizations l10n,
    AccountInboxActivity activity,
  ) {
    final List<AccountInboxMention> mentions = activity.mentions;
    return <Widget>[
      if (mentions.isEmpty)
        ...switch (activity.mentionsState) {
          AccountMentionsState.loading => const <Widget>[
            OtherAccountLoadingRow(),
          ],
          AccountMentionsState.failed => <Widget>[
            OtherAccountNotice(
              text: l10n.inboxMentionsFailed,
              action: FluxerButton.secondary(
                label: l10n.inboxMentionsTryAgain,
                size: _buttonSize(context),
                fitContent: true,
                onPressed: onRetryMentions,
              ),
            ),
          ],
          AccountMentionsState.ready => const <Widget>[],
        },
      if (activity.hidesMentions)
        OtherAccountNotice(text: l10n.inboxMentionsHidden),
      if (mentions.isNotEmpty)
        Semantics(
          header: true,
          container: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
            child: Text(
              l10n.inboxRecentMentions,
              style: context.textStyles.smallText.copyWith(
                color: context.colors.textTertiary,
              ),
            ),
          ),
        ),
      for (final (int index, AccountInboxMention mention) in mentions.indexed)
        Padding(
          key: ValueKey<String>(mention.messageId),
          padding: EdgeInsets.only(top: index == 0 ? 0 : 2),
          child: OtherAccountMentionRow(
            mention: mention,
            accountName: entry.account.displayName,
            onTap: () => onOpen(mention.path),
          ),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final AccountInboxActivity? activity = this.activity;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildHeader(context, l10n),
        if (activity == null && entry.loadState == AccountLoadState.loading)
          const OtherAccountLoadingRow(),
        if (activity != null) ...<Widget>[
          for (final (int index, AccountInboxChannel channel)
              in activity.channels.indexed)
            Padding(
              key: ValueKey<String>(channel.channelId),
              padding: EdgeInsets.only(top: index == 0 ? 0 : 2),
              child: OtherAccountChannelRow(
                account: entry.account,
                channel: channel,
                onTap: () => onOpen(channel.path),
                onMarkRead: () => onMarkRead(channel),
              ),
            ),
          ..._buildMentions(context, l10n, activity),
        ],
      ],
    );
  }
}
