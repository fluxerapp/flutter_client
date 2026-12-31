import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_quality_provider.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';

const Duration _kMinShown = Duration(milliseconds: 180);
const Duration _kReconnectGrace = Duration(milliseconds: 400);
const Duration _kReconnectMinShown = Duration(milliseconds: 400);

final showsEnginePanelProvider = Provider<bool>((Ref ref) {
  final (
    bool failed,
    VoiceConnectFailure? failure,
    bool engine,
    bool other,
  ) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (
        s.connectFailed,
        s.connectFailedTarget?.failure,
        s.engine != null,
        s.transport != null || s.liveKitRoom != null,
      ),
    ),
  );
  return failed
      ? failure != null
      : engine || !other && ref.watch(expectsEngineProvider);
});

final NotifierProvider<ConnectionDisplayNotifier, ConnectionDisplay?>
connectionDisplayProvider =
    NotifierProvider.autoDispose<ConnectionDisplayNotifier, ConnectionDisplay?>(
      ConnectionDisplayNotifier.new,
    );

class ConnectionDisplayNotifier extends Notifier<ConnectionDisplay?> {
  ConnectionDisplay? _shown;
  DateTime? _shownAt;
  DateTime? _reconnectingSince;
  DateTime? _reconnectingShownAt;
  String? _securedConnection;
  ConnectionQuality? _lastQuality;
  Timer? _wake;

  @override
  ConnectionDisplay? build() {
    ref.onDispose(() => _wake?.cancel());
    final ConnectionDisplay? live = _live();
    final ConnectionDisplay? shown = _shown;
    if (live == null || shown == null) {
      _shownAt = null;
      return _shown = live;
    }
    final DateTime now = clock.now();
    if (!live.looksLike(shown)) {
      final DateTime? free = _shownAt?.add(_kMinShown);
      if (free != null && now.isBefore(free)) {
        _wakeIn(free.difference(now));
        return shown;
      }
      _shownAt = now;
    }
    return _shown = live;
  }

  void _wakeIn(Duration delay) {
    _wake?.cancel();
    _wake = Timer(delay, ref.invalidateSelf);
  }

  ConnectionDisplay? _live() {
    final (:VoiceConnectFailure? failure, :String? connectionId) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (
          failure: s.connectFailed ? s.connectFailedTarget?.failure : null,
          connectionId: s.activeConnectionId,
        ),
      ),
    );
    final (bool inVoice, bool connected, bool reconnecting) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.isInVoice, s.isConnected, s.isReconnecting),
      ),
    );
    if (failure != null) {
      _reconnectingSince = _reconnectingShownAt = null;
      _lastQuality = null;
      return ConnectionDisplay(
        status: ConnectionStatus.failed,
        failure: failure,
      );
    }
    if (!inVoice) {
      _securedConnection = null;
      _lastQuality = null;
      return null;
    }
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    final StageRole? stageRole = stage == null
        ? null
        : ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId));
    if (_showsReconnecting(reconnecting: reconnecting)) {
      return ConnectionDisplay(
        status: ConnectionStatus.reconnecting,
        quality: _lastQuality,
        stageRole: stageRole,
      );
    }
    if (!connected) {
      return ConnectionDisplay(
        status: ConnectionStatus.connecting,
        stageRole: stageRole,
      );
    }
    if (_isSecured()) {
      _securedConnection = connectionId;
    }
    return ConnectionDisplay(
      status: connectionId == _securedConnection
          ? ConnectionStatus.connected
          : ConnectionStatus.securing,
      quality: _lastQuality = ref.watch(connectionQualityProvider),
      stageRole: stageRole,
    );
  }

  bool _isSecured() {
    final EngineTransport? engine = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine),
    );
    return ref.watch(
      callPrivacyProvider.select(
        (CallPrivacy? privacy) =>
            privacy == null ||
            privacy.code != null ||
            (engine?.call.remote.isEmpty ?? true),
      ),
    );
  }

  bool _showsReconnecting({required bool reconnecting}) {
    final DateTime now = clock.now();
    if (reconnecting) {
      final DateTime since = _reconnectingSince ??= now;
      final Duration waited = now.difference(since);
      if (_reconnectingShownAt == null && waited < _kReconnectGrace) {
        _wakeIn(_kReconnectGrace - waited);
        return false;
      }
      _reconnectingShownAt ??= now;
      return true;
    }
    _reconnectingSince = null;
    if (_reconnectingShownAt case final DateTime shownAt) {
      final Duration shown = now.difference(shownAt);
      if (shown < _kReconnectMinShown) {
        _wakeIn(_kReconnectMinShown - shown);
        return true;
      }
      _reconnectingShownAt = null;
    }
    return false;
  }
}
