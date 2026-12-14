import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/session_reset_scheduler.dart';

void main() {
  const Duration sessionStartDelay = Duration(seconds: 2);

  void withScheduler(
    void Function(
      FakeAsync async,
      SessionResetScheduler scheduler,
      List<Duration> resets,
    )
    body, {
    bool newSessionsFail = false,
  }) {
    fakeAsync((FakeAsync async) {
      final List<Duration> resets = <Duration>[];
      late final SessionResetScheduler scheduler;
      scheduler = SessionResetScheduler(
        now: async.getClock(DateTime.utc(2026)).now,
        resetSession: () {
          resets.add(async.elapsed);
          Future<void>.delayed(sessionStartDelay, () {
            scheduler.handleSessionStarted();
            if (newSessionsFail) {
              scheduler.handleFailure();
            }
          });
        },
      );
      body(async, scheduler, resets);
      scheduler.dispose();
    });
  }

  void failEveryFiveMinutes(FakeAsync async, SessionResetScheduler scheduler) {
    for (int i = 0; i < 60; i++) {
      scheduler.handleFailure();
      async.elapse(const Duration(minutes: 5));
    }
  }

  test('resets immediately on the first failure', () {
    withScheduler((_, scheduler, resets) {
      scheduler.handleFailure();

      expect(resets, <Duration>[Duration.zero]);
    });
  });

  test('ignores failures left over from the session being replaced', () {
    withScheduler((async, scheduler, resets) {
      for (int i = 0; i < 20; i++) {
        scheduler.handleFailure();
      }
      async.elapse(const Duration(hours: 1));

      expect(resets, <Duration>[Duration.zero]);
    });
  });

  test('defers a failure in the new session until the cooldown ends', () {
    withScheduler((async, scheduler, resets) {
      scheduler.handleFailure();
      async.elapse(const Duration(seconds: 10));
      scheduler
        ..handleFailure()
        ..handleFailure();
      async.elapse(const Duration(hours: 1));

      expect(resets, const <Duration>[Duration.zero, Duration(seconds: 30)]);
    });
  });

  test('drops a pending reset when another session starts first', () {
    withScheduler((async, scheduler, resets) {
      scheduler.handleFailure();
      async.elapse(const Duration(seconds: 10));
      scheduler
        ..handleFailure()
        ..handleSessionStarted();
      async.elapse(const Duration(hours: 1));

      expect(resets, <Duration>[Duration.zero]);
    });
  });

  test('backs off and stops when every new session fails', () {
    withScheduler((async, scheduler, resets) {
      scheduler.handleFailure();
      async.elapse(const Duration(hours: 6));

      expect(resets, const <Duration>[
        Duration.zero,
        Duration(seconds: 30),
        Duration(seconds: 90),
        Duration(seconds: 210),
        Duration(seconds: 450),
      ]);
    }, newSessionsFail: true);
  });

  test('stops when an event keeps failing slower than the cooldown', () {
    withScheduler((async, scheduler, resets) {
      failEveryFiveMinutes(async, scheduler);

      expect(resets, hasLength(SessionResetScheduler.kMaxConsecutiveResets));
    });
  });

  test('resets again after a healthy period', () {
    withScheduler((async, scheduler, resets) {
      failEveryFiveMinutes(async, scheduler);
      resets.clear();

      async.elapse(SessionResetScheduler.kHealthyPeriod);
      scheduler.handleFailure();

      expect(resets, hasLength(1));
    });
  });

  test('dispose cancels a pending reset', () {
    withScheduler((async, scheduler, resets) {
      scheduler.handleFailure();
      async.elapse(const Duration(seconds: 10));
      scheduler
        ..handleFailure()
        ..dispose();
      async.elapse(const Duration(hours: 1));

      expect(resets, hasLength(1));
    });
  });
}
