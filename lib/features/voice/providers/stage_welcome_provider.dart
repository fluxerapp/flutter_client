import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_welcome_provider.g.dart';

@Riverpod(keepAlive: true)
class StageWelcomePrompt extends _$StageWelcomePrompt {
  @override
  bool build() => false;

  void request() {
    final String? userId = accountUserIdOrNull(ref);
    if (state || userId == null) {
      return;
    }
    if (ref
        .read(localSettingsStoreProvider)
        .readAccount(LocalSettingKeys.stageWelcomeSeen, userId: userId)) {
      return;
    }
    state = true;
  }

  void markSeen() {
    final String? userId = accountUserIdOrNull(ref);
    state = false;
    if (userId == null) {
      return;
    }
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(LocalSettingKeys.stageWelcomeSeen, true, userId: userId);
  }
}
