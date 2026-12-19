import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';

final Provider<List<DefaultKeybind>> defaultKeybindsProvider =
    Provider<List<DefaultKeybind>>(
      (Ref ref) => buildDefaultKeybinds(
        favorites: ref.watch(favoritesEnabledProvider),
        tabs: ref.watch(accountTabsEnabledProvider),
      ),
    );
