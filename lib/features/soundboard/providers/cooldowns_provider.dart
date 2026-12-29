import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';

final soundCooldownsProvider =
    NotifierProvider<SoundCooldowns, Map<String, SoundCooldown>>(
      SoundCooldowns.new,
    );

class SoundCooldowns extends Notifier<Map<String, SoundCooldown>> {
  final Map<String, Timer> _timers = <String, Timer>{};

  @override
  Map<String, SoundCooldown> build() {
    ref
      ..watch(currentUserIdProvider)
      ..onDispose(() {
        for (final Timer timer in _timers.values) {
          timer.cancel();
        }
        _timers.clear();
      });
    return const <String, SoundCooldown>{};
  }

  SoundCooldown start(String channelId, Duration length) {
    final DateTime now = clock.now();
    final SoundCooldown cooldown = SoundCooldown(
      startedAt: now,
      endsAt: now.add(length),
    );
    _timers.remove(channelId)?.cancel();
    _timers[channelId] = Timer(length, () => release(channelId, cooldown));
    state = <String, SoundCooldown>{...state, channelId: cooldown};
    return cooldown;
  }

  void extend(String channelId, SoundCooldown previous, Duration length) {
    final SoundCooldown? current = state[channelId];
    if (current != null &&
        (!identical(current, previous) ||
            !clock.now().add(length).isAfter(current.endsAt))) {
      return;
    }
    start(channelId, length);
  }

  void release(String channelId, SoundCooldown cooldown) {
    if (identical(state[channelId], cooldown)) {
      _timers.remove(channelId)?.cancel();
      state = <String, SoundCooldown>{...state}..remove(channelId);
    }
  }
}
