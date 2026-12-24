import 'dart:async';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class ConnectWatchdogs {
  ConnectWatchdogs(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? _connectWatchdogTimer;

  int _connectWatchdogArmedGeneration = 0;

  Timer? _liveKitConnectWatchdogTimer;

  int _liveKitConnectWatchdogArmedGeneration = 0;

  void cancelConnectWatchdog() {
    _connectWatchdogTimer?.cancel();
    _connectWatchdogTimer = null;
    _ctx.events.queuedJoinRetryTimer?.cancel();
    _ctx.events.queuedJoinRetryTimer = null;
  }

  void cancelLiveKitConnectWatchdog() {
    _liveKitConnectWatchdogTimer?.cancel();
    _liveKitConnectWatchdogTimer = null;
  }

  void armLiveKitConnectWatchdog(int generation) {
    cancelLiveKitConnectWatchdog();
    _liveKitConnectWatchdogArmedGeneration = generation;
    _liveKitConnectWatchdogTimer = Timer(kLiveKitConnectWatchdogDuration, () {
      if (_liveKitConnectWatchdogArmedGeneration != generation) {
        return;
      }
      if (_ctx.connectGeneration != generation) {
        return;
      }
      if (!state.isConnecting || state.isConnected) {
        return;
      }
      talker.warning(
        '[Voice] LiveKit connect timed out after '
        '${kLiveKitConnectWatchdogDuration.inSeconds}s '
        '(generation=$generation, channelId=${state.channelId}).',
      );
      unawaited(
        _ctx.connection.handleLiveKitConnectFailure(
          generation: generation,
          errorMessage: kVoiceSessionErrorTransportFailed,
          reason: 'livekit_watchdog',
        ),
      );
    });
  }

  void armConnectWatchdog(int generation) {
    cancelConnectWatchdog();
    _connectWatchdogArmedGeneration = generation;
    _connectWatchdogTimer = Timer(kVoiceJoinWatchdogDuration, () {
      if (_connectWatchdogArmedGeneration != generation) {
        return;
      }
      if (_ctx.connectGeneration != generation) {
        return;
      }
      if (!state.isConnecting || state.isConnected) {
        return;
      }
      final String? channelId = _ctx.expectedChannelId;
      final String? guildId = _ctx.expectedGuildId;
      final String? connectionId = state.activeConnectionId;
      talker.warning(
        '[Voice] Join timed out after '
        '${kVoiceJoinWatchdogDuration.inSeconds}s '
        '(generation=$generation, channelId=$channelId, '
        'guildId=$guildId).',
      );
      _ctx.connectGeneration++;
      _ctx.expectedGuildId = null;
      _ctx.expectedChannelId = null;
      _ctx.pendingRingAfterConnect = false;
      _ctx.pendingRingSilently = false;
      _ctx.outboundRingRecipients = null;
      _ctx.connection.resetPendingSelfAudioFlags();
      _ctx.livekit.clearOutgoingCallInitiator(channelId);
      if (connectionId != null && guildId != null) {
        _ctx.teardown.sendVoiceDisconnectState(
          guildId: guildId,
          connectionId: connectionId,
        );
      } else if (channelId != null) {
        _ctx.teardown.sendVoiceLeaveChannelState(guildId: guildId);
      }
      _ctx.media.detachLocalParticipantListener();
      unawaited(_ctx.teardown.disconnectRoomOnly());
      state = state.copyWith(
        isConnecting: false,
        isConnected: false,
        errorMessage: kVoiceSessionErrorTransportFailed,
        clearRoom: true,
        clearChannel: true,
        clearActiveConnectionId: true,
      );
    });
  }
}
