import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';

final Provider<bool> locationTabsEnabledProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(accountTabsEnabledProvider) && ref.watch(authStateProvider),
);
