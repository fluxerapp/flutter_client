import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/selected_check/fluxer_selected_check.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountMenuRow extends StatelessWidget {
  const AccountMenuRow({
    required this.account,
    required this.name,
    required this.isCurrent,
    required this.onTap,
    this.mentionCount = 0,
    this.showHost = false,
    super.key,
  });

  final StoredAccount account;
  final String name;
  final bool isCurrent;
  final VoidCallback onTap;
  final int mentionCount;
  final bool showHost;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (String, Color)? meta = !account.isValid
        ? (l10n.accountExpired, colors.statusDanger)
        : isCurrent
        ? (l10n.accountActive, colors.statusOnline)
        : showHost
        ? (account.instanceDomain, colors.textTertiary)
        : null;
    return FluxerTappable(
      onTap: onTap,
      selected: isCurrent,
      semanticLabel: <String>[
        name,
        ?meta?.$1,
        if (mentionCount > 0) l10n.accountsRailMentions(mentionCount),
      ].join('. '),
      excludeChildSemantics: true,
      showFocusRing: false,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool highlighted =
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused);
        return Container(
          constraints: const BoxConstraints(
            minHeight: kFluxerDesktopMenuRowMinHeight,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
          decoration: BoxDecoration(
            color: highlighted
                ? colors.surfaceInteractiveHoverBg
                : Colors.transparent,
            borderRadius: context.layout.radiusMd,
          ),
          child: Row(
            children: <Widget>[
              FluxerAvatar.user(
                imageUrl: account.avatarUrl(),
                fallbackText: account.displayName,
                userId: account.userId,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 2,
                  children: <Widget>[
                    Row(
                      spacing: 6,
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: fluxerDesktopMenuLabelStyle(context)
                                .copyWith(
                                  color: colors.textPrimary,
                                  height: 16 / 13,
                                ),
                          ),
                        ),
                        if (mentionCount > 0)
                          FluxerBadge.count(count: mentionCount),
                      ],
                    ),
                    if (meta != null)
                      Text(
                        meta.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.timestamp.copyWith(
                          color: meta.$2,
                          fontSize: 11,
                          height: 14 / 11,
                        ),
                      ),
                  ],
                ),
              ),
              if (isCurrent) ...<Widget>[
                const SizedBox(width: 10),
                const FluxerSelectedCheck(size: 20),
              ],
            ],
          ),
        );
      },
    );
  }
}
