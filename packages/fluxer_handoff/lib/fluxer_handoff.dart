import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_handoff/src/messages.g.dart';

final HandoffHostApi _api = HandoffHostApi();

bool? _handoffSupportedOverride;

bool get isHandoffSupported =>
    _handoffSupportedOverride ??
    (Platform.isAndroid || Platform.isIOS || Platform.isMacOS);

@visibleForTesting
void debugSetHandoffSupported({required bool? value}) {
  _handoffSupportedOverride = value;
}

Future<void> setHandoffTarget({
  required String path,
  required String instanceWebAppBase,
}) async {
  if (!isHandoffSupported) {
    return;
  }
  await _api.setHandoffTarget(
    HandoffTarget(path: path, instanceWebAppBase: instanceWebAppBase),
  );
}

Future<void> clearHandoffTarget() async {
  if (!isHandoffSupported) {
    return;
  }
  await _api.setHandoffTarget(null);
}
