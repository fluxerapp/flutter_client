import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';

final Provider<bool> accountRailAvailableProvider = Provider<bool>((Ref ref) {
  if (!ref.watch(accountTabsEnabledProvider)) {
    return false;
  }
  final int accounts = ref.watch(
    accountManagerProvider.select((state) => state.accounts.length),
  );
  final bool signingIn = ref.watch(sessionAccountIdProvider) == null;
  return accounts + (signingIn ? 1 : 0) >= 2;
});
