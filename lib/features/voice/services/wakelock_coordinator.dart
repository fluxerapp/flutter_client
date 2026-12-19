import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/wakelock_policy.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

part 'wakelock_coordinator.g.dart';

final voiceWakelockEnabledProvider = Provider<bool>((Ref ref) {
  return voiceWakelockShouldBeEnabled(
    voice: ref.watch(voiceSessionProvider),
    watchedTileId: ref.watch(
      voiceScreenShareWatchTileProvider.select(
        (Set<String> ids) => ids.isEmpty ? null : ids.first,
      ),
    ),
    route: ref.watch(routeStateProvider),
    showsOverlay: ref.watch(
      voiceCallOverlayProvider.select(
        (VoiceCallOverlayState state) => state.showsOverlay,
      ),
    ),
  );
});

@Riverpod(keepAlive: true)
void voiceWakelockCoordinator(Ref ref) {
  var enabled = false;

  Future<void> apply({required bool shouldEnable}) async {
    if (shouldEnable == enabled) {
      return;
    }
    enabled = shouldEnable;
    try {
      await WakelockPlus.toggle(enable: shouldEnable);
    } on Object {
      // Unsupported platforms are best-effort.
    }
  }

  final ProviderSubscription<bool> subscription = ref.container.listen<bool>(
    voiceWakelockEnabledProvider,
    (_, bool shouldEnable) => unawaited(apply(shouldEnable: shouldEnable)),
    fireImmediately: true,
  );
  final AccountSessionsController? sessions = ref.read(accountSessionsProvider);
  final String? accountId = ref.read(sessionAccountIdProvider);
  bool isOtherAccountInCall() =>
      sessions?.callLease.otherHolder(accountId) != null;

  final FluxerVoiceProcessActivity activity =
      FluxerVoiceProcessActivity.instance;
  final ProviderSubscription<bool>? activitySubscription = activity.isSupported
      ? ref.container.listen<bool>(
          voiceSessionProvider.select(
            (VoiceSessionState state) => state.isInVoice,
          ),
          (_, bool inVoice) {
            if (inVoice || !isOtherAccountInCall()) {
              unawaited(activity.setActive(active: inVoice));
            }
          },
          fireImmediately: true,
        )
      : null;
  ref.onDispose(() {
    subscription.close();
    activitySubscription?.close();
    unawaited(apply(shouldEnable: false));
    if (!isOtherAccountInCall()) {
      unawaited(activity.setActive(active: false));
    }
  });
}
