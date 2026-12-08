import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/app/startup_gateway_fallback_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_maintenance_active_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_voice_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gateway_reconnect_provider.g.dart';

const Duration kGatewayReconnectFailureTimeout = Duration(seconds: 8);
const Duration kGatewayResumeReconnectFailureTimeout = Duration(seconds: 15);
const Duration kGatewayFailureScreenRetryTimeout = Duration(seconds: 30);
const Duration kBackgroundGatewayDisconnectGrace = Duration(seconds: 45);
const Duration kResumeReconnectDelay = Duration(milliseconds: 500);
const Duration kConnectivityReconnectDebounce = Duration(milliseconds: 500);
const Duration kReconnectBannerDelay = Duration(seconds: 2);
const Duration kReconnectBannerSuccessHold = Duration(milliseconds: 1400);

enum GatewayReconnectBannerPhase { hidden, reconnecting, connected }

@Riverpod(keepAlive: true)
class GatewayResumeReconnectInFlight extends _$GatewayResumeReconnectInFlight {
  @override
  bool build() => false;

  void setInFlight({required bool value}) {
    if (state == value) {
      return;
    }
    state = value;
  }
}

Future<void> nudgeGatewayConnectionReconnect(
  GatewayConnection connection, {
  void Function({required bool inFlight})? onResumeReconnectInFlight,
  Future<bool> Function() hasConnectivity = _hasAnyConnectivity,
  bool forceReconnect = false,
}) async {
  var holdInFlightUntilOnline = false;
  onResumeReconnectInFlight?.call(inFlight: true);
  try {
    var hasConnection = await hasConnectivity();
    if (!hasConnection) {
      await Future<void>.delayed(kResumeReconnectDelay);
      hasConnection = await hasConnectivity();
    }
    if (!hasConnection) {
      talker.warning('[Gateway] Reconnect skipped: no connectivity');
      return;
    }
    talker.info('[Gateway] Reconnect nudge starting');
    if (connection.isReconnectSuspended) {
      await connection.unsuspendAndReconnect();
      holdInFlightUntilOnline = onResumeReconnectInFlight != null;
      return;
    }
    final GatewayState state = connection.state;
    if (state == GatewayState.connected) {
      if (forceReconnect || connection.isLikelyStale) {
        await connection.reconnectNow();
        holdInFlightUntilOnline =
            onResumeReconnectInFlight != null && !forceReconnect;
        return;
      }
      if (!await connection.verifyLiveness()) {
        holdInFlightUntilOnline = onResumeReconnectInFlight != null;
      }
      return;
    }
    if (state == GatewayState.connecting && !forceReconnect) {
      return;
    }
    await connection.reconnectNow();
    holdInFlightUntilOnline =
        onResumeReconnectInFlight != null && state == GatewayState.disconnected;
  } finally {
    if (!holdInFlightUntilOnline) {
      onResumeReconnectInFlight?.call(inFlight: false);
    }
  }
}

Future<void> nudgeGatewayReconnectAfterResume(
  GatewayConnection connection, {
  void Function({required bool inFlight})? onResumeReconnectInFlight,
  Future<bool> Function() hasConnectivity = _hasAnyConnectivity,
}) {
  return nudgeGatewayConnectionReconnect(
    connection,
    onResumeReconnectInFlight: onResumeReconnectInFlight,
    hasConnectivity: hasConnectivity,
  );
}

Future<bool> _hasAnyConnectivity() async {
  final List<ConnectivityResult> results = await Connectivity()
      .checkConnectivity();
  return results.any((ConnectivityResult r) => r != ConnectivityResult.none);
}

final Provider<Future<bool> Function()> gatewayConnectivityCheckProvider =
    Provider<Future<bool> Function()>((Ref ref) => _hasAnyConnectivity);

@Riverpod(keepAlive: true)
class GatewayDeviceOffline extends _$GatewayDeviceOffline {
  @override
  bool build() => false;

  void setOffline({required bool value}) {
    if (state == value) {
      return;
    }
    state = value;
  }
}

@Riverpod(keepAlive: true)
class AccountClosureInFlight extends _$AccountClosureInFlight {
  @override
  bool build() => false;

  void setInFlight({required bool value}) {
    if (state == value) {
      return;
    }
    state = value;
  }
}

bool shouldKeepGatewayConnectedForVoiceFromState({
  required bool isInVoice,
  required List<String> pendingIncomingChannelIds,
  bool hasCallKitIncoming = false,
}) {
  if (isInVoice || hasCallKitIncoming) {
    return true;
  }
  return pendingIncomingChannelIds.isNotEmpty;
}

class CallKitIncomingHold extends Notifier<bool> {
  @override
  bool build() => false;

  void setActive({required bool value}) {
    if (state == value) {
      return;
    }
    state = value;
  }
}

final NotifierProvider<CallKitIncomingHold, bool> callKitIncomingHoldProvider =
    NotifierProvider<CallKitIncomingHold, bool>(CallKitIncomingHold.new);

bool shouldKeepGatewayConnectedForVoice(Ref ref) {
  return shouldKeepGatewayConnectedForVoiceFromState(
    isInVoice: ref.read(voiceSessionProvider).isInVoice,
    pendingIncomingChannelIds: ref.read(pendingIncomingVoiceChannelIdsProvider),
    hasCallKitIncoming: ref.read(callKitIncomingHoldProvider),
  );
}

final Provider<bool> gatewayHeldInBackgroundProvider = Provider<bool>(
  (Ref ref) => switch (defaultTargetPlatform) {
    TargetPlatform.linux ||
    TargetPlatform.macOS ||
    TargetPlatform.windows => true,
    TargetPlatform.android ||
    TargetPlatform.iOS ||
    TargetPlatform.fuchsia => false,
  },
);

bool shouldHoldGatewayInBackground(Ref ref) {
  return ref.read(gatewayHeldInBackgroundProvider) ||
      shouldKeepGatewayConnectedForVoice(ref);
}

Future<bool> waitUntilGatewayConnected(
  GatewayConnection connection, {
  Duration timeout = const Duration(seconds: 15),
}) async {
  if (connection.state == GatewayState.connected) {
    return true;
  }
  try {
    if (connection.isReconnectSuspended) {
      await connection.unsuspendAndReconnect();
    } else if (connection.state != GatewayState.connecting &&
        connection.state != GatewayState.reconnecting) {
      await connection.reconnectNow();
    }
  } on Object {
    return false;
  }
  final DateTime deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (connection.state == GatewayState.connected) {
      return true;
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  return connection.state == GatewayState.connected;
}

Future<bool> waitUntilGatewayReadyForCall(
  Ref ref, {
  Duration timeout = const Duration(seconds: 20),
}) async {
  final GatewayConnection connection = ref.read(gatewayConnectionProvider);
  final bool connected = await waitUntilGatewayConnected(
    connection,
    timeout: timeout,
  );
  if (!connected) {
    return false;
  }
  if (ref.read(gatewayReadyProvider)) {
    return true;
  }
  final DateTime deadline = DateTime.now().add(const Duration(seconds: 10));
  while (DateTime.now().isBefore(deadline)) {
    if (ref.read(gatewayReadyProvider) &&
        connection.state == GatewayState.connected) {
      return true;
    }
    if (connection.state == GatewayState.failed) {
      return false;
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  return ref.read(gatewayReadyProvider) &&
      connection.state == GatewayState.connected;
}

@Riverpod(keepAlive: true)
class GatewayConnectionFailed extends _$GatewayConnectionFailed {
  @override
  bool build() => false;

  void setFailed({required bool value}) {
    if (state == value) {
      return;
    }
    state = value;
  }

  void reset() {
    state = false;
  }
}

@Riverpod(keepAlive: true)
Raw<StreamSubscription<GatewayState>?> gatewayStateListener(Ref ref) {
  final connection = ref.watch(gatewayConnectionProvider);
  Timer? failureTimer;
  GatewayState? reconnectingState;
  var failureTimeoutPasses = 0;

  void clearFailureTimer() {
    failureTimer?.cancel();
    failureTimer = null;
  }

  void markOnline() {
    clearFailureTimer();
    failureTimeoutPasses = 0;
    reconnectingState = null;
    ref
        .read(gatewayResumeReconnectInFlightProvider.notifier)
        .setInFlight(value: false);
    ref.read(serverReachableProvider.notifier).setReachable(value: true);
    ref.read(gatewayConnectionFailedProvider.notifier).reset();
    ref.read(gatewayDeviceOfflineProvider.notifier).setOffline(value: false);
  }

  void markFailed() {
    if (!ref.read(appUiForegroundProvider)) {
      return;
    }
    clearFailureTimer();
    failureTimeoutPasses = 0;
    reconnectingState = null;
    ref
        .read(gatewayResumeReconnectInFlightProvider.notifier)
        .setInFlight(value: false);
    ref.read(serverReachableProvider.notifier).setReachable(value: false);
    ref.read(gatewayConnectionFailedProvider.notifier).setFailed(value: true);
    ref.read(guildSyncProvider(readAccountUserId(ref)).notifier).clearAll();
  }

  var sessionExpiryProbeInFlight = false;
  Future<void> handlePossibleSessionExpiry() async {
    if (sessionExpiryProbeInFlight ||
        !ref.read(authStateProvider) ||
        ref.read(accountManagerProvider).isSwitching ||
        ref.read(accountClosureInFlightProvider)) {
      return;
    }
    sessionExpiryProbeInFlight = true;
    try {
      final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
      final bool expired = await ref
          .read(accountManagerProvider.notifier)
          .expireSessionIfInvalid();
      if (!expired) {
        return;
      }
      talker.warning('[Gateway] Session expired — signing out to login');
      markOnline();
      ref
          .read(toastProvider.notifier)
          .show(FluxerToast(message: l10n.sessionExpiredToast));
    } finally {
      sessionExpiryProbeInFlight = false;
    }
  }

  Duration failureTimeoutForCurrentReconnect() {
    if (ref.read(gatewayConnectionFailedProvider)) {
      return kGatewayFailureScreenRetryTimeout;
    }
    if (ref.read(gatewayResumeReconnectInFlightProvider)) {
      return kGatewayResumeReconnectFailureTimeout;
    }
    return kGatewayReconnectFailureTimeout;
  }

  Future<void> markFailedUnlessOffline(void Function() retryLater) async {
    final bool online = await ref.read(gatewayConnectivityCheckProvider)();
    if (!ref.mounted ||
        !ref.read(appUiForegroundProvider) ||
        connection.state == GatewayState.connected) {
      return;
    }
    if (!online) {
      talker.warning('[Gateway] Reconnect timeout while the device is offline');
      ref.read(gatewayDeviceOfflineProvider.notifier).setOffline(value: true);
      retryLater();
      return;
    }
    markFailed();
  }

  void scheduleFailureTimeout() {
    if (!ref.read(appUiForegroundProvider)) {
      clearFailureTimer();
      return;
    }
    clearFailureTimer();
    final Duration timeout = failureTimeoutForCurrentReconnect();
    failureTimer = Timer(timeout, () {
      if (!ref.read(appUiForegroundProvider)) {
        return;
      }
      if (connection.state != GatewayState.connected) {
        if (ref.read(gatewayConnectionFailedProvider)) {
          talker.warning(
            '[Gateway] Failure screen reconnect timeout — forcing reconnect',
          );
          unawaited(
            nudgeGatewayConnectionReconnect(connection, forceReconnect: true),
          );
          scheduleFailureTimeout();
          return;
        }
        if (failureTimeoutPasses == 0) {
          failureTimeoutPasses++;
          talker.warning(
            '[Gateway] Reconnect failure timeout — forcing reconnect',
          );
          unawaited(connection.reconnectNow());
          scheduleFailureTimeout();
          return;
        }
        failureTimeoutPasses = 0;
        talker.warning('[Gateway] Reconnect failure timeout reached');
        unawaited(markFailedUnlessOffline(scheduleFailureTimeout));
      }
    });
  }

  var maintenanceEscalationInFlight = false;
  Future<void> escalateForMaintenance() async {
    if (maintenanceEscalationInFlight ||
        !ref.read(appUiForegroundProvider) ||
        ref.read(gatewayConnectionFailedProvider) ||
        connection.state == GatewayState.connected) {
      return;
    }
    talker.warning('[Gateway] Instance maintenance in progress — taking over');
    maintenanceEscalationInFlight = true;
    try {
      await markFailedUnlessOffline(scheduleFailureTimeout);
    } finally {
      maintenanceEscalationInFlight = false;
    }
  }

  void handleReconnectingState(GatewayState state) {
    reconnectingState = state;
    ref.read(serverReachableProvider.notifier).setReachable(value: true);
    if (ref.read(instanceMaintenanceActiveProvider)) {
      unawaited(escalateForMaintenance());
    }
    if (failureTimer?.isActive ?? false) {
      return;
    }
    scheduleFailureTimeout();
  }

  ref
    ..listen<bool>(instanceMaintenanceActiveProvider, (
      bool? previous,
      bool next,
    ) {
      if (!next || (previous ?? false)) {
        return;
      }
      final GatewayState? state = reconnectingState;
      if (state == GatewayState.connecting ||
          state == GatewayState.reconnecting) {
        unawaited(escalateForMaintenance());
      }
    })
    ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
      if ((previous ?? false) && !next) {
        clearFailureTimer();
        return;
      }
      if ((previous ?? false) || !next) {
        return;
      }
      final GatewayState state = reconnectingState ?? connection.state;
      if (state == GatewayState.connecting ||
          state == GatewayState.reconnecting) {
        scheduleFailureTimeout();
      }
    });

  final subscription = connection.stateChanges.listen((GatewayState state) {
    switch (state) {
      case GatewayState.connected:
        markOnline();
      case GatewayState.connecting:
      case GatewayState.reconnecting:
        handleReconnectingState(state);
      case GatewayState.disconnected:
        reconnectingState = null;
      case GatewayState.failed:
        if (ref.read(accountClosureInFlightProvider)) {
          talker.info('[Gateway] Gateway closed after the account was closed');
          return;
        }
        talker.error('[Gateway] Fatal gateway close');
        markFailed();
        unawaited(handlePossibleSessionExpiry());
    }
  });

  ref.onDispose(() {
    clearFailureTimer();
    unawaited(subscription.cancel());
  });
  return subscription;
}

@Riverpod(keepAlive: true)
void gatewayForegroundListener(Ref ref) {
  Timer? backgroundDisconnectTimer;

  void clearBackgroundDisconnectTimer() {
    backgroundDisconnectTimer?.cancel();
    backgroundDisconnectTimer = null;
  }

  ref
    ..onDispose(clearBackgroundDisconnectTimer)
    ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
      if ((previous ?? true) && !next) {
        clearBackgroundDisconnectTimer();
        backgroundDisconnectTimer = Timer(
          kBackgroundGatewayDisconnectGrace,
          () {
            backgroundDisconnectTimer = null;
            if (ref.read(appUiForegroundProvider) ||
                WidgetsBinding.instance.lifecycleState ==
                    AppLifecycleState.resumed) {
              return;
            }
            if (shouldHoldGatewayInBackground(ref)) {
              return;
            }
            final GatewayConnection connection = ref.read(
              gatewayConnectionProvider,
            );
            if (connection.isReconnectSuspended) {
              return;
            }
            final GatewayState state = connection.state;
            if (state == GatewayState.connected ||
                state == GatewayState.connecting ||
                state == GatewayState.reconnecting) {
              talker.info('[Gateway] Background suspend — disconnecting');
              unawaited(connection.suspend());
            }
          },
        );
        return;
      }
      if ((previous ?? true) || !next) {
        return;
      }
      clearBackgroundDisconnectTimer();
      final GatewayConnection connection = ref.read(gatewayConnectionProvider);
      if (connection.isReconnectSuspended) {
        talker.info('[Gateway] App resumed from background suspend');
      } else if (connection.state == GatewayState.connected &&
          !connection.isLikelyStale) {
        talker.info('[Gateway] App resumed, probing the socket');
      } else {
        talker.info('[Gateway] App resumed, reconnecting');
      }
      unawaited(
        nudgeGatewayReconnectAfterResume(
          connection,
          onResumeReconnectInFlight: ({required bool inFlight}) {
            ref
                .read(gatewayResumeReconnectInFlightProvider.notifier)
                .setInFlight(value: inFlight);
          },
        ),
      );
    });
}

@Riverpod(keepAlive: true)
class GatewayReconnectBanner extends _$GatewayReconnectBanner {
  Timer? _successHideTimer;

  @override
  GatewayReconnectBannerPhase build() {
    ref.onDispose(_cancelSuccessHide);
    return GatewayReconnectBannerPhase.hidden;
  }

  void _cancelSuccessHide() {
    _successHideTimer?.cancel();
    _successHideTimer = null;
  }

  void showReconnecting() {
    _cancelSuccessHide();
    state = GatewayReconnectBannerPhase.reconnecting;
  }

  void showConnected() {
    _cancelSuccessHide();
    state = GatewayReconnectBannerPhase.connected;
    _successHideTimer = Timer(kReconnectBannerSuccessHold, hide);
  }

  void hide() {
    _cancelSuccessHide();
    state = GatewayReconnectBannerPhase.hidden;
  }
}

@Riverpod(keepAlive: true)
void gatewayReconnectBannerListener(Ref ref) {
  GatewayState? previousState;
  var reconnectBannerShown = false;
  Timer? pendingReconnectBannerTimer;
  final connection = ref.watch(gatewayConnectionProvider);

  void clearPendingReconnectBanner() {
    pendingReconnectBannerTimer?.cancel();
    pendingReconnectBannerTimer = null;
  }

  void hideBanner() {
    reconnectBannerShown = false;
    ref.read(gatewayReconnectBannerProvider.notifier).hide();
  }

  bool isReconnectingState(GatewayState state) {
    return state == GatewayState.connecting ||
        state == GatewayState.reconnecting;
  }

  ref
    ..listen<bool>(gatewayConnectionFailedProvider, (
      bool? previous,
      bool next,
    ) {
      if (!next) {
        return;
      }
      clearPendingReconnectBanner();
      hideBanner();
    })
    ..listen<StartupGatewayFallback>(startupGatewayFallbackProvider, (
      StartupGatewayFallback? previous,
      StartupGatewayFallback next,
    ) {
      if (next != StartupGatewayFallback.cachedShell ||
          connection.state == GatewayState.connected ||
          ref.read(gatewayConnectionFailedProvider)) {
        return;
      }
      clearPendingReconnectBanner();
      reconnectBannerShown = true;
      ref.read(gatewayReconnectBannerProvider.notifier).showReconnecting();
    });

  final subscription = connection.stateChanges.listen((GatewayState state) {
    if (ref.read(gatewayConnectionFailedProvider)) {
      clearPendingReconnectBanner();
      hideBanner();
      previousState = state;
      return;
    }
    final GatewayState? prior = previousState;
    previousState = state;
    final bool isConnected = state == GatewayState.connected;
    if (isConnected) {
      clearPendingReconnectBanner();
      if (reconnectBannerShown) {
        reconnectBannerShown = false;
        ref.read(gatewayReconnectBannerProvider.notifier).showConnected();
      }
      return;
    }
    if (prior == null) {
      return;
    }
    final bool wasConnected = prior == GatewayState.connected;
    final bool isReconnecting = isReconnectingState(state);
    if (wasConnected && isReconnecting) {
      final GatewayReconnectBanner banner = ref.read(
        gatewayReconnectBannerProvider.notifier,
      );
      final GatewayReconnectBannerPhase phase = ref.read(
        gatewayReconnectBannerProvider,
      );
      if (phase == GatewayReconnectBannerPhase.connected) {
        reconnectBannerShown = true;
        banner.showReconnecting();
      } else if (!reconnectBannerShown) {
        clearPendingReconnectBanner();
        pendingReconnectBannerTimer = Timer(kReconnectBannerDelay, () {
          pendingReconnectBannerTimer = null;
          if (ref.read(gatewayConnectionFailedProvider)) {
            return;
          }
          if (!isReconnectingState(connection.state)) {
            return;
          }
          reconnectBannerShown = true;
          ref.read(gatewayReconnectBannerProvider.notifier).showReconnecting();
        });
      }
    }
  });

  ref.onDispose(() {
    clearPendingReconnectBanner();
    unawaited(subscription.cancel());
  });
}

@Riverpod(keepAlive: true)
Raw<StreamSubscription<List<ConnectivityResult>>?> connectivityListener(
  Ref ref,
) {
  final connection = ref.watch(gatewayConnectionProvider);
  Timer? debounceTimer;

  void clearDebounce() {
    debounceTimer?.cancel();
    debounceTimer = null;
  }

  final subscription = Connectivity().onConnectivityChanged.listen((
    List<ConnectivityResult> results,
  ) {
    final bool hasConnection = results.any(
      (ConnectivityResult r) => r != ConnectivityResult.none,
    );
    if (hasConnection) {
      ref.read(gatewayDeviceOfflineProvider.notifier).setOffline(value: false);
    }
    if (!hasConnection) {
      clearDebounce();
      return;
    }
    if (connection.state == GatewayState.connected) {
      clearDebounce();
      if (ref.read(appUiForegroundProvider)) {
        unawaited(connection.verifyLiveness());
      }
      return;
    }
    if ((!ref.read(appUiForegroundProvider) &&
            !ref.read(gatewayHeldInBackgroundProvider)) ||
        connection.isReconnectSuspended) {
      clearDebounce();
      return;
    }
    if (ref.read(gatewayConnectionFailedProvider)) {
      return;
    }
    clearDebounce();
    debounceTimer = Timer(kConnectivityReconnectDebounce, () {
      debounceTimer = null;
      final GatewayState state = connection.state;
      if (state == GatewayState.connected ||
          state == GatewayState.connecting ||
          state == GatewayState.failed) {
        return;
      }
      talker.info('[Gateway] Network restored, reconnecting');
      unawaited(connection.reconnectNow());
    });
  });

  ref.onDispose(() {
    clearDebounce();
    unawaited(subscription.cancel());
  });
  return subscription;
}
