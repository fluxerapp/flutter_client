import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/media/network_restored.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/startup_gateway_fallback_provider.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/instance/maintenance_active_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reconnect_provider.g.dart';

const Duration kGatewayUnreachableDelay = Duration(seconds: 20);
const Duration kGatewayProbeTimeout = Duration(seconds: 10);
const Duration kGatewayOfflineConfirmDelay = Duration(seconds: 2);
const Duration kBackgroundGatewayDisconnectGrace = Duration(seconds: 45);
const Duration kConnectivityReconnectDebounce = Duration(milliseconds: 500);
const Duration kReconnectBannerDelay = Duration(seconds: 2);
const Duration kReconnectBannerSuccessHold = Duration(milliseconds: 1400);

enum GatewayReconnectBannerPhase { hidden, reconnecting, connected }

Future<void> nudgeGatewayReconnect(
  GatewayConnection connection, {
  Duration probeTimeout = kGatewayProbeTimeout,
}) async {
  talker.info('[Gateway] Reconnect nudge starting');
  if (connection.isReconnectSuspended) {
    await connection.unsuspendAndReconnect();
    return;
  }
  switch (connection.state) {
    case GatewayState.connected:
      if (connection.isLikelyStale) {
        await connection.reconnectNow();
        return;
      }
      await connection.verifyLiveness(timeout: probeTimeout);
    case GatewayState.connecting:
      return;
    case GatewayState.reconnecting:
    case GatewayState.disconnected:
    case GatewayState.failed:
      await connection.reconnectNow();
  }
}

Future<bool> _hasAnyConnectivity() async {
  final List<ConnectivityResult> results = await Connectivity()
      .checkConnectivity();
  return results.any((ConnectivityResult r) => r != ConnectivityResult.none);
}

final Provider<Future<bool> Function()> gatewayConnectivityCheckProvider =
    Provider<Future<bool> Function()>((Ref ref) => _hasAnyConnectivity);

final Provider<Stream<List<ConnectivityResult>>>
gatewayConnectivityChangesProvider = Provider<Stream<List<ConnectivityResult>>>(
  (Ref ref) => Connectivity().onConnectivityChanged,
);

@Riverpod(keepAlive: true)
class GatewayDeviceOffline extends _$GatewayDeviceOffline {
  Timer? _confirmTimer;
  int _generation = 0;

  @override
  bool build() {
    ref.onDispose(() => _confirmTimer?.cancel());
    return false;
  }

  void setOffline({required bool value}) {
    _generation++;
    _confirmTimer?.cancel();
    _confirmTimer = null;
    if (state == value) {
      return;
    }
    state = value;
    if (!value) {
      NetworkRestored.instance.announce();
    }
  }

  void confirmAfterDelay(GatewayConnection connection) {
    final int generation = ++_generation;
    _confirmTimer?.cancel();
    _confirmTimer = Timer(kGatewayOfflineConfirmDelay, () {
      _confirmTimer = null;
      unawaited(_confirm(connection, generation));
    });
  }

  Future<void> _confirm(GatewayConnection connection, int generation) async {
    final bool online =
        await ref.read(gatewayConnectivityCheckProvider)() ||
        (connection.state == GatewayState.connected &&
            await connection.verifyLiveness());
    if (!ref.mounted || generation != _generation) {
      return;
    }
    setOffline(value: !online);
  }
}

bool isLinkDown(Ref ref) =>
    ref.read(gatewayDeviceOfflineProvider) ||
    !ref.read(serverReachableProvider);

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

bool sessionMayHoldGateway(Ref ref) {
  if (shouldHoldGatewayInBackground(ref)) {
    return true;
  }
  return switch (ref.read(sessionVisibilityProvider)) {
    SessionVisibility.active => ref.read(appUiForegroundProvider),
    SessionVisibility.warm => true,
    SessionVisibility.suspended => false,
  };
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
  Timer? unreachableTimer;
  var unreachableDue = false;

  bool isReconnecting() =>
      connection.state == GatewayState.connecting ||
      connection.state == GatewayState.reconnecting;

  void clearUnreachable() {
    unreachableTimer?.cancel();
    unreachableTimer = null;
    unreachableDue = false;
  }

  void markOnline() {
    clearUnreachable();
    ref.read(serverReachableProvider.notifier).setReachable(value: true);
    ref.read(gatewayConnectionFailedProvider.notifier).reset();
    ref.read(gatewayDeviceOfflineProvider.notifier).setOffline(value: false);
    NetworkRestored.instance.announce();
  }

  void markFailed() {
    if (!ref.read(appUiForegroundProvider)) {
      return;
    }
    clearUnreachable();
    ref.read(serverReachableProvider.notifier).setReachable(value: false);
    ref.read(gatewayConnectionFailedProvider.notifier).setFailed(value: true);
    ref.read(guildSyncProvider(readAccountUserId(ref)).notifier).clearAll();
  }

  var sessionExpiryProbeInFlight = false;
  Future<void> handlePossibleSessionExpiry() async {
    if (sessionExpiryProbeInFlight ||
        !ref.read(authStateProvider) ||
        ref.read(accountClosureInFlightProvider)) {
      return;
    }
    sessionExpiryProbeInFlight = true;
    try {
      final bool expired = await ref
          .read(accountManagerProvider.notifier)
          .expireSessionIfInvalid();
      if (!expired) {
        return;
      }
      talker.warning('[Gateway] Session expired — signing out to login');
      if (ref.mounted) {
        markOnline();
      }
    } finally {
      sessionExpiryProbeInFlight = false;
    }
  }

  Future<bool> isStillDownWhileOnline() async {
    final bool online = await ref.read(gatewayConnectivityCheckProvider)();
    if (!ref.mounted ||
        !ref.read(appUiForegroundProvider) ||
        connection.state == GatewayState.connected) {
      return false;
    }
    if (!online) {
      ref.read(gatewayDeviceOfflineProvider.notifier).setOffline(value: true);
    }
    return online;
  }

  Future<void> reportUnreachable() async {
    if (await isStillDownWhileOnline() &&
        connection.state == GatewayState.reconnecting) {
      ref.read(serverReachableProvider.notifier).setReachable(value: false);
    }
  }

  void scheduleUnreachable() {
    if (unreachableDue ||
        unreachableTimer != null ||
        !ref.read(appUiForegroundProvider)) {
      return;
    }
    unreachableTimer = Timer(kGatewayUnreachableDelay, () {
      unreachableTimer = null;
      unreachableDue = true;
      talker.warning('[Gateway] Still reconnecting');
      unawaited(reportUnreachable());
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
      if (await isStillDownWhileOnline()) {
        markFailed();
      }
    } finally {
      maintenanceEscalationInFlight = false;
    }
  }

  void handleReconnecting() {
    if (ref.read(instanceMaintenanceActiveProvider)) {
      unawaited(escalateForMaintenance());
    }
    if (unreachableDue) {
      unawaited(reportUnreachable());
      return;
    }
    scheduleUnreachable();
  }

  ref
    ..listen<bool>(instanceMaintenanceActiveProvider, (
      bool? previous,
      bool next,
    ) {
      if (next && !(previous ?? false) && isReconnecting()) {
        unawaited(escalateForMaintenance());
      }
    })
    ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
      if (!next) {
        clearUnreachable();
      } else if (!(previous ?? false) && isReconnecting()) {
        scheduleUnreachable();
      }
    });

  final subscription = connection.stateChanges.listen((GatewayState state) {
    switch (state) {
      case GatewayState.connected:
        markOnline();
      case GatewayState.connecting:
      case GatewayState.reconnecting:
        handleReconnecting();
      case GatewayState.disconnected:
        break;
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
    clearUnreachable();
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
            if (sessionMayHoldGateway(ref)) {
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
      ref
          .read(gatewayDeviceOfflineProvider.notifier)
          .confirmAfterDelay(connection);
      unawaited(nudgeGatewayReconnect(connection));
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
  final connection = ref.watch(gatewayConnectionProvider);
  var hasConnected = connection.state == GatewayState.connected;
  var bannerShown = false;
  Timer? pendingBannerTimer;

  void clearPendingBanner() {
    pendingBannerTimer?.cancel();
    pendingBannerTimer = null;
  }

  void showReconnecting() {
    clearPendingBanner();
    bannerShown = true;
    ref.read(gatewayReconnectBannerProvider.notifier).showReconnecting();
  }

  bool isReconnecting() =>
      connection.state == GatewayState.connecting ||
      connection.state == GatewayState.reconnecting;

  void update() {
    if (ref.read(gatewayConnectionFailedProvider)) {
      clearPendingBanner();
      bannerShown = false;
      ref.read(gatewayReconnectBannerProvider.notifier).hide();
      return;
    }
    final bool offline = ref.read(gatewayDeviceOfflineProvider);
    if (connection.state == GatewayState.connected && !offline) {
      clearPendingBanner();
      if (bannerShown) {
        bannerShown = false;
        ref.read(gatewayReconnectBannerProvider.notifier).showConnected();
      }
      return;
    }
    final bool shellShown =
        hasConnected ||
        ref.read(startupGatewayFallbackProvider) ==
            StartupGatewayFallback.cachedShell;
    if (!shellShown || bannerShown || (!offline && !isReconnecting())) {
      return;
    }
    if (offline ||
        ref.read(gatewayReconnectBannerProvider) ==
            GatewayReconnectBannerPhase.connected) {
      showReconnecting();
      return;
    }
    pendingBannerTimer ??= Timer(kReconnectBannerDelay, () {
      pendingBannerTimer = null;
      if (isReconnecting() && !ref.read(gatewayConnectionFailedProvider)) {
        showReconnecting();
      }
    });
  }

  ref
    ..listen<bool>(gatewayConnectionFailedProvider, (_, _) => update())
    ..listen<bool>(gatewayDeviceOfflineProvider, (_, _) => update())
    ..listen<StartupGatewayFallback>(startupGatewayFallbackProvider, (
      StartupGatewayFallback? previous,
      StartupGatewayFallback next,
    ) {
      if (next != StartupGatewayFallback.cachedShell ||
          connection.state == GatewayState.connected ||
          ref.read(gatewayConnectionFailedProvider)) {
        return;
      }
      showReconnecting();
    });

  final subscription = connection.stateChanges.listen((GatewayState state) {
    hasConnected = hasConnected || state == GatewayState.connected;
    update();
  });

  ref.onDispose(() {
    clearPendingBanner();
    unawaited(subscription.cancel());
  });
}

@Riverpod(keepAlive: true)
Raw<StreamSubscription<List<ConnectivityResult>>?> connectivityListener(
  Ref ref,
) {
  final connection = ref.watch(gatewayConnectionProvider);
  Set<ConnectivityResult>? lastNetworks;
  Timer? debounceTimer;

  void clearDebounce() {
    debounceTimer?.cancel();
    debounceTimer = null;
  }

  void reconnect({required bool lostNetwork}) {
    switch (connection.state) {
      case GatewayState.reconnecting:
      case GatewayState.disconnected:
        talker.info('[Gateway] Network restored, reconnecting');
        unawaited(connection.reconnectNow());
      case GatewayState.connecting:
        if (lostNetwork) {
          talker.info('[Gateway] Network changed, restarting the connect');
          unawaited(connection.restartConnect());
        }
      case GatewayState.connected:
      case GatewayState.failed:
        return;
    }
  }

  final subscription = ref.read(gatewayConnectivityChangesProvider).listen((
    List<ConnectivityResult> results,
  ) {
    final Set<ConnectivityResult> networks = <ConnectivityResult>{
      for (final ConnectivityResult result in results)
        if (result != ConnectivityResult.none) result,
    };
    final Set<ConnectivityResult>? previous = lastNetworks;
    lastNetworks = networks;
    clearDebounce();
    final GatewayDeviceOffline deviceOffline = ref.read(
      gatewayDeviceOfflineProvider.notifier,
    );
    if (networks.isEmpty) {
      deviceOffline.confirmAfterDelay(connection);
      return;
    }
    deviceOffline.setOffline(value: false);
    if (connection.isReconnectSuspended || !sessionMayHoldGateway(ref)) {
      return;
    }
    final bool lostNetwork =
        previous != null && previous.difference(networks).isNotEmpty;
    if (connection.state == GatewayState.connected) {
      unawaited(
        connection.verifyLiveness(
          timeout: lostNetwork ? kGatewayLivenessTimeout : kGatewayProbeTimeout,
        ),
      );
      return;
    }
    if (ref.read(gatewayConnectionFailedProvider)) {
      return;
    }
    debounceTimer = Timer(kConnectivityReconnectDebounce, () {
      debounceTimer = null;
      reconnect(lostNetwork: lostNetwork);
    });
  });

  ref.onDispose(() {
    clearDebounce();
    unawaited(subscription.cancel());
  });
  return subscription;
}
