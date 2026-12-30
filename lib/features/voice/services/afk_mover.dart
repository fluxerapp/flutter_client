import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/idle/away_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/afk_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/gateway.dart';

typedef AfkJoinCheck =
    bool Function({required String? guildId, required String channelId});

final afkJoinCheckProvider = Provider<AfkJoinCheck>(
  (Ref ref) =>
      ({required String? guildId, required String channelId}) =>
          readCachedVoiceJoinEligibility(
            ref,
            guildId: guildId,
            channelId: channelId,
          ).canJoin,
);

final afkMoverProvider = Provider<AfkMover>((Ref ref) {
  final AfkMover mover = AfkMover(ref);
  ref.onDispose(mover.dispose);
  return mover;
});

class AfkMover {
  AfkMover(this._ref) {
    if (!isFluxerDesktopOs) {
      return;
    }
    final ProviderContainer container = _ref.container;
    _subscriptions = <ProviderSubscription<Object?>>[
      _self = container.listen<VoiceState?>(
        activeSelfVoiceStateProvider,
        (_, _) {},
      ),
      container.listen<String?>(
        voiceSessionProvider.select(
          (VoiceSessionState s) => s.isConnected ? s.guildId : null,
        ),
        (_, String? guildId) => _watch(inGuild: guildId?.isNotEmpty ?? false),
        fireImmediately: true,
      ),
    ];
  }

  static const Duration _kCheckInterval = Duration(seconds: 10);

  final Ref _ref;
  List<ProviderSubscription<Object?>> _subscriptions =
      const <ProviderSubscription<Object?>>[];
  ProviderSubscription<VoiceState?>? _self;
  Timer? _timer;
  String? _triedFrom;
  bool _checking = false;

  void _watch({required bool inGuild}) {
    if (!inGuild) {
      _timer?.cancel();
      _timer = null;
      return;
    }
    _timer ??= Timer.periodic(_kCheckInterval, (_) => unawaited(_check()));
  }

  Future<void> _check() async {
    if (_checking || _target() == null) {
      return;
    }
    _checking = true;
    try {
      final DesktopAway away = _ref.read(desktopAwayProvider.notifier);
      await away.check();
      final AfkChannel? target = _ref.mounted ? _target() : null;
      if (target == null || !away.knowsSystemIdle) {
        return;
      }
      if (away.inactiveFor < target.timeout) {
        _triedFrom = null;
        return;
      }
      await _move(target);
    } finally {
      _checking = false;
    }
  }

  AfkChannel? _target() {
    final VoiceSessionState session = _ref.read(voiceSessionProvider);
    final VoiceState? self = _self?.read();
    final AfkChannel? target = _ref.read(
      afkChannelsProvider(readAccountUserId(_ref)),
    )[session.guildId];
    return session.isConnected &&
            target?.channelId != session.channelId &&
            !(self?.selfStream ?? false) &&
            !(self?.selfVideo ?? false)
        ? target
        : null;
  }

  Future<void> _move(AfkChannel target) async {
    final VoiceSessionState session = _ref.read(voiceSessionProvider);
    final String? guildId = session.guildId;
    if (_triedFrom == session.activeConnectionId ||
        !_ref.read(afkJoinCheckProvider)(
          guildId: guildId,
          channelId: target.channelId,
        )) {
      return;
    }
    _triedFrom = session.activeConnectionId;
    talker.info('[Voice] Moving to the AFK channel after no activity.');
    await _ref
        .read(voiceSessionProvider.notifier)
        .connectToVoiceChannel(guildId: guildId, channelId: target.channelId);
  }

  void dispose() {
    _timer?.cancel();
    for (final ProviderSubscription<Object?> subscription in _subscriptions) {
      subscription.close();
    }
  }
}
