import 'dart:io';

import 'package:fluxer_handoff/src/messages.g.dart';

final HandoffHostApi _api = HandoffHostApi();

bool get isHandoffSupported =>
    Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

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
