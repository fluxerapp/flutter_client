import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_channels_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_watch_provider.g.dart';

const int _kMaxWatchedPerGuild = 2;

@Riverpod(keepAlive: true)
class StageWatches extends _$StageWatches {
  final Map<String, Map<String, int>> _claims = <String, Map<String, int>>{};
  final Map<String, String> _sent = <String, String>{};

  @override
  void build() {
    void resend({required bool fresh}) =>
        scheduleMicrotask(() => _flushAll(fresh: fresh));
    ref
      ..listen<bool>(
        stageChannelsProvider(
          readAccountUserId(ref),
        ).select((StageChannelsState s) => s.supported),
        (_, _) => resend(fresh: true),
      )
      ..listen<int>(
        gatewaySessionRecoveryProvider,
        (_, _) => resend(fresh: false),
      )
      ..listen<int>(gatewayFullRecoveryProvider, (_, _) => resend(fresh: true));
  }

  void _flushAll({required bool fresh}) {
    final Set<String> guildIds = <String>{..._claims.keys, ..._sent.keys};
    if (fresh) {
      _sent.clear();
    }
    guildIds.forEach(_flush);
  }

  void claim(String guildId, String channelId) {
    final Map<String, int> claims = _claims[guildId] ??= <String, int>{};
    claims[channelId] = (claims[channelId] ?? 0) + 1;
    _flush(guildId);
  }

  void release(String guildId, String channelId) {
    final Map<String, int>? claims = _claims[guildId];
    final int? count = claims?[channelId];
    if (claims == null || count == null) {
      return;
    }
    if (count > 1) {
      claims[channelId] = count - 1;
      return;
    }
    claims.remove(channelId);
    _flush(guildId);
    if (claims.isEmpty) {
      _claims.remove(guildId);
    }
  }

  void resendGuild(String guildId) {
    _sent.remove(guildId);
    if (_claims.containsKey(guildId)) {
      _flush(guildId);
    }
  }

  void _flush(String guildId) {
    final List<String> wanted =
        (_claims[guildId]?.keys ?? const <String>[])
            .take(_kMaxWatchedPerGuild)
            .toList()
          ..sort();
    final String key = wanted.join(',');
    if ((_sent[guildId] ?? '') == key) {
      return;
    }
    if (!ref.read(stageChannelsProvider(readAccountUserId(ref))).supported ||
        !ref.read(gatewayHasAuthTokenProvider)) {
      return;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (connection.state != GatewayState.connected) {
      return;
    }
    connection.sendLazyRequest(
      subscriptions: <String, LazyRequestSubscription>{
        guildId: LazyRequestSubscription(stageWatch: wanted),
      },
    );
    if (wanted.isEmpty) {
      _sent.remove(guildId);
    } else {
      _sent[guildId] = key;
    }
  }
}

@riverpod
void stageWatchSubscription(Ref ref, String guildId, String channelId) {
  final StageWatches watches = ref.read(stageWatchesProvider.notifier);
  scheduleMicrotask(() => watches.claim(guildId, channelId));
  ref.onDispose(
    () => scheduleMicrotask(() => watches.release(guildId, channelId)),
  );
}
