import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/desktop/idle/away_provider.dart';
import 'package:fluxer_app/core/gateway/lifecycle_presence.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'presence_coordinator.g.dart';

const GatewayPresence kInactiveAccountPresence = GatewayPresence(
  status: 'invisible',
  afk: true,
  mobile: true,
);

const Duration kBackgroundAckFlushTimeout = Duration(seconds: 5);

@Riverpod(keepAlive: true)
void gatewayPresenceCoordinator(Ref ref) {
  bindGatewayPresenceCoordinator(ref, mobileOs: isFluxerNativeMobileOs);
}

@visibleForTesting
void bindGatewayPresenceCoordinator(Ref ref, {required bool mobileOs}) {
  GatewayPresence? lastSent;
  int ackFlushesBeforeAfk = 0;
  bool hasReportedAway = false;

  bool isActive() {
    if (mobileOs) {
      return ref.read(appUiForegroundProvider) || ackFlushesBeforeAfk > 0;
    }
    return !ref.read(desktopAwayProvider);
  }

  void sync() {
    if (!ref.read(gatewayHasAuthTokenProvider)) {
      return;
    }
    final UserSettingsResponse? settings = ref.read(userSettingsStatusProvider);
    final bool hidden = mobileOs && !isActiveSession(ref);
    final bool active = !hidden && isActive();
    if (!mobileOs) {
      if (settings == null || (active && !hasReportedAway)) {
        return;
      }
      hasReportedAway = true;
    }
    final GatewayPresence presence = hidden
        ? kInactiveAccountPresence
        : buildGatewayLifecyclePresence(
            isForeground: active,
            status: settings?.status ?? 'online',
            customStatus: gatewayCustomStatusFromSettings(
              settings?.customStatus,
            ),
            mobile: mobileOs,
            markAfkWhenBackgrounded: true,
          );
    final GatewayPresence? previous = lastSent;
    if (previous != null && sameGatewayPresence(previous, presence)) {
      return;
    }
    lastSent = presence;
    ref.read(gatewayConnectionProvider).updatePresence(presence);
  }

  Future<void> syncAfterAckFlush() async {
    ackFlushesBeforeAfk += 1;
    try {
      await ref
          .read(ackBatcherProvider)
          .flushPending(force: true)
          .timeout(kBackgroundAckFlushTimeout, onTimeout: () {});
    } finally {
      ackFlushesBeforeAfk -= 1;
    }
    if (ref.mounted) {
      sync();
    }
  }

  if (mobileOs) {
    ref
      ..listen<SessionVisibility>(sessionVisibilityProvider, (_, _) => sync())
      ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
        if ((previous ?? false) && !next) {
          unawaited(syncAfterAckFlush());
          return;
        }
        sync();
      });
  } else {
    ref.listen<bool>(desktopAwayProvider, (_, _) => sync());
  }
  ref
    ..listen<UserSettingsResponse?>(
      userSettingsStatusProvider,
      (_, _) => sync(),
    )
    ..listen<GatewayConnection>(gatewayConnectionProvider, (_, _) {
      lastSent = null;
      hasReportedAway = false;
      sync();
    })
    ..listen<int>(gatewaySessionRecoveryProvider, (_, _) {
      lastSent = null;
      sync();
    });
  sync();
}
