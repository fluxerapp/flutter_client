// ignore_for_file: document_ignores, implementation_imports

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:livekit_client/src/managers/broadcast_manager.dart';

class BroadcastRequest {
  BroadcastRequest._(this._onStarted);

  static BroadcastRequest? _pending;

  final VoidCallback _onStarted;
  Timer? _timeout;

  static Future<void> start(VoidCallback onStarted, {Duration? timeout}) async {
    cancelPending();
    final BroadcastRequest request = _pending = BroadcastRequest._(onStarted);
    final BroadcastManager broadcast = BroadcastManager()
      ..shouldPublishTrack = false
      ..addListener(request._onChanged);
    if (timeout != null) {
      request._timeout = Timer(timeout, cancelPending);
    }
    try {
      await broadcast.requestActivation();
    } on Object {
      cancelPending();
      rethrow;
    }
  }

  static void cancelPending() {
    final BroadcastRequest? request = _pending;
    if (request == null) {
      return;
    }
    _pending = null;
    request._timeout?.cancel();
    BroadcastManager()
      ..removeListener(request._onChanged)
      ..shouldPublishTrack = true;
  }

  void _onChanged() {
    if (BroadcastManager().isBroadcasting) {
      cancelPending();
      _onStarted();
    }
  }
}
