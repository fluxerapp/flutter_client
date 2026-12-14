import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'rollout_provider.g.dart';

@Riverpod(keepAlive: true)
bool favoritesEnabled(Ref ref) {
  final String? userId = ref.watch(currentUserIdProvider);
  if (userId == null) {
    return false;
  }
  final bool? assigned = ref.watch(
    experimentsProvider.select(
      (ExperimentAssignmentsResponseAssignments? assignments) =>
          assignments == null ? null : assignments.favorites?.enabled ?? false,
    ),
  );
  final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
  final bool persisted = store.readAccount(
    LocalSettingKeys.favoritesRolloutEnabled,
    userId: userId,
  );
  if (assigned == null) {
    return persisted;
  }
  if (assigned != persisted) {
    if (assigned) {
      store.writeAccount(
        LocalSettingKeys.favoritesRolloutEnabled,
        true,
        userId: userId,
      );
    } else {
      store.removeAccount(
        LocalSettingKeys.favoritesRolloutEnabled,
        userId: userId,
      );
    }
  }
  return assigned;
}

bool readFavoritesEnabledFor(LocalSettingsStore store, String? userId) =>
    userId != null &&
    store.readAccount(LocalSettingKeys.favoritesRolloutEnabled, userId: userId);
