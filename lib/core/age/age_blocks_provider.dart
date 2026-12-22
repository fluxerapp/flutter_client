import 'package:clock/clock.dart';
import 'package:fluxer_app/core/instance/account_instance_key.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'age_blocks_provider.g.dart';

enum AgeBlockStatus { none, blocked, accountRemoved }

@Riverpod(keepAlive: true)
class AgeBlocks extends _$AgeBlocks {
  static const Duration _kDuration = Duration(days: 1);
  static const String _kUntil = 'until';
  static const String _kAccountRemoved = 'account_removed';

  @override
  LocalSettingJson build() {
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    void sync() => state = store.read(LocalSettingKeys.ageBlocks);
    store.addListener(sync);
    ref.onDispose(() => store.removeListener(sync));
    return store.read(LocalSettingKeys.ageBlocks);
  }

  AgeBlockStatus statusFor(InstanceConfigSnapshot instance) {
    final Object? entry = state[instanceKeyOf(instance)];
    if (entry is! Map<String, Object?>) {
      return AgeBlockStatus.none;
    }
    final Object? until = entry[_kUntil];
    if (until is! int || until <= clock.now().millisecondsSinceEpoch) {
      return AgeBlockStatus.none;
    }
    return entry[_kAccountRemoved] == true
        ? AgeBlockStatus.accountRemoved
        : AgeBlockStatus.blocked;
  }

  void blockAfterRemoval(InstanceConfigSnapshot instance) =>
      _write(instance, <String, Object?>{
        _kUntil: clock.now().add(_kDuration).millisecondsSinceEpoch,
        _kAccountRemoved: true,
      });

  void acknowledgeRemoval(InstanceConfigSnapshot instance) {
    final Object? entry = state[instanceKeyOf(instance)];
    if (entry is Map<String, Object?> && entry[_kAccountRemoved] == true) {
      _write(instance, <String, Object?>{_kUntil: entry[_kUntil]});
    }
  }

  void _write(InstanceConfigSnapshot instance, LocalSettingJson entry) =>
      ref.read(localSettingsStoreProvider).write(
        LocalSettingKeys.ageBlocks,
        <String, Object?>{...state, instanceKeyOf(instance): entry},
      );
}
