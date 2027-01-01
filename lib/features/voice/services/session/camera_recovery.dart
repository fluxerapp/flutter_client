import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/session/foreground_gate.dart';

class CameraRecovery {
  CameraRecovery(this._ctx, this._gate);

  static const List<Duration> _kDelays = <Duration>[
    Duration.zero,
    Duration(seconds: 2),
    Duration(seconds: 5),
  ];
  static const Duration _kDelivering = Duration(seconds: 6);

  final SessionContext _ctx;
  final ForegroundGate _gate;
  int _attempts = 0;
  DateTime? _restartedAt;
  Timer? _timer;

  void onStalled(int connection) {
    if (_isCurrent(connection)) {
      final DateTime? restartedAt = _restartedAt;
      if (restartedAt == null ||
          clock.now().difference(restartedAt) > _kDelivering) {
        _attempts = 0;
      }
      _gate.run(this, () => _schedule(connection), anyAccount: true);
    }
  }

  void reset() {
    _timer?.cancel();
    _timer = null;
    _gate.cancel(this);
    _attempts = 0;
    _restartedAt = null;
  }

  bool _isCurrent(int connection) =>
      _ctx.ref.mounted && _ctx.state.engine?.call.connection == connection;

  void _schedule(int connection) {
    _timer?.cancel();
    if (_attempts == _kDelays.length) {
      talker.warning('[Voice] The camera stays silent, turning it off.');
      _run(connection, _ctx.roomEvents.stopStalledCamera);
      return;
    }
    _timer = Timer(_kDelays[_attempts], () {
      _timer = null;
      _gate.run(this, () {
        _attempts++;
        _run(connection, _ctx.roomEvents.restartStalledCamera);
      }, anyAccount: true);
    });
  }

  void _run(int connection, Future<void> Function() action) {
    if (!_isCurrent(connection)) {
      return;
    }
    _ctx.connection.runVoiceAsync(() async {
      await action();
      _restartedAt = clock.now();
    }, label: 'recover the camera');
  }
}
