import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_menu/row.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/auth/utils/account_management_actions.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/utils/action_shortcut.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/providers/account_rail_available_provider.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class LoadedAccountsMenu extends ConsumerWidget {
  const LoadedAccountsMenu({required this.onClose, super.key});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<AccountEntry> all = ref.watch(accountEntriesProvider);
    final List<AccountEntry> entries = <AccountEntry>[
      ...all.where((AccountEntry entry) => entry.isCurrent),
      ...all.where((AccountEntry entry) => !entry.isCurrent),
    ];
    final bool showHost = accountsSpanSeveralInstances(
      all.map((AccountEntry entry) => entry.account),
    );
    final barHidden = deviceFlagProvider(LocalSettingKeys.accountBarHidden);
    final String shortcut = watchActionShortcut(
      ref,
      l10n,
      KeybindAction.tabsToggleAccountBar,
    ).join(' ');
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final AccountEntry entry in entries)
          AccountMenuRow(
            account: entry.account,
            name: entry.isCurrent
                ? entry.account.identifier
                : entry.account.displayName,
            isCurrent: entry.isCurrent,
            mentionCount: entry.isCurrent ? 0 : entry.mentionCount,
            showHost: showHost,
            onTap: () {
              unawaited(openAccountEntry(context, ref, entry));
              onClose();
            },
          ),
        const SizedBox(height: 8),
        Container(height: 1, color: context.colors.backgroundModifierAccent),
        const SizedBox(height: 8),
        FluxerDesktopMenuRow(
          label: l10n.accountAdd,
          leading: const PhosphorIcon(PhosphorIconsBold.plus, size: 16),
          onTap: () {
            onClose();
            unawaited(openAddAccountScreen());
          },
        ),
        if (isWideLayout(context) && ref.watch(accountRailAvailableProvider))
          FluxerDesktopMenuRow(
            label: ref.watch(barHidden)
                ? l10n.accountsRailShow
                : l10n.accountsRailHide,
            leading: const PhosphorIcon(
              PhosphorIconsBold.sidebarSimple,
              size: 16,
            ),
            trailing: shortcut.isEmpty
                ? null
                : Text(
                    shortcut,
                    style: context.textStyles.timestamp.copyWith(
                      color: context.colors.textTertiary,
                      fontSize: 12,
                    ),
                  ),
            onTap: () {
              ref.read(barHidden.notifier).toggle();
              onClose();
            },
          ),
      ],
    );
  }
}
