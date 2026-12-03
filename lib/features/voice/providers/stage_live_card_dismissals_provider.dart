import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_live_card_dismissals_provider.g.dart';

const int _kMaxDismissals = 50;

@Riverpod(keepAlive: true)
class StageLiveCardDismissals extends _$StageLiveCardDismissals {
  @override
  List<String> build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    if (userId == null) {
      return const <String>[];
    }
    return List<String>.unmodifiable(
      _store.readAccount(
        LocalSettingKeys.stageLiveCardDismissed,
        userId: userId,
      ),
    );
  }

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  void dismiss(String instanceId) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null || state.contains(instanceId)) {
      return;
    }
    final List<String> next = <String>[...state, instanceId];
    if (next.length > _kMaxDismissals) {
      next.removeRange(0, next.length - _kMaxDismissals);
    }
    state = List<String>.unmodifiable(next);
    _store.writeAccount(
      LocalSettingKeys.stageLiveCardDismissed,
      state,
      userId: userId,
    );
  }
}
