import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';

const String _ownKey = 'guild:1:2:3';
const String _otherKey = 'guild:1:2:10';
const String _me = '3';

void main() {
  late FakeBackend backend;
  late FakeHost host;
  late EngineClient client;
  late FakeStreamGateway gateway;
  late EngineStreams streams;

  void open() {
    backend = FakeBackend();
    host = FakeHost();
    client = EngineClient(backend, host);
    gateway = FakeStreamGateway();
    streams = EngineStreams(
      client: client,
      voice: testGrant(),
      gateway: gateway,
    );
  }

  setUp(open);

  tearDown(() async {
    await streams.close();
    await client.dispose();
  });

  void grant(String key, {String? endpoint = 'wss://stream.example.com'}) {
    streams
      ..onCreated(streamKey: key, rtcChannelId: '77')
      ..onServerUpdate(streamKey: key, token: 'stream', endpoint: endpoint);
  }

  void state(int connection, String state, [String? reason]) => backend.emit(
    'state',
    <String, Object?>{
      'connection': connection,
      'state': state,
      'reason': reason,
    },
  );

  void video(int connection, {required bool active}) =>
      backend.emit('participant_video', <String, Object?>{
        'connection': connection,
        'user_id': '10',
        'session_id': 'owner',
        'active': active,
      });

  test('publishes once the capture has started', () async {
    final FakeScreenCapture capture = FakeScreenCapture();
    final Future<void> published = streams.publish(capture);
    await pumpEventQueue();
    expect(gateway.log, <String>['create']);
    grant(_ownKey);
    final Map<String, Object?> connect = backend.sent('connect').single;
    expect(connect['kind'], 'stream_publish');
    expect(connect['server_id'], _ownKey);
    expect(connect['channel_id'], '77');
    expect(connect['session_id'], 'self');
    expect(streams.isPublishing, isFalse);
    state(1, 'connected');
    await published;
    expect(capture.log, <String>['start:1']);
    expect(streams.isPublishing, isTrue);
    expect(backend.sent('set_video_published').single['published'], isTrue);
    await streams.stopPublishing();
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(host.log, contains('stopCapture:1'));
    expect(capture.log.last, 'stop');
    expect(backend.sent('disconnect').single['connection'], 1);
    expect(streams.isPublishing, isFalse);
  });

  test('fails when the gateway is offline', () async {
    gateway.online = false;
    await expectLater(
      streams.publish(FakeScreenCapture()),
      throwsA(isA<EngineStreamException>()),
    );
    expect(streams.streamOf(_me), isNull);
  });

  test('fails when the server refuses the stream', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    final Future<void> expectation = expectLater(
      published,
      throwsA(
        isA<EngineStreamException>().having(
          (EngineStreamException error) => error.reason,
          'reason',
          'unauthorized',
        ),
      ),
    );
    await pumpEventQueue();
    streams.onDeleted(streamKey: _ownKey, reason: 'unauthorized');
    await expectation;
    expect(streams.streamOf(_me), isNull);
  });

  test('fails when the capture does not start', () async {
    final Future<void> expectation = expectLater(
      streams.publish(FakeScreenCapture(failure: StateError('denied'))),
      throwsStateError,
    );
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await expectation;
    expect(streams.streamOf(_me), isNull);
    expect(backend.sent('set_video_published'), isEmpty);
  });

  test('ends the stream when the system stops the capture', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    host.listener!.onCaptureEnded(1);
    await pumpEventQueue();
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(streams.isPublishing, isFalse);
  });

  test('ends the stream when the captured window closes', () async {
    final FakeScreenCapture capture = FakeScreenCapture();
    final Future<void> published = streams.publish(capture);
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    capture.onEnded!();
    await pumpEventQueue();
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(streams.isPublishing, isFalse);
  });

  testWidgets('a capture that ends during a reconnect ends the stream', (
    WidgetTester tester,
  ) async {
    open();
    unawaited(streams.publish(FakeScreenCapture()));
    await tester.pump();
    grant(_ownKey);
    state(1, 'connected');
    await tester.pump();
    state(1, 'closed', 'rejoin');
    host.listener!.onCaptureEnded(1);
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(streams.streamOf(_me), isNull);
  });

  test('a server that ends the stream also ends the capture', () async {
    final FakeScreenCapture capture = FakeScreenCapture();
    final Future<void> published = streams.publish(capture);
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    streams.onDeleted(streamKey: _ownKey, reason: 'stream_ended');
    await pumpEventQueue();
    expect(capture.log, <String>['start:1', 'stop']);
    expect(host.log, contains('stopCapture:1'));
  });

  test('stopping while a stream starts ends the wait at once', () async {
    final Future<void> expectation = expectLater(
      streams.publish(FakeScreenCapture()),
      throwsA(isA<EngineStreamException>()),
    );
    await pumpEventQueue();
    await streams.stopPublishing();
    await expectation;
    expect(streams.streamOf(_me), isNull);
  });

  test('a capture that starts after the stop is ended again', () async {
    final FakeScreenCapture capture = FakeScreenCapture()
      ..ready = Completer<void>();
    final Future<void> expectation = expectLater(
      streams.publish(capture),
      throwsA(isA<EngineStreamException>()),
    );
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await pumpEventQueue();
    await streams.stopPublishing();
    await expectation;
    expect(capture.log, <String>['stop']);
    capture.ready!.complete();
    await pumpEventQueue();
    expect(capture.log, <String>['stop', 'start:1', 'stop']);
    expect(host.log.last, 'stopCapture:1');
    expect(backend.sent('set_video_published'), isEmpty);
  });

  test('a capture that starts slowly follows a stream that moved', () async {
    final FakeScreenCapture capture = FakeScreenCapture()
      ..ready = Completer<void>();
    final Future<void> published = streams.publish(capture);
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await pumpEventQueue();
    grant(_ownKey);
    state(2, 'connected');
    capture.ready!.complete();
    await published;
    expect(capture.log, <String>['start:1']);
    expect(host.log, <String>['moveCapture:1:2']);
    expect(backend.sent('set_video_published').single['connection'], 2);
  });

  testWidgets('a stream that moves servers keeps its capture', (
    WidgetTester tester,
  ) async {
    open();
    final FakeScreenCapture capture = FakeScreenCapture();
    unawaited(streams.publish(capture));
    await tester.pump();
    grant(_ownKey);
    state(1, 'connected');
    await tester.pump();
    expect(streams.isPublishing, isTrue);
    state(1, 'closed', 'rejoin');
    expect(streams.isPublishing, isTrue);
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'ping:$_ownKey');
    grant(_ownKey);
    state(2, 'connected');
    await tester.pump();
    expect(streams.isPublishing, isTrue);
    expect(capture.log, <String>['start:1']);
    expect(host.log, <String>['moveCapture:1:2']);
    expect(backend.sent('set_video_published').last['connection'], 2);
  });

  test('watches a stream and shows its video and audio', () {
    streams.setWatched(<String>{'10'});
    expect(gateway.log, <String>['watch:$_otherKey']);
    grant(_otherKey);
    expect(backend.sent('connect').single['kind'], 'stream_watch');
    expect(backend.sent('connect').single['video_offers'], isEmpty);
    state(1, 'connected');
    video(1, active: true);
    final EngineStream stream = streams.streamOf('10')!;
    expect(stream.video, isNotNull);
    expect(stream.hasAudio, isFalse);
    expect(backend.sent('set_video_wants').single['wants'], <Object?>[
      <String, Object?>{
        'user_id': '10',
        'session_id': 'owner',
        'quality': 100,
      },
    ]);
    backend.emit('speaking', <String, Object?>{
      'session_id': 'owner',
      'source': 'screen_audio',
      'speaking': true,
    });
    expect(stream.hasAudio, isTrue);
    video(1, active: false);
    expect(stream.video, isNull);
  });

  test('stops watching a stream that is no longer wanted', () {
    streams.setWatched(<String>{'10', '3'});
    grant(_otherKey);
    streams.setWatched(<String>{});
    expect(gateway.log, <String>['watch:$_otherKey', 'delete:$_otherKey']);
    expect(backend.sent('disconnect').single['connection'], 1);
    expect(streams.streamOf('10'), isNull);
  });

  testWidgets('asks for the server again when it goes away', (
    WidgetTester tester,
  ) async {
    streams.setWatched(<String>{'10'});
    grant(_otherKey, endpoint: null);
    expect(backend.sent('connect'), isEmpty);
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'ping:$_otherKey');
    grant(_otherKey);
    state(1, 'closed', 'rejoin');
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'ping:$_otherKey');
    expect(streams.streamOf('10'), isNotNull);
  });

  testWidgets('gives up on a stream that keeps failing', (
    WidgetTester tester,
  ) async {
    streams.setWatched(<String>{'10'});
    for (int attempt = 1; attempt <= 6; attempt++) {
      grant(_otherKey);
      state(attempt, 'closed', 'rejoin');
      await tester.pump(const Duration(seconds: 2));
    }
    expect(streams.streamOf('10'), isNull);
    expect(gateway.log.last, 'delete:$_otherKey');
  });

  test('ends an own stream that went over its limits', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    state(1, 'closed', 'qos_limit');
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(streams.isPublishing, isFalse);
  });

  test('a call uses call stream keys', () async {
    final EngineStreams calls = EngineStreams(
      client: client,
      voice: const EngineGrant(
        kind: EngineConnectionKind.voice,
        endpoint: 'wss://voice.example.com',
        token: 'token',
        serverId: '2',
        channelId: '2',
        userId: '3',
        sessionId: 'self',
      ),
      gateway: gateway,
    )..setWatched(<String>{'10'});
    expect(gateway.log.last, 'watch:call:2:10');
    await calls.close();
  });

  test('sharing again survives the reply to the stop before it', () async {
    unawaited(streams.publish(FakeScreenCapture()));
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await pumpEventQueue();
    final Future<void> again = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    streams.onDeleted(streamKey: _ownKey, reason: 'user_requested');
    grant(_ownKey);
    state(2, 'connected');
    await again;
    expect(streams.isPublishing, isTrue);
  });

  test('watching again survives the reply to the stop before it', () {
    streams.setWatched(<String>{'10'});
    grant(_otherKey);
    streams
      ..setWatched(<String>{})
      ..setWatched(<String>{'10'})
      ..onDeleted(streamKey: _otherKey, reason: 'user_requested');
    grant(_otherKey);
    expect(streams.streamOf('10')!.connection, 2);
  });

  testWidgets('a watch waits for the gateway to come back', (
    WidgetTester tester,
  ) async {
    open();
    gateway.online = false;
    streams.setWatched(<String>{'10'});
    await tester.pump(const Duration(minutes: 2));
    expect(streams.streamOf('10'), isNotNull);
    gateway
      ..online = true
      ..log.clear();
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log, <String>['watch:$_otherKey']);
    grant(_otherKey);
    await tester.pump(const Duration(seconds: 10));
    expect(gateway.log, <String>['watch:$_otherKey']);
  });

  testWidgets('watches again after a gateway outage', (
    WidgetTester tester,
  ) async {
    open();
    streams.setWatched(<String>{'10'});
    grant(_otherKey);
    streams.onDeleted(
      streamKey: _otherKey,
      reason: 'stream_ended',
      unavailable: true,
    );
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'watch:$_otherKey');
    streams.onDeleted(streamKey: _otherKey, reason: 'stream_ended');
    expect(streams.streamOf('10'), isNull);
  });

  testWidgets('a share ends when its new server never answers', (
    WidgetTester tester,
  ) async {
    open();
    final FakeScreenCapture capture = FakeScreenCapture();
    unawaited(streams.publish(capture));
    await tester.pump();
    grant(_ownKey);
    state(1, 'connected');
    await tester.pump();
    state(1, 'closed', 'session_expired');
    await tester.pump(const Duration(seconds: 30));
    expect(streams.isPublishing, isTrue);
    await tester.pump(const Duration(seconds: 2));
    expect(streams.isPublishing, isFalse);
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(capture.log.last, 'stop');
  });

  test('a hidden stream keeps its audio but not its picture', () {
    List<Object?> qualities() => <Object?>[
      for (final Map<String, Object?> sent in backend.sent('set_video_wants'))
        ((sent['wants']! as List<Object?>).single! as Map)['quality'],
    ];
    streams.setWatched(<String>{'10'});
    grant(_otherKey);
    state(1, 'connected');
    video(1, active: true);
    streams
      ..setVideoShown('10', shown: true)
      ..setVideoShown('10', shown: false)
      ..setVideoShown('10', shown: false)
      ..setVideoShown('10', shown: true);
    expect(qualities(), <Object?>[100, 0, 100]);
    expect(backend.sent('disconnect'), isEmpty);
  });

  test('ends an own stream the server kept from an earlier call', () {
    streams.onCreated(streamKey: _ownKey, rtcChannelId: '77');
    expect(gateway.log, <String>['delete:$_ownKey']);
    streams.onCreated(streamKey: _otherKey, rtcChannelId: '77');
    expect(gateway.log, hasLength(1));
  });
}
