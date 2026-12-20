import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/default_keybinds_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/effective_keybind_chips.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<String> watchActionShortcut(
  WidgetRef ref,
  FluxerLocalizations l10n,
  KeybindAction action,
) {
  final DefaultKeybind? entry = ref
      .watch(defaultKeybindsProvider)
      .where((DefaultKeybind entry) => entry.action == action)
      .firstOrNull;
  if (entry == null) {
    return const <String>[];
  }
  return effectiveKeybindChipGroups(
        l10n: l10n,
        entry: entry,
        preferences: ref.watch(keybindPreferencesProvider),
      ).firstOrNull ??
      const <String>[];
}
