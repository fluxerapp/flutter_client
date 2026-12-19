import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';

enum AccountLoadState { unloaded, loading, ready, failed }

class AccountSession {
  AccountSession({
    required this.accountId,
    required this.container,
    required this.database,
    required this.navigatorKeys,
  });

  final String? accountId;
  final ProviderContainer container;
  final FluxerDatabase database;
  final ShellNavigatorKeys navigatorKeys;

  AccountLoadState loadState = AccountLoadState.loading;
  DateTime lastFocusedAt = DateTime.now();
  DateTime? callSince;
  bool disposed = false;

  Future<void> dispose() async {
    if (disposed) {
      return;
    }
    disposed = true;
    container.dispose();
    await database.close();
  }
}
