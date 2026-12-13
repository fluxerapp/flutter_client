import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

bool canMakeKeybindGlobal(KeybindAction? action) =>
    action != null &&
    macPermissions.isSupported &&
    kGlobalKeybindActions.contains(action);

bool isKeybindActionGlobal(
  KeybindPreferencesState preferences,
  KeybindAction action,
) {
  final CustomKeybindEntry? primary = preferences.primaryFor(action);
  if (primary != null) {
    return isGlobalCustomKeybind(primary);
  }
  return kGlobalDefaultKeybindActions.contains(action);
}

Future<void> showDefaultShortcutRowMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required List<DefaultKeybind> entries,
}) {
  final KeybindPreferences notifier = ref.read(
    keybindPreferencesProvider.notifier,
  );
  final bool favorites = ref.read(favoritesEnabledProvider);
  return FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      final KeybindPreferencesState preferences = ref.read(
        keybindPreferencesProvider,
      );
      bool hasCustom(KeybindAction action) =>
          preferences.primaryFor(action) != null;
      final bool noneHaveCustom = entries.every(
        (DefaultKeybind e) => !hasCustom(e.action),
      );
      final bool anyDisabled = entries.any(
        (DefaultKeybind e) => preferences.isBuiltinDisabled(e.action),
      );
      final bool allDisabled = entries.every(
        (DefaultKeybind e) => preferences.isBuiltinDisabled(e.action),
      );
      final DefaultKeybind? globalEntry =
          entries.length == 1 &&
              !anyDisabled &&
              canMakeKeybindGlobal(entries.first.action)
          ? entries.first
          : null;
      void run(Future<void> Function() action) {
        close();
        unawaited(action());
      }

      return <Widget>[
        if (globalEntry != null) ...<Widget>[
          FluxerMenuCheckboxItem(
            label: l10n.keybindsGlobalKeybind,
            isChecked: isKeybindActionGlobal(preferences, globalEntry.action),
            onPressed: () => run(
              () => notifier.setActionGlobal(
                globalEntry.action,
                defaultCombo: globalEntry.combo,
                global: !isKeybindActionGlobal(preferences, globalEntry.action),
              ),
            ),
          ),
          const FluxerMenuDivider(),
        ],
        if (anyDisabled) ...<Widget>[
          FluxerMenuItem(
            label: l10n.keybindsReEnableBuiltin,
            onPressed: () => run(() async {
              for (final DefaultKeybind e in entries) {
                await notifier.setBuiltinDisabled(e.action, disabled: false);
              }
            }),
          ),
          const FluxerMenuDivider(),
        ],
        if (noneHaveCustom) ...<Widget>[
          FluxerMenuItem(
            label: l10n.keybindsSetCustom,
            onPressed: () => run(() async {
              for (final DefaultKeybind e in entries) {
                await notifier.addCustomKeybindForAction(e.action);
              }
            }),
          ),
          if (!allDisabled)
            FluxerMenuItem(
              label: l10n.keybindsDisableBuiltin,
              onPressed: () => run(() async {
                for (final DefaultKeybind e in entries) {
                  await notifier.setBuiltinDisabled(e.action, disabled: true);
                }
              }),
            ),
        ] else if (entries.length == 1) ...<Widget>[
          FluxerMenuItem(
            label: l10n.keybindsResetToBuiltin,
            isDanger: true,
            onPressed: () => run(
              () =>
                  notifier.removeCustomKeybindsForAction(entries.first.action),
            ),
          ),
          FluxerMenuItem(
            label: l10n.keybindsAddAnotherCustom,
            onPressed: () => run(
              () => notifier.addCustomKeybindForAction(entries.first.action),
            ),
          ),
        ] else
          for (final DefaultKeybind e in entries)
            if (hasCustom(e.action))
              FluxerMenuItem(
                label: l10n.keybindsResetActionToBuiltin(
                  keybindActionLabel(l10n, e.action, favorites: favorites),
                ),
                isDanger: true,
                onPressed: () =>
                    run(() => notifier.removeCustomKeybindsForAction(e.action)),
              )
            else
              FluxerMenuItem(
                label: l10n.keybindsSetCustomFor(
                  keybindActionLabel(l10n, e.action, favorites: favorites),
                ),
                onPressed: () =>
                    run(() => notifier.addCustomKeybindForAction(e.action)),
              ),
      ];
    },
  );
}

Future<void> showCustomKeybindRowMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required CustomKeybindEntry entry,
}) {
  final KeybindPreferences notifier = ref.read(
    keybindPreferencesProvider.notifier,
  );
  return FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      final bool global = entry.combo.global ?? true;
      return <Widget>[
        if (canMakeKeybindGlobal(entry.resolvedAction)) ...<Widget>[
          FluxerMenuCheckboxItem(
            label: l10n.keybindsGlobalKeybind,
            isChecked: global,
            onPressed: () {
              close();
              unawaited(
                notifier.updateCustomKeybind(
                  entry.copyWith(combo: entry.combo.copyWith(global: !global)),
                ),
              );
            },
          ),
          const FluxerMenuDivider(),
        ],
        FluxerMenuItem(
          label: l10n.keybindsDeleteKeybind,
          isDanger: true,
          onPressed: () {
            close();
            unawaited(notifier.removeCustomKeybind(entry.id));
          },
        ),
      ];
    },
  );
}
