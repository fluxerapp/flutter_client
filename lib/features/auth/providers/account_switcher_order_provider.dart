import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/domain/switcher_account_order.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';

class AccountSwitcherOrderNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => ref
      .read(localSettingsStoreProvider)
      .read(LocalSettingKeys.accountSwitcherOrder);

  void setOrder(List<String> userIds) {
    final List<String> next = List<String>.unmodifiable(userIds);
    state = next;
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.accountSwitcherOrder, next);
  }
}

final NotifierProvider<AccountSwitcherOrderNotifier, List<String>>
accountSwitcherOrderProvider =
    NotifierProvider<AccountSwitcherOrderNotifier, List<String>>(
      AccountSwitcherOrderNotifier.new,
    );

final Provider<List<StoredAccount>> switcherAccountsProvider =
    Provider<List<StoredAccount>>(
      (Ref ref) => switcherAccountOrder(
        ref.watch(accountManagerProvider.select((s) => s.accounts)),
        savedOrder: ref.watch(accountSwitcherOrderProvider),
      ),
    );
