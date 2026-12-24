import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/services/mesh/capture_queue.dart';

void main() {
  test('runs tasks one at a time in order', () async {
    final CaptureQueue queue = CaptureQueue();
    final List<String> log = <String>[];
    final Completer<void> gate = Completer<void>();
    final Future<void> first = queue.run((_) async {
      log.add('first start');
      await gate.future;
      log.add('first end');
    });
    final Future<void> second = queue.run((_) async => log.add('second'));
    await pumpEventQueue();
    expect(log, <String>['first start']);
    gate.complete();
    await Future.wait(<Future<void>>[first, second]);
    expect(log, <String>['first start', 'first end', 'second']);
  });

  test('stop releases at once and cancels running and queued tasks', () async {
    final CaptureQueue queue = CaptureQueue();
    final Completer<void> gate = Completer<void>();
    bool? wantedAfterStop;
    bool queuedRan = false;
    bool released = false;
    final Future<void> running = queue.run((bool Function() isWanted) async {
      await gate.future;
      wantedAfterStop = isWanted();
    });
    final Future<void> queued = queue.run((_) async => queuedRan = true);
    await pumpEventQueue();
    await queue.stop(() async => released = true);
    expect(released, isTrue);
    gate.complete();
    await Future.wait(<Future<void>>[running, queued]);
    expect(wantedAfterStop, isFalse);
    expect(queuedRan, isFalse);
  });

  test('a task after stop waits for the release', () async {
    final CaptureQueue queue = CaptureQueue();
    final Completer<void> release = Completer<void>();
    bool ran = false;
    final Future<void> stopped = queue.stop(() => release.future);
    final Future<void> next = queue.run((_) async => ran = true);
    await pumpEventQueue();
    expect(ran, isFalse);
    release.complete();
    await Future.wait(<Future<void>>[stopped, next]);
    expect(ran, isTrue);
  });

  test(
    'a failed task reports its error and does not block the queue',
    () async {
      final CaptureQueue queue = CaptureQueue();
      bool ran = false;
      final Future<void> failed = queue.run((_) async => throw StateError('x'));
      final Future<void> next = queue.run((_) async => ran = true);
      await expectLater(failed, throwsStateError);
      await next;
      expect(ran, isTrue);
    },
  );

  test('a cancelled task does not report its error', () async {
    final CaptureQueue queue = CaptureQueue();
    final Completer<void> gate = Completer<void>();
    final Future<void> running = queue.run((_) => gate.future);
    await pumpEventQueue();
    await queue.stop(() async {});
    gate.completeError(StateError('x'));
    await expectLater(running, completes);
  });

  test('close cancels everything', () async {
    final CaptureQueue queue = CaptureQueue()..close();
    bool ran = false;
    await queue.run((_) async => ran = true);
    expect(ran, isFalse);
  });
}
