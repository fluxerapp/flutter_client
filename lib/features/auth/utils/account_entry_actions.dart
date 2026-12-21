import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/domain/switcher_account_order.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_management_actions.dart';
import 'package:fluxer_app/features/auth/utils/account_switch_actions.dart';
import 'package:fluxer_app/features/channels/utils/account_read.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/voice/utils/connection/call_switch_confirm.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Future<void> openAccountEntry(
  BuildContext context,
  WidgetRef ref,
  AccountEntry entry, {
  String? path,
}) async {
  if (entry.isCurrent) {
    return;
  }
  final AccountSwitchActions actions = AccountSwitchActions(ref);
  final AccountSessionsController? sessions = ref.read(accountSessionsProvider);
  final String announcement = FluxerLocalizations.of(
    context,
  ).accountSwitchedTo(entry.account.displayName);
  final TextDirection direction = Directionality.of(context);
  final view = View.of(context);
  await actions.switchTo(entry.account, redirectPath: path);
  if (sessions?.active.accountId == entry.account.userId) {
    unawaited(SemanticsService.sendAnnouncement(view, announcement, direction));
  }
}

bool canMoveAccountEntry(
  List<AccountEntry> entries,
  AccountEntry entry,
  int step,
) {
  final int target = entries.indexOf(entry) + step;
  return target >= 0 &&
      target < entries.length &&
      entries[target].account.instanceDomain == entry.account.instanceDomain;
}

void moveAccountEntry(WidgetRef ref, AccountEntry entry, int step) {
  final List<AccountEntry> entries = ref.read(accountEntriesProvider);
  if (!canMoveAccountEntry(entries, entry, step)) {
    return;
  }
  ref
      .read(accountSwitcherOrderProvider.notifier)
      .setOrder(
        movedAccountOrder(
          <StoredAccount>[for (final AccountEntry e in entries) e.account],
          userId: entry.account.userId,
          toIndex: entries.indexOf(entry) + step,
        ),
      );
}

Future<void> unloadAccountEntry(
  BuildContext context,
  WidgetRef ref,
  AccountEntry entry,
) async {
  final AccountSessionsController? sessions = ref.read(accountSessionsProvider);
  final AccountSession? session = sessions?.sessionFor(entry.account.userId);
  if (sessions == null || session == null) {
    return;
  }
  if (sessions.hooks.holdsCall(session)) {
    if (!await confirmLeaveAccountCall(context, session) ||
        !await sessions.callLease.release(session)) {
      return;
    }
  }
  await sessions.unload(entry.account.userId);
}

Future<void> showAccountEntryMenu(
  WidgetRef ref,
  AccountEntry entry, {
  required Offset position,
  bool inRail = false,
}) async {
  final BuildContext? host = rootNavigatorKey.currentContext;
  if (host == null || !host.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(host);
  final List<AccountEntry> entries = ref.read(accountEntriesProvider);
  final AccountSessionsController? sessions = ref.read(accountSessionsProvider);
  final bool canUnload = sessions?.canUnload(entry.account.userId) ?? false;
  final AccountSession? session = sessions?.sessionFor(entry.account.userId);
  final bool canMarkRead =
      session != null &&
      !session.disposed &&
      session.loadState == AccountLoadState.ready;
  await FluxerActionMenu.show(
    host,
    position: position,
    builder: (BuildContext context, VoidCallback close) {
      VoidCallback run(VoidCallback action) => () {
        close();
        action();
      };
      return <Widget>[
        FluxerMenuItem(
          label: l10n.accountsRailOpen,
          onPressed: run(() => unawaited(openAccountEntry(host, ref, entry))),
        ),
        if (canMarkRead)
          FluxerMenuItem(
            label: l10n.accountsRailMarkAllRead,
            icon: PhosphorIconsFill.eye,
            onPressed: run(() {
              if (!session.disposed) {
                unawaited(markAccountRead(session.container));
              }
            }),
          ),
        const FluxerMenuDivider(),
        FluxerMenuItem(
          label: l10n.accountsRailMoveUp,
          enabled: canMoveAccountEntry(entries, entry, -1),
          onPressed: run(() => moveAccountEntry(ref, entry, -1)),
        ),
        FluxerMenuItem(
          label: l10n.accountsRailMoveDown,
          enabled: canMoveAccountEntry(entries, entry, 1),
          onPressed: run(() => moveAccountEntry(ref, entry, 1)),
        ),
        const FluxerMenuDivider(),
        if (ref.read(accountTabsEnabledProvider))
          FluxerMenuItem(
            label: l10n.accountsRailUnload,
            enabled: canUnload,
            onPressed: run(
              () => unawaited(unloadAccountEntry(host, ref, entry)),
            ),
          ),
        FluxerMenuItem(
          label: l10n.signOut,
          icon: PhosphorIconsFill.signOut,
          isDanger: true,
          onPressed: run(
            () => unawaited(
              confirmAccountSignOut(
                host,
                ref,
                entry.account,
                isCurrent: entry.isCurrent,
              ),
            ),
          ),
        ),
        if (inRail) ...<Widget>[
          const FluxerMenuDivider(),
          FluxerMenuItem(
            label: l10n.accountsRailHide,
            onPressed: run(
              ref
                  .read(
                    deviceFlagProvider(
                      LocalSettingKeys.accountBarHidden,
                    ).notifier,
                  )
                  .toggle,
            ),
          ),
        ],
      ];
    },
  );
}
