import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';

final Provider<List<DefaultKeybind>> defaultKeybindsProvider =
    Provider<List<DefaultKeybind>>(
      (Ref ref) => buildDefaultKeybinds(
        favorites: ref.watch(favoritesEnabledProvider),
        tabs: ref.watch(locationTabsEnabledProvider),
        accounts: ref.watch(accountTabsEnabledProvider),
      ),
    );

final Provider<List<DefaultKeybind>> visibleDefaultKeybindsProvider =
    Provider<List<DefaultKeybind>>(
      (Ref ref) => ref
          .watch(defaultKeybindsProvider)
          .where((DefaultKeybind entry) => !entry.hideFromDefaults)
          .toList(),
    );
