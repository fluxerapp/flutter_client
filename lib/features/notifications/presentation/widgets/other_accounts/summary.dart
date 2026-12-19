import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar_stack.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class OtherAccountsSummary extends StatelessWidget {
  const OtherAccountsSummary({
    required this.entries,
    required this.trailing,
    required this.onTap,
    this.expanded,
    this.semanticHint,
    this.horizontalPadding = 12,
    super.key,
  });

  static const double _kMinHeight = 48;
  static const double _kAvatarSize = 24;
  static const int _kMaxAvatars = 6;

  final List<AccountEntry> entries;
  final Widget trailing;
  final VoidCallback onTap;
  final bool? expanded;
  final String? semanticHint;
  final double horizontalPadding;

  String _label(FluxerLocalizations l10n) {
    final Iterable<AccountEntry> mentioned = entries.where(
      (AccountEntry entry) => entry.mentionCount > 0,
    );
    return mentioned.isEmpty
        ? l10n.inboxOtherAccountsUnread(entries.length)
        : l10n.inboxOtherAccountsMentions(
            mentioned.fold<int>(
              0,
              (int total, AccountEntry entry) => total + entry.mentionCount,
            ),
            mentioned.length,
          );
  }

  @override
  Widget build(BuildContext context) {
    final String label = _label(FluxerLocalizations.of(context));
    return DefaultTextStyle(
      style: context.textStyles.bodyMedium,
      child: FluxerTappable(
        onTap: onTap,
        expanded: expanded,
        semanticLabel: label,
        semanticHint: semanticHint,
        excludeChildSemantics: true,
        builder: (BuildContext context, Set<WidgetState> states) => Container(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          color: states.contains(WidgetState.hovered)
              ? context.colors.backgroundModifierHover
              : null,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 8,
          ),
          child: Row(
            children: <Widget>[
              FluxerAvatarStack(
                size: _kAvatarSize,
                maxVisible: _kMaxAvatars,
                outlineWidth: 0,
                avatars: <Widget>[
                  for (final AccountEntry entry in entries)
                    FluxerAvatar.user(
                      userId: entry.account.userId,
                      imageUrl: entry.account.avatarUrl(),
                      fallbackText: entry.account.displayName,
                      size: _kAvatarSize,
                      showStatus: false,
                    ),
                ],
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.label.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
