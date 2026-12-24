import 'dart:async';

class VoiceConnectAborted implements Exception {
  const VoiceConnectAborted();
}

Future<void> connectUnlessAborted({
  required Future<void> Function() connect,
  required Future<void> aborted,
  required Future<void> Function() onLateConnect,
}) async {
  final Future<void> connecting = connect();
  final bool connected = await Future.any<bool>(<Future<bool>>[
    connecting.then((_) => true),
    aborted.then((_) => false),
  ]);
  if (connected) {
    return;
  }
  unawaited(connecting.then((_) => onLateConnect()).catchError((Object _) {}));
  throw const VoiceConnectAborted();
}
