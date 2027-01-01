import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';

const int kSoundSendBurst = 4;
const Duration kSoundSendRefill = Duration(milliseconds: 1500);

@immutable
class SoundSendBucket {
  const SoundSendBucket({required this.tokens, required this.refill});

  SoundSendBucket.full(DateTime now)
    : tokens = kSoundSendBurst,
      refill = SoundCooldown(startedAt: now, endsAt: now.add(kSoundSendRefill));

  final int tokens;
  final SoundCooldown refill;

  bool get isFull => tokens >= kSoundSendBurst;

  SoundCooldown? get cooldown => tokens > 0 ? null : refill;

  SoundSendBucket withTokens(int tokens) =>
      SoundSendBucket(tokens: tokens, refill: refill);

  SoundSendBucket settledAt(DateTime now) {
    if (now.isBefore(refill.endsAt)) {
      return this;
    }
    final int extra =
        now.difference(refill.endsAt).inMicroseconds ~/
        kSoundSendRefill.inMicroseconds;
    final DateTime startedAt = refill.endsAt.add(kSoundSendRefill * extra);
    return SoundSendBucket(
      tokens: tokens + 1 + extra,
      refill: SoundCooldown(
        startedAt: startedAt,
        endsAt: startedAt.add(kSoundSendRefill),
      ),
    );
  }
}
