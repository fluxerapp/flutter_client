import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/send_bucket.dart';

final soundSendTokensProvider =
    NotifierProvider<SoundSendTokens, Map<String, SoundSendBucket>>(
      SoundSendTokens.new,
    );

class SoundSendTokens extends Notifier<Map<String, SoundSendBucket>> {
  final Map<String, Timer> _refills = <String, Timer>{};
  final Map<String, DateTime> _busyCalls = <String, DateTime>{};
  int _epoch = 0;

  @override
  Map<String, SoundSendBucket> build() {
    ref
      ..watch(currentUserIdProvider)
      ..onDispose(() {
        for (final Timer refill in _refills.values) {
          refill.cancel();
        }
        _refills.clear();
        _busyCalls.clear();
        _epoch++;
      });
    return const <String, SoundSendBucket>{};
  }

  Duration callBusyFor(String channelId) {
    final DateTime now = clock.now();
    final DateTime? until = _busyCalls[channelId];
    return until != null && now.isBefore(until)
        ? until.difference(now)
        : Duration.zero;
  }

  int? take(String channelId) {
    final DateTime now = clock.now();
    final SoundSendBucket? current = state[channelId]?.settledAt(now);
    final SoundSendBucket bucket = current == null || current.isFull
        ? SoundSendBucket.full(now)
        : current;
    if (bucket.tokens <= 0) {
      return null;
    }
    _put(channelId, bucket.withTokens(bucket.tokens - 1));
    return _epoch;
  }

  void refund(String channelId, int epoch) {
    if (!_isCurrent(epoch)) {
      return;
    }
    final SoundSendBucket? bucket = state[channelId]?.settledAt(clock.now());
    if (bucket != null) {
      _put(channelId, bucket.withTokens(bucket.tokens + 1));
    }
  }

  void exhaust(String channelId, int epoch, Duration length) {
    if (!_isCurrent(epoch)) {
      return;
    }
    final DateTime now = clock.now();
    final DateTime endsAt = now.add(length);
    final SoundCooldown? current = state[channelId]?.settledAt(now).cooldown;
    if (current == null || current.endsAt.isBefore(endsAt)) {
      _put(
        channelId,
        SoundSendBucket(
          tokens: 0,
          refill: SoundCooldown(startedAt: now, endsAt: endsAt),
        ),
      );
    }
  }

  void markCallBusy(String channelId, int epoch, Duration length) {
    if (_isCurrent(epoch)) {
      _busyCalls[channelId] = clock.now().add(length);
    }
  }

  bool _isCurrent(int epoch) => ref.mounted && epoch == _epoch;

  void _put(String channelId, SoundSendBucket bucket) {
    _refills.remove(channelId)?.cancel();
    if (bucket.isFull) {
      state = <String, SoundSendBucket>{...state}..remove(channelId);
      return;
    }
    final DateTime endsAt = bucket.refill.endsAt;
    _refills[channelId] = Timer(bucket.refill.remaining(clock.now()), () {
      final DateTime now = clock.now();
      _put(channelId, bucket.settledAt(now.isBefore(endsAt) ? endsAt : now));
    });
    state = <String, SoundSendBucket>{...state, channelId: bucket};
  }
}
