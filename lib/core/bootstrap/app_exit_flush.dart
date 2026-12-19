import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/desktop/window/window_state.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/observability/fluxer_observability.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/talker.dart';

const Duration _kExitStepTimeout = Duration(seconds: 2);

final Expando<Future<void>> _exitFlushes = Expando<Future<void>>();

/// Writes pending window state, local settings and gateway batches, then
/// settles the database. Runs once per [container], never throws, and gives
/// each step at most two seconds.
Future<void> flushAppForExit(ProviderContainer container) =>
    _exitFlushes[container] ??= _flushAppForExit(container);

Future<void> _flushAppForExit(ProviderContainer container) async {
  final Stopwatch elapsed = Stopwatch()..start();
  // Window state is written into the local settings store, so it goes first.
  await _exitStep('window_state', flushDesktopWindowState);
  if (container.read(localSettingsStoreProvider.exists)) {
    await _exitStep(
      'local_settings',
      () => container.read(localSettingsStoreProvider).flush(),
    );
  }
  final AccountSessionsController? sessions = container.read(
    accountSessionsProvider,
  );
  if (sessions != null) {
    await _exitStep('accounts', sessions.settleForExit);
    talker.info('[AppExit] Flushed in ${elapsed.elapsedMilliseconds} ms');
    return;
  }
  if (container.read(gatewayWriteBatcherFlushAllProvider.exists)) {
    await _exitStep(
      'write_batchers',
      () => container.read(gatewayWriteBatcherFlushAllProvider)(),
    );
  }
  // The process exits without closing the database, so committed pages would
  // otherwise stay only in the write-ahead log. Last, because the steps above
  // write.
  if (container.read(fluxerDatabaseProvider.exists)) {
    await _exitStep(
      'database_settle',
      () => container.read(fluxerDatabaseProvider).settleForExit(),
    );
  }
  talker.info('[AppExit] Flushed in ${elapsed.elapsedMilliseconds} ms');
}

Future<void> _exitStep(String name, Future<void> Function() step) async {
  try {
    await step().timeout(_kExitStepTimeout);
  } on Object catch (error, stack) {
    FluxerObservability.instance.reportUncaughtError(
      error,
      stack,
      library: 'app.exit.$name',
    );
  }
}
