import 'dart:async';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/utils/username_format.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'username_availability_provider.g.dart';

const Duration _kDebounce = Duration(milliseconds: 350);

@riverpod
Future<bool?> usernameAvailability(Ref ref, String username) async {
  final bool uniqueUsernames = ref.watch(
    authInstanceRuntimeConfigProvider.select(
      (config) => config.uniqueUsernames,
    ),
  );
  if (!uniqueUsernames || !isValidUsername(username)) {
    return null;
  }
  final Completer<void> settled = Completer<void>();
  final Timer debounce = Timer(_kDebounce, settled.complete);
  ref.onDispose(debounce.cancel);
  await settled.future;
  if (!ref.mounted) {
    return null;
  }
  try {
    return await ref.read(authRepositoryProvider).isUsernameAvailable(username);
  } on Exception catch (e) {
    talker.warning('[Auth] Username availability check failed: $e');
    return null;
  }
}
