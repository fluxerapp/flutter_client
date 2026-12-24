import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/connection/abortable_connect.dart';

void main() {
  late Completer<void> connecting;
  late Completer<void> aborted;
  late int lateConnects;

  setUp(() {
    connecting = Completer<void>();
    aborted = Completer<void>();
    lateConnects = 0;
  });

  Future<void> run() => connectUnlessAborted(
    connect: () => connecting.future,
    aborted: aborted.future,
    onLateConnect: () async => lateConnects++,
  );

  test('completes with the connection', () async {
    final Future<void> result = run();
    connecting.complete();
    await expectLater(result, completes);
    aborted.complete();
    await pumpEventQueue();
    expect(lateConnects, 0);
  });

  test('passes on a connect failure', () async {
    final Future<void> result = run();
    connecting.completeError(StateError('refused'));
    await expectLater(result, throwsStateError);
  });

  test('an abort ends a connect that never answers', () async {
    final Future<void> result = run();
    aborted.complete();
    await expectLater(result, throwsA(isA<VoiceConnectAborted>()));
  });

  test('a connection that arrives after the abort is closed', () async {
    final Future<void> result = run();
    aborted.complete();
    await expectLater(result, throwsA(isA<VoiceConnectAborted>()));
    connecting.complete();
    await pumpEventQueue();
    expect(lateConnects, 1);
  });

  test('a failure after the abort is swallowed', () async {
    final Future<void> result = run();
    aborted.complete();
    await expectLater(result, throwsA(isA<VoiceConnectAborted>()));
    connecting.completeError(StateError('closed'));
    await pumpEventQueue();
    expect(lateConnects, 0);
  });
}
