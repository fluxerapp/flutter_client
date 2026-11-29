import 'dart:io';

import 'package:fluxer_handoff/src/messages.g.dart';

final HandoffHostApi _api = HandoffHostApi();

Future<void> setHandoffTarget({
  required String path,
  required String instanceWebAppBase,
}) async {
  if (!Platform.isAndroid) {
    return;
  }
  await _api.setHandoffTarget(
    HandoffTarget(path: path, instanceWebAppBase: instanceWebAppBase),
  );
}

Future<void> clearHandoffTarget() async {
  if (!Platform.isAndroid) {
    return;
  }
  await _api.setHandoffTarget(null);
}
