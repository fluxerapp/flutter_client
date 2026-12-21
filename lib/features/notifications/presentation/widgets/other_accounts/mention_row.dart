import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_item.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class OtherAccountMentionRow extends StatelessWidget {
  const OtherAccountMentionRow({
    required this.mention,
    required this.accountName,
    required this.onTap,
    super.key,
  });

  static const double _kAvatarSize = 32;
  static const double _kAuthorMaxWidth = 0.6;

  final AccountInboxMention mention;
  final String accountName;
  final VoidCallback onTap;

  String _channelName(FluxerLocalizations l10n) =>
      mention.channelName ?? l10n.inboxDirectMessage;

  String _place(FluxerLocalizations l10n) => switch (mention.guildName) {
    final String community => l10n.inboxMentionPlace(
      _channelName(l10n),
      community,
    ),
    null => _channelName(l10n),
  };

  Widget _buildTitle(BuildContext context, FluxerLocalizations l10n) =>
      LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) => Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          spacing: 8,
          children: <Widget>[
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth * _kAuthorMaxWidth,
              ),
              child: Text(
                mention.authorName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.label.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Flexible(
              child: Text(
                _place(l10n),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.timestamp.copyWith(
                  color: context.colors.textTertiary,
                ),
              ),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String preview = mention.isHidden
        ? l10n.matureMessageHiddenPreview
        : mention.preview;
    return FluxerRovingFocusItem(
      child: FluxerTappable(
        onTap: onTap,
        semanticLabel: l10n.inboxMentionFrom(
          mention.authorName,
          _channelName(l10n),
          accountName,
        ),
        semanticValue: preview.isEmpty ? null : preview,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusMd,
        builder: (BuildContext context, Set<WidgetState> states) => Container(
          decoration: BoxDecoration(
            color: states.contains(WidgetState.hovered)
                ? context.colors.backgroundModifierHover
                : null,
            borderRadius: context.layout.radiusMd,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: <Widget>[
              FluxerAvatar.user(
                userId: mention.authorId,
                imageUrl: mention.authorAvatarUrl,
                fallbackText: mention.authorName,
                size: _kAvatarSize,
                showStatus: false,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 2,
                  children: <Widget>[
                    _buildTitle(context, l10n),
                    if (preview.isNotEmpty)
                      Text(
                        preview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.messageText.copyWith(
                          color: context.colors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
