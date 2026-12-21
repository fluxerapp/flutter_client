import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/platform/handoff/handoff_target.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_handoff/fluxer_handoff.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'handoff_target_binding.g.dart';

typedef _HandoffLocation = ({String path, String instanceWebAppBase});

_HandoffLocation? _currentLocation(Ref ref) {
  if (!ref.read(authStateProvider)) {
    return null;
  }
  final RouteState route = ref.read(routeStateProvider);
  final String? path = handoffPathFor(
    location: route.location,
    shellLocation: route.activeBranchLocation,
  );
  if (path == null) {
    return null;
  }
  return (
    path: path,
    instanceWebAppBase: ref.read(instanceWebAppBaseUrlProvider),
  );
}

@Riverpod(keepAlive: true)
void handoffTargetBinding(Ref ref) {
  if (!isHandoffSupported) {
    return;
  }

  Future<void> publish(_HandoffLocation? location) async {
    try {
      if (location == null) {
        await clearHandoffTarget();
        return;
      }
      await setHandoffTarget(
        path: location.path,
        instanceWebAppBase: location.instanceWebAppBase,
      );
    } on PlatformException catch (error) {
      talker.warning('[Handoff] Failed to publish target: ${error.code}');
    }
  }

  var hasPublished = false;
  _HandoffLocation? published;
  var refreshScheduled = false;

  void refresh() {
    refreshScheduled = false;
    if (!ref.mounted) {
      return;
    }
    if (!isActiveSession(ref)) {
      hasPublished = false;
      return;
    }
    final _HandoffLocation? next = _currentLocation(ref);
    if (hasPublished && next == published) {
      return;
    }
    hasPublished = true;
    published = next;
    unawaited(publish(next));
  }

  void scheduleRefresh() {
    if (refreshScheduled) {
      return;
    }
    refreshScheduled = true;
    scheduleMicrotask(refresh);
  }

  ref
    ..listen(sessionVisibilityProvider, (_, _) => scheduleRefresh())
    ..listen<bool>(authStateProvider, (_, _) => scheduleRefresh())
    ..listen(wellKnownProvider, (_, _) => scheduleRefresh())
    ..listen<RouteState>(
      routeStateProvider,
      (_, _) => scheduleRefresh(),
      fireImmediately: true,
    );
}
