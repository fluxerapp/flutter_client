import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_labels.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/selected_check/fluxer_selected_check.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSheetRow extends ConsumerWidget {
  const AccountSheetRow({
    required this.entry,
    required this.index,
    required this.onSelect,
    super.key,
  });

  static const double _kMinTouch = 48;
  static const double _kDimmed = 0.6;

  final AccountEntry entry;
  final int index;
  final VoidCallback onSelect;

  String _statusLine(FluxerLocalizations l10n) {
    if (entry.callSince != null) {
      return l10n.accountsRailInCall;
    }
    if (entry.loadState == AccountLoadState.loading) {
      return l10n.accountConnecting;
    }
    if (!entry.account.isValid || entry.loadState == AccountLoadState.failed) {
      return accountEntryStateLabel(entry, l10n)!;
    }
    return entry.account.instanceDomain;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<AccountEntry> entries = ref.watch(accountEntriesProvider);
    final bool danger =
        !entry.account.isValid || entry.loadState == AccountLoadState.failed;
    final Color statusColor = danger
        ? context.colors.textDanger
        : entry.callSince != null
        ? context.colors.statusOnline
        : context.colors.textTertiary;
    return Row(
      children: <Widget>[
        Expanded(
          child: FluxerTappable(
            onTap: onSelect,
            selected: entry.isCurrent,
            excludeChildSemantics: true,
            semanticLabel: accountEntrySemanticLabel(
              entry,
              l10n,
              showsUnloaded: ref.watch(accountTabsEnabledProvider),
            ),
            customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
              if (canMoveAccountEntry(entries, entry, -1))
                CustomSemanticsAction(label: l10n.accountsRailMoveUp): () =>
                    moveAccountEntry(ref, entry, -1),
              if (canMoveAccountEntry(entries, entry, 1))
                CustomSemanticsAction(label: l10n.accountsRailMoveDown): () =>
                    moveAccountEntry(ref, entry, 1),
            },
            builder: (BuildContext context, Set<WidgetState> states) =>
                Container(
                  color: states.contains(WidgetState.pressed)
                      ? context.colors.listItemPressedBg
                      : null,
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 8, 10),
                  child: Row(
                    children: <Widget>[
                      Opacity(
                        opacity: entry.account.isValid ? 1 : _kDimmed,
                        child: FluxerAvatar.user(
                          userId: entry.account.userId,
                          imageUrl: entry.account.avatarUrl(),
                          fallbackText: entry.account.displayName,
                          showStatus: false,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          spacing: 2,
                          children: <Widget>[
                            Text(
                              entry.account.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyles.username.copyWith(
                                color: context.colors.textPrimary,
                              ),
                            ),
                            Row(
                              spacing: 4,
                              children: <Widget>[
                                if (entry.callSince != null)
                                  PhosphorIcon(
                                    PhosphorIconsFill.speakerHigh,
                                    size: 12,
                                    color: statusColor,
                                  ),
                                Flexible(
                                  child: Text(
                                    _statusLine(l10n),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textStyles.timestamp
                                        .copyWith(color: statusColor),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (!entry.isCurrent &&
                          entry.mentionCount > 0) ...<Widget>[
                        const SizedBox(width: 8),
                        FluxerBadge.count(count: entry.mentionCount),
                      ] else if (!entry.isCurrent &&
                          entry.hasUnread) ...<Widget>[
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.colors.textPrimary,
                          ),
                        ),
                      ],
                      if (entry.isCurrent) ...<Widget>[
                        const SizedBox(width: 8),
                        const FluxerSelectedCheck(),
                      ],
                    ],
                  ),
                ),
          ),
        ),
        Builder(
          builder: (BuildContext anchor) => FluxerTappable(
            onTap: () => unawaited(
              showAccountEntryMenu(
                ref,
                entry,
                position: contextMenuPositionAtCenter(anchor),
              ),
            ),
            semanticLabel: l10n.accountOptionsFor(entry.account.displayName),
            excludeChildSemantics: true,
            builder: (BuildContext context, _) => SizedBox(
              width: 40,
              height: _kMinTouch,
              child: Center(
                child: PhosphorIcon(
                  PhosphorIconsBold.dotsThreeVertical,
                  size: 20,
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ),
        ),
        ExcludeSemantics(
          child: ReorderableDragStartListener(
            index: index,
            enabled: entries.length > 1,
            child: SizedBox(
              width: 40,
              height: _kMinTouch,
              child: Center(
                child: PhosphorIcon(
                  PhosphorIconsBold.dotsSixVertical,
                  size: 18,
                  color: context.colors.textPrimaryMuted,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
