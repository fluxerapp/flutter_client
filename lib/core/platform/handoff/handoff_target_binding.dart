import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/platform/handoff/handoff_target.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_handoff/fluxer_handoff.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'handoff_target_binding.g.dart';

typedef HandoffLocation = ({String path, String instanceWebAppBase});

@Riverpod(keepAlive: true)
HandoffLocation? handoffLocation(Ref ref) {
  if (!ref.watch(authStateProvider)) {
    return null;
  }
  final RouteState route = ref.watch(routeStateProvider);
  final String? path = handoffPathFor(
    location: route.location,
    shellLocation: route.activeBranchLocation,
  );
  if (path == null) {
    return null;
  }
  return (
    path: path,
    instanceWebAppBase: ref.watch(instanceWebAppBaseUrlProvider),
  );
}

@Riverpod(keepAlive: true)
void handoffTargetBinding(Ref ref) {
  if (!Platform.isAndroid) {
    return;
  }

  Future<void> publish(HandoffLocation? location) async {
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

  ref.listen<HandoffLocation?>(handoffLocationProvider, (
    HandoffLocation? previous,
    HandoffLocation? next,
  ) {
    unawaited(publish(next));
  }, fireImmediately: true);
}
