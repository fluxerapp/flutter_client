import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/gifts/domain/purchase_choice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'purchase_choice_provider.g.dart';

@Riverpod(keepAlive: true)
class GiftLastPurchaseChoice extends _$GiftLastPurchaseChoice {
  @override
  GiftPurchaseChoice? build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    if (userId == null) {
      return null;
    }
    return GiftPurchaseChoice.fromJson(
      ref
          .read(localSettingsStoreProvider)
          .readAccount(LocalSettingKeys.giftLastPurchaseChoice, userId: userId),
    );
  }

  void remember(GiftPurchaseChoice choice) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return;
    }
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(
          LocalSettingKeys.giftLastPurchaseChoice,
          choice.toJson(),
          userId: userId,
        );
    state = choice;
  }
}
