import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/options_button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/row_menus.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

const Set<KeybindAction> _kUnassignableActions = <KeybindAction>{
  KeybindAction.dndStart,
  KeybindAction.dndMoveUp,
  KeybindAction.dndMoveDown,
  KeybindAction.dndDrop,
  KeybindAction.dndCancel,
  KeybindAction.miscOpenContextMenu,
};

List<KeybindAction> assignableKeybindActions() => KeybindAction.values
    .where((KeybindAction action) => !_kUnassignableActions.contains(action))
    .toList(growable: false);

bool _combosConflict(StoredKeybindCombo a, StoredKeybindCombo b) {
  if (!a.hasTriggerInput || !b.hasTriggerInput) {
    return false;
  }
  final bool sameTrigger = a.mouseButton != null || b.mouseButton != null
      ? a.mouseButton == b.mouseButton
      : (a.code != null && a.code!.isNotEmpty && a.code == b.code) ||
            (a.key.isNotEmpty && a.key.toLowerCase() == b.key.toLowerCase());
  return sameTrigger &&
      a.ctrlOrMeta == b.ctrlOrMeta &&
      a.ctrl == b.ctrl &&
      a.alt == b.alt &&
      a.shift == b.shift &&
      a.meta == b.meta;
}

Map<String, String> _conflictLabels(
  FluxerLocalizations l10n,
  List<CustomKeybindEntry> entries,
) {
  final Map<String, String> result = <String, String>{};
  for (final CustomKeybindEntry target in entries) {
    if (!target.enabled) {
      continue;
    }
    for (final CustomKeybindEntry other in entries) {
      if (identical(other, target) || !other.enabled) {
        continue;
      }
      if (_combosConflict(target.combo, other.combo)) {
        final KeybindAction? action = other.resolvedAction;
        result[target.id] = action == null
            ? l10n.keybindsUnassignedAction
            : keybindActionLabel(l10n, action);
        break;
      }
    }
  }
  return result;
}

class UserCustomKeybindsSection extends ConsumerWidget {
  const UserCustomKeybindsSection({required this.searchQuery, super.key});

  final String searchQuery;

  Future<void> _confirmReset(
    BuildContext context,
    KeybindPreferences notifier,
  ) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerConfirmModal.show(
      context,
      title: l10n.keybindsResetAllTitle,
      description: l10n.keybindsResetAllDescription,
      confirmLabel: l10n.keybindsResetToDefaults,
      isDanger: true,
      onConfirm: () => unawaited(notifier.resetAllKeybinds()),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    final KeybindPreferences notifier = ref.read(
      keybindPreferencesProvider.notifier,
    );
    final String query = searchQuery.trim().toLowerCase();
    final List<CustomKeybindEntry> customs = preferences.customKeybinds
        .where((CustomKeybindEntry entry) => !entry.isBuiltinDisableMarker)
        .toList(growable: false);
    final List<CustomKeybindEntry> entries = customs
        .where((CustomKeybindEntry entry) {
          if (query.isEmpty) {
            return true;
          }
          final KeybindAction? action = entry.resolvedAction;
          if (action != null &&
              keybindActionLabel(l10n, action).toLowerCase().contains(query)) {
            return true;
          }
          return entry.combo.hasTriggerInput &&
              formatCustomKeybindChips(
                l10n,
                entry.combo.toKeybindCombo(),
              ).any((String chip) => chip.toLowerCase().contains(query));
        })
        .toList(growable: false);
    final Map<String, String> conflicts = _conflictLabels(l10n, customs);
    final bool hasOverrides =
        preferences.customKeybinds.isNotEmpty ||
        preferences.disableBuiltinKeybinds;
    final bool isPortuguese =
        Localizations.localeOf(context).languageCode.toLowerCase() == 'pt';
    final bool showLinuxPortalConfigure =
        Platform.isLinux &&
        ref.watch(
          globalShortcutsProvider.select(
            (GlobalShortcutsState s) => s.running,
          ),
        ) &&
        ref.read(globalShortcutsProvider.notifier).supportsLinuxConfigure;
    final layout = context.layout;
    final TextStyle emptyStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textTertiary,
    );
    return FluxerSettingsSection(
      title: l10n.keybindsCustomSectionTitle,
      description:
          '${l10n.keybindsCustomSectionDescription} ${l10n.keybindsPausedWhileRecording}',
      isFirst: true,
      children: [
        if (customs.isEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: layout.s3),
            child: Text(l10n.keybindsNoCustomYet, style: emptyStyle),
          )
        else if (entries.isEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: layout.s3),
            child: Text(l10n.keybindsNoCustomMatch, style: emptyStyle),
          ),
        for (final CustomKeybindEntry entry in entries) ...[
          _CustomKeybindRow(entry: entry, conflictLabel: conflicts[entry.id]),
          SizedBox(height: layout.s3),
        ],
        Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: <Widget>[
            FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              icon: PhosphorIconsBold.plus,
              label: l10n.keybindsAddKeybind,
              onPressed: () => unawaited(notifier.addCustomKeybind()),
            ),
            if (showLinuxPortalConfigure)
              FluxerButton.secondary(
                size: FluxerButtonSize.compact,
                fitContent: true,
                icon: PhosphorIconsBold.keyboard,
                label: isPortuguese
                    ? 'Configurar atalhos globais (Wayland)'
                    : 'Configure global shortcuts (Wayland)',
                onPressed: () => unawaited(
                  ref
                      .read(globalShortcutsProvider.notifier)
                      .configureLinuxShortcuts(),
                ),
              ),
            if (hasOverrides)
              FluxerButton.secondary(
                size: FluxerButtonSize.compact,
                fitContent: true,
                label: l10n.keybindsResetToDefaults,
                onPressed: () => unawaited(_confirmReset(context, notifier)),
              ),
          ],
        ),
        SizedBox(height: layout.s4),
        FluxerSettingsSwitchItem(
          label: l10n.keybindsDisableBuiltinLabel,
          description: l10n.keybindsDisableBuiltinDescription,
          value: preferences.disableBuiltinKeybinds,
          onChanged: (bool value) =>
              unawaited(notifier.setDisableBuiltinKeybinds(value: value)),
        ),
        FluxerSettingsSwitchItem(
          label: l10n.keybindsSyncAcrossDevicesLabel,
          description: l10n.keybindsSyncAcrossDevicesDescription,
          value: preferences.syncAcrossDevices,
          onChanged: (bool value) =>
              unawaited(notifier.setSyncAcrossDevices(value: value)),
        ),
      ],
    );
  }
}

class _CustomKeybindRow extends ConsumerWidget {
  const _CustomKeybindRow({required this.entry, required this.conflictLabel});

  final CustomKeybindEntry entry;
  final String? conflictLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final KeybindPreferences notifier = ref.read(
      keybindPreferencesProvider.notifier,
    );
    final layout = context.layout;
    final colors = context.colors;
    final KeybindAction? action = entry.resolvedAction;
    final String? actionName = action == null
        ? null
        : keybindActionLabel(l10n, action);
    final TextStyle hintStyle = context.textStyles.smallText.copyWith(
      color: colors.textTertiary,
    );
    return Opacity(
      opacity: entry.enabled ? 1 : 0.6,
      child: Container(
        padding: EdgeInsets.all(layout.s3),
        decoration: BoxDecoration(
          color: colors.backgroundSecondary,
          borderRadius: layout.radiusMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Wrap(
              spacing: layout.s3,
              runSpacing: layout.s2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 240,
                  child: FluxerSelect<KeybindAction>(
                    value: action,
                    hint: l10n.keybindsChooseAction,
                    searchHint: l10n.keybindsSearchShortcuts,
                    items: [
                      for (final KeybindAction option
                          in assignableKeybindActions())
                        FluxerSelectItem<KeybindAction>(
                          value: option,
                          label: keybindActionLabel(l10n, option),
                        ),
                    ],
                    onChanged: (KeybindAction value) => unawaited(
                      notifier.updateCustomKeybind(
                        entry.copyWith(action: keybindActionId(value)),
                      ),
                    ),
                  ),
                ),
                KeybindRecorder(
                  semanticLabel: actionName == null
                      ? null
                      : l10n.settingsA11yKeybindRecordFor(actionName),
                  combo: entry.combo,
                  onChanged: (StoredKeybindCombo combo) => unawaited(
                    notifier.updateCustomKeybind(entry.copyWith(combo: combo)),
                  ),
                ),
                if (entry.combo.hasTriggerInput)
                  FluxerButton.ghost(
                    size: FluxerButtonSize.compact,
                    isSquare: true,
                    icon: PhosphorIconsBold.x,
                    semanticLabel: actionName == null
                        ? l10n.keybindRecorderClear
                        : l10n.settingsA11yKeybindClearFor(actionName),
                    onPressed: () => unawaited(
                      notifier.updateCustomKeybind(
                        entry.copyWith(combo: entry.combo.cleared()),
                      ),
                    ),
                  ),
                FluxerToggleSwitch(
                  semanticLabel: actionName == null
                      ? l10n.settingsA11yKeybindEnabled
                      : l10n.settingsA11yKeybindEnabledFor(actionName),
                  value: entry.enabled,
                  onChanged: (bool value) => unawaited(
                    notifier.updateCustomKeybind(
                      entry.copyWith(enabled: value),
                    ),
                  ),
                ),
                KeybindOptionsButton(
                  semanticLabel: actionName == null
                      ? l10n.keybindsCustomOptions
                      : l10n.a11yMoreOptionsFor(actionName),
                  onOpen: (Offset position) => showCustomKeybindRowMenu(
                    context,
                    ref,
                    position: position,
                    entry: entry,
                  ),
                ),
              ],
            ),
            if (action == null) ...<Widget>[
              SizedBox(height: layout.s2),
              Text(l10n.keybindsChooseActionHint, style: hintStyle),
            ],
            if (conflictLabel != null) ...<Widget>[
              SizedBox(height: layout.s2),
              Semantics(
                liveRegion: true,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      PhosphorIconsFill.warning,
                      size: 14,
                      color: colors.statusWarning,
                    ),
                    SizedBox(width: layout.s1),
                    Flexible(
                      child: Text(
                        l10n.keybindsConflictsWith(conflictLabel!),
                        style: hintStyle.copyWith(color: colors.statusWarning),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
