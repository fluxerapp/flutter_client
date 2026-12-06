import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/notification_sound_cooldown.dart';

void main() {
  test('default is one of the options', () {
    expect(
      kNotificationSoundCooldownMinuteOptions,
      contains(kDefaultNotificationSoundCooldownMinutes),
    );
    expect(kDefaultNotificationSoundCooldownMs, 120000);
  });

  group('isNotificationSoundCoolingDown', () {
    test('never cools down without a previous sound', () {
      expect(
        isNotificationSoundCoolingDown(
          lastSoundAtMs: null,
          nowMs: 1000,
          cooldownMs: 60000,
        ),
        isFalse,
      );
    });

    test('cools down inside the window', () {
      expect(
        isNotificationSoundCoolingDown(
          lastSoundAtMs: 1000,
          nowMs: 60999,
          cooldownMs: 60000,
        ),
        isTrue,
      );
    });

    test('rings again once the window has passed', () {
      expect(
        isNotificationSoundCoolingDown(
          lastSoundAtMs: 1000,
          nowMs: 61000,
          cooldownMs: 60000,
        ),
        isFalse,
      );
    });

    test('never cools down when disabled', () {
      expect(
        isNotificationSoundCoolingDown(
          lastSoundAtMs: 1000,
          nowMs: 1001,
          cooldownMs: 0,
        ),
        isFalse,
      );
    });

    test('ignores a last sound in the future', () {
      expect(
        isNotificationSoundCoolingDown(
          lastSoundAtMs: 5000,
          nowMs: 1000,
          cooldownMs: 60000,
        ),
        isFalse,
      );
    });
  });

  group('NotificationSoundCooldownTracker', () {
    NotificationSoundCooldownTracker played(
      List<(String, int)> plays, {
      int cooldownMs = 60000,
    }) {
      final NotificationSoundCooldownTracker tracker =
          NotificationSoundCooldownTracker();
      for (final (String channelId, int nowMs) in plays) {
        tracker
          ..queue(channelId, nowMs: nowMs, cooldownMs: cooldownMs)
          ..commitPending(nowMs: nowMs);
      }
      return tracker;
    }

    test('plays the first message and silences the burst', () {
      final NotificationSoundCooldownTracker tracker = played(<(String, int)>[
        ('a', 0),
      ]);
      expect(tracker.queue('a', nowMs: 1000, cooldownMs: 60000), isFalse);
      expect(tracker.queue('a', nowMs: 59999, cooldownMs: 60000), isFalse);
      expect(tracker.queue('a', nowMs: 60000, cooldownMs: 60000), isTrue);
    });

    test('measures from the last sound, not the last message', () {
      final NotificationSoundCooldownTracker tracker = played(<(String, int)>[
        ('a', 0),
      ]);
      expect(tracker.queue('a', nowMs: 50000, cooldownMs: 60000), isFalse);
      expect(tracker.queue('a', nowMs: 61000, cooldownMs: 60000), isTrue);
    });

    test('tracks channels separately', () {
      final NotificationSoundCooldownTracker tracker = played(<(String, int)>[
        ('a', 0),
      ]);
      expect(tracker.queue('b', nowMs: 10, cooldownMs: 60000), isTrue);
      expect(tracker.queue('a', nowMs: 20, cooldownMs: 60000), isFalse);
    });

    test('a dropped sound does not start the cooldown', () {
      final NotificationSoundCooldownTracker tracker =
          NotificationSoundCooldownTracker()
            ..queue('a', nowMs: 0, cooldownMs: 60000)
            ..dropPending()
            ..commitPending(nowMs: 10);
      expect(tracker.queue('a', nowMs: 20, cooldownMs: 60000), isTrue);
    });

    test('one sound covers every queued channel', () {
      final NotificationSoundCooldownTracker tracker =
          NotificationSoundCooldownTracker()
            ..queue('a', nowMs: 0, cooldownMs: 60000)
            ..queue('b', nowMs: 5, cooldownMs: 60000)
            ..commitPending(nowMs: 10);
      expect(tracker.queue('a', nowMs: 20, cooldownMs: 60000), isFalse);
      expect(tracker.queue('b', nowMs: 20, cooldownMs: 60000), isFalse);
    });

    test('a mention rings during the cooldown and restarts it', () {
      final NotificationSoundCooldownTracker tracker = played(<(String, int)>[
        ('a', 0),
      ]);
      expect(tracker.queue('a', nowMs: 1000, cooldownMs: 0), isTrue);
      tracker.commitPending(nowMs: 1000);
      expect(tracker.queue('a', nowMs: 60500, cooldownMs: 60000), isFalse);
      expect(tracker.queue('a', nowMs: 61000, cooldownMs: 60000), isTrue);
    });

    test('reset lets the channel ring again', () {
      final NotificationSoundCooldownTracker tracker = played(<(String, int)>[
        ('a', 0),
        ('b', 0),
      ])..reset('a');
      expect(tracker.queue('a', nowMs: 10, cooldownMs: 60000), isTrue);
      expect(tracker.queue('b', nowMs: 10, cooldownMs: 60000), isFalse);
    });

    test('always plays when disabled', () {
      final NotificationSoundCooldownTracker tracker = played(<(String, int)>[
        ('a', 0),
      ], cooldownMs: 0);
      expect(tracker.queue('a', nowMs: 1, cooldownMs: 0), isTrue);
    });
  });
}
