import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/send_bucket.dart';

void main() {
  final DateTime start = DateTime.utc(2026, 12, 30);
  final SoundSendBucket empty = SoundSendBucket.full(start).withTokens(0);

  int tokensAfter(int milliseconds) =>
      empty.settledAt(start.add(Duration(milliseconds: milliseconds))).tokens;

  test('gains one sound for every refill that has passed', () {
    expect(tokensAfter(1499), 0);
    expect(tokensAfter(1500), 1);
    expect(tokensAfter(2999), 1);
    expect(tokensAfter(3000), 2);
    expect(
      empty.settledAt(start.add(const Duration(seconds: 6))).isFull,
      isTrue,
    );
  });

  test('a late refill keeps the rhythm of the ones before it', () {
    final SoundSendBucket settled = empty.settledAt(
      start.add(const Duration(milliseconds: 3400)),
    );
    expect(
      settled.refill.startedAt,
      start.add(const Duration(milliseconds: 3000)),
    );
    expect(
      settled.refill.endsAt,
      start.add(const Duration(milliseconds: 4500)),
    );
  });

  test('only counts down once every sound is used', () {
    expect(empty.withTokens(1).cooldown, isNull);
    expect(empty.cooldown?.endsAt, start.add(kSoundSendRefill));
  });
}
