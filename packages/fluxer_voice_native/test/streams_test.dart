import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/src/video.dart';
import 'package:fluxer_voice_native/testing.dart';

const String _ownKey = 'guild:1:2:3';
const String _otherKey = 'guild:1:2:10';
const Map<String, String> _watched = <String, String>{'owner': '10'};

void main() {
  late FakeBackend backend;
  late FakeHost host;
  late EngineClient client;
  late FakeStreamGateway gateway;
  late EngineStreams streams;
  late RecordingStreamObserver observer;

  void open() {
    backend = FakeBackend();
    host = FakeHost();
    client = EngineClient(backend, host, videoCodecs: testVideoCodecs);
    gateway = FakeStreamGateway();
    observer = RecordingStreamObserver();
    streams = EngineStreams(
      client: client,
      voice: testGrant(),
      gateway: gateway,
      observer: observer,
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

  void video(
    int connection, {
    required bool active,
    String userId = '10',
    String sessionId = 'owner',
  }) => backend.emit('participant_video', <String, Object?>{
    'connection': connection,
    'user_id': userId,
    'session_id': sessionId,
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
    expect(streams.streamOf('self'), isNull);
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
    expect(streams.streamOf('self'), isNull);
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
    expect(streams.streamOf('self'), isNull);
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
    expect(observer.log, <String>['share:sourceEnded']);
  });

  Future<void> share(int connection, {FakeScreenCapture? capture}) async {
    final Future<void> published = streams.publish(
      capture ?? FakeScreenCapture(),
    );
    await pumpEventQueue();
    grant(_ownKey);
    state(connection, 'connected');
    await published;
  }

  test('a capture the system ends while it starts fails the share', () async {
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
    host.listener!.onCaptureEnded(1);
    await expectation;
    capture.ready!.complete();
    await pumpEventQueue();
    expect(streams.streamOf('self'), isNull);
    expect(host.log.last, 'stopCapture:1');
    expect(capture.log.last, 'stop');
    expect(gateway.log.last, 'delete:$_ownKey');
    expect(backend.sent('set_video_published'), isEmpty);

    await share(2);
    expect(streams.isPublishing, isTrue);
  });

  for (final int connection in <int>[1, 2]) {
    test('a moved capture ends the share as connection $connection', () async {
      await share(1);
      grant(_ownKey);
      state(2, 'connected');
      if (connection == 2) {
        await pumpEventQueue();
      }
      host.listener!.onCaptureEnded(connection);
      await pumpEventQueue();
      expect(observer.log, <String>['share:sourceEnded']);
      expect(streams.streamOf('self'), isNull);
      expect(gateway.log.last, 'delete:$_ownKey');
      expect(host.log.last, 'stopCapture:2');
      await share(3);
      expect(streams.isPublishing, isTrue);
    });
  }

  test('a capture that ends twice ends the share once', () async {
    await share(1);
    host.listener!
      ..onCaptureEnded(1)
      ..onCaptureEnded(1);
    await pumpEventQueue();
    expect(observer.log, <String>['share:sourceEnded']);
    await share(2);
    host.listener!.onCaptureEnded(1);
    await pumpEventQueue();
    expect(streams.isPublishing, isTrue);
  });

  test('a capture ended by the lock screen is told apart', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    host.listener!.onCaptureLocked(1);
    await pumpEventQueue();
    expect(streams.isPublishing, isFalse);
    expect(observer.log, <String>['share:locked']);
  });

  for (final (String reason, String? end) in <(String, String?)>[
    ('ingress_full', 'callFull'),
    ('qos_limit', 'overLimit'),
    ('encryption_unsupported', 'notSecured'),
    ('rejected', 'failed'),
    ('removed', null),
  ]) {
    test('a share the server closes with $reason says so', () async {
      final Future<void> published = streams.publish(FakeScreenCapture());
      await pumpEventQueue();
      grant(_ownKey);
      state(1, 'connected');
      await published;
      state(1, 'closed', reason);
      expect(observer.log, <String>[if (end != null) 'share:$end']);
    });
  }

  test('a share without an encoder ends and says so once', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    backend
      ..emit('encode_failed')
      ..emit('encode_failed');
    await pumpEventQueue();
    expect(streams.isPublishing, isFalse);
    expect(observer.log, <String>['share:encodeFailed']);
  });

  test('a share the user stops needs no reason', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    await streams.stopPublishing();
    expect(observer.log, isEmpty);
  });

  test('knows when a share is slowed down or encoded in software', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    backend.emit('framerate_lowered', <String, Object?>{'framerate': 30});
    expect(streams.loweredFramerate, 30);
    backend.emit('framerate_lowered', <String, Object?>{'framerate': null});
    expect(streams.loweredFramerate, isNull);
    void encoder(int codec, {required bool hardware}) => backend.emit(
      'video_encoder',
      <String, Object?>{'codec': codec, 'hardware': hardware},
    );
    encoder(3, hardware: true);
    expect(streams.fellBackToSoftware, isFalse);
    encoder(3, hardware: false);
    expect(streams.fellBackToSoftware, isTrue);
    encoder(1, hardware: false);
    expect(streams.fellBackToSoftware, isFalse);
    client.screenEncoder = EngineEncoderPreference.software;
    encoder(3, hardware: false);
    expect(streams.fellBackToSoftware, isFalse);
  });

  test('a watched stream has its own code, picture state and quality', () {
    streams.setWatched(_watched);
    grant(_otherKey);
    state(1, 'connected');
    video(1, active: true);
    backend
      ..emit('encrypted', <String, Object?>{'code': '11111 22222'})
      ..emit('participant_video_status', <String, Object?>{
        'user_id': '10',
        'session_id': 'owner',
        'status': 'paused',
      })
      ..emit('stats', <String, Object?>{
        'video': <String, Object?>{
          'freezes': 1,
          'delay_us': 1000000,
          'squared_delay': 20000000000,
        },
      });
    final EngineStream stream = streams.streamOf('owner')!;
    expect(stream.privacyCode, '11111 22222');
    expect(streams.sharesCallKeys(stream), isFalse);
    expect(stream.video?.status, EngineVideoStatus.paused);
    final EngineCallQuality total = const EngineCallQuality(
      roundTripMs: 9,
    ).withVideoOf(streams.qualities);
    expect(total.roundTripMs, 9);
    expect(total.video?.freezes, 1);
    expect(total.video?.framerate, 50);
    state(1, 'closed', 'encryption_unsupported');
    expect(observer.log, <String>['watch:owner:false']);
    expect(stream.privacyCode, isNull);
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
    expect(streams.streamOf('self'), isNull);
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
    expect(streams.streamOf('self'), isNull);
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

  test('asks for a stream at the size and speed it is shown', () async {
    streams.setWatched(_watched);
    grant(_otherKey);
    state(1, 'connected');
    video(1, active: true);
    Object? wanted() =>
        (backend.sent('set_video_wants').last['wants']! as List<Object?>)
            .single;
    streams
        .streamOf('owner')!
        .video!
        .setExtent(
          'tile',
          const EngineViewExtent(pixels: 230400, framerate: 120),
        );
    await Future<void>.delayed(const Duration(milliseconds: 350));
    expect(wanted(), containsPair('pixel_count', 230400));
    expect(wanted(), containsPair('max_framerate', 120));
    streams.setVideoShown('owner', shown: true, focused: false);
    expect(wanted(), containsPair('max_framerate', 30));
    streams.setVideoShown('owner', shown: false);
    expect(wanted(), isNot(contains('pixel_count')));
  });

  test('knows what encodes the shared screen', () async {
    final Future<void> published = streams.publish(FakeScreenCapture());
    await pumpEventQueue();
    grant(_ownKey);
    state(1, 'connected');
    await published;
    expect(streams.screenEncoder, isNull);
    backend.emit('video_encoder', <String, Object?>{
      'connection': 1,
      'codec': 4,
      'hardware': true,
    });
    expect(streams.screenEncoder, (
      codec: EngineVideoCodec.h265,
      hardware: true,
    ));
    await streams.stopPublishing();
    expect(streams.screenEncoder, isNull);
  });

  test('watches a stream and shows its video and audio', () {
    streams.setWatched(_watched);
    expect(gateway.log, <String>['watch:$_otherKey']);
    grant(_otherKey);
    expect(backend.sent('connect').single['kind'], 'stream_watch');
    state(1, 'connected');
    video(1, active: true);
    final EngineStream stream = streams.streamOf('owner')!;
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
    streams.setWatched(_watched);
    grant(_otherKey);
    streams.setWatched(const <String, String>{});
    expect(gateway.log, <String>['watch:$_otherKey', 'delete:$_otherKey']);
    expect(backend.sent('disconnect').single['connection'], 1);
    expect(streams.streamOf('owner'), isNull);
  });

  testWidgets('asks for the server again when it goes away', (
    WidgetTester tester,
  ) async {
    streams.setWatched(_watched);
    grant(_otherKey, endpoint: null);
    expect(backend.sent('connect'), isEmpty);
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'ping:$_otherKey');
    grant(_otherKey);
    state(1, 'closed', 'rejoin');
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'ping:$_otherKey');
    expect(streams.streamOf('owner'), isNotNull);
  });

  testWidgets('gives up on a stream that keeps failing', (
    WidgetTester tester,
  ) async {
    streams.setWatched(_watched);
    for (int attempt = 1; attempt <= 6; attempt++) {
      grant(_otherKey);
      state(attempt, 'closed', 'rejoin');
      await tester.pump(const Duration(seconds: 2));
    }
    expect(streams.streamOf('owner'), isNull);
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
    )..setWatched(_watched);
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
    streams.setWatched(_watched);
    grant(_otherKey);
    streams
      ..setWatched(const <String, String>{})
      ..setWatched(_watched)
      ..onDeleted(streamKey: _otherKey, reason: 'user_requested');
    grant(_otherKey);
    expect(streams.streamOf('owner')!.connection, 2);
  });

  testWidgets('a watch waits for the gateway to come back', (
    WidgetTester tester,
  ) async {
    open();
    gateway.online = false;
    streams.setWatched(_watched);
    await tester.pump(const Duration(minutes: 2));
    expect(streams.streamOf('owner'), isNotNull);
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
    streams.setWatched(_watched);
    grant(_otherKey);
    streams.onDeleted(
      streamKey: _otherKey,
      reason: 'stream_ended',
      unavailable: true,
    );
    await tester.pump(const Duration(seconds: 2));
    expect(gateway.log.last, 'watch:$_otherKey');
    streams.onDeleted(streamKey: _otherKey, reason: 'stream_ended');
    expect(streams.streamOf('owner'), isNull);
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
    streams.setWatched(_watched);
    grant(_otherKey);
    state(1, 'connected');
    video(1, active: true);
    streams
      ..setVideoShown('owner', shown: true)
      ..setVideoShown('owner', shown: false)
      ..setVideoShown('owner', shown: false)
      ..setVideoShown('owner', shown: true);
    expect(qualities(), <Object?>[100, 0, 100]);
    expect(backend.sent('disconnect'), isEmpty);
  });

  test('ends an own stream the server kept from an earlier call', () {
    streams.onCreated(streamKey: _ownKey, rtcChannelId: '77');
    expect(gateway.log, <String>['delete:$_ownKey']);
    streams.onCreated(streamKey: _otherKey, rtcChannelId: '77');
    expect(gateway.log, hasLength(1));
  });

  group('your own stream on another device', () {
    const Map<String, String> laptop = <String, String>{'laptop': '3'};

    test('is watched without looking like a share from here', () async {
      streams.setWatched(laptop);
      expect(gateway.log, <String>['watch:$_ownKey']);
      grant(_ownKey);
      expect(backend.sent('connect').single['kind'], 'stream_watch');
      state(1, 'connected');
      video(1, active: true, userId: '3', sessionId: 'laptop');
      expect(streams.streamOf('laptop')!.video, isNotNull);
      expect(streams.streamOf('self'), isNull);
      expect(streams.isPublishing, isFalse);

      await streams.stopPublishing();
      expect(streams.streamOf('laptop'), isNotNull);
      expect(gateway.log, hasLength(1));
    });

    test('makes way for a share from here', () async {
      streams.setWatched(laptop);
      grant(_ownKey);
      state(1, 'connected');
      final Future<void> published = streams.publish(FakeScreenCapture());
      await pumpEventQueue();
      expect(gateway.log, <String>[
        'watch:$_ownKey',
        'delete:$_ownKey',
        'create',
      ]);
      expect(backend.sent('disconnect').single['connection'], 1);
      streams.onDeleted(streamKey: _ownKey, reason: 'user_requested');
      grant(_ownKey);
      state(2, 'connected');
      await published;
      expect(streams.isPublishing, isTrue);

      streams.setWatched(laptop);
      expect(streams.streamOf('laptop'), isNull);
      expect(streams.isPublishing, isTrue);
    });
  });

  test('only the sharing device of someone has their stream', () {
    streams.setWatched(_watched);
    grant(_otherKey);
    state(1, 'connected');
    video(1, active: true);
    expect(streams.streamOf('owner'), isNotNull);
    expect(streams.streamOf('their-phone'), isNull);

    streams.setWatched(const <String, String>{'their-phone': '10'});
    expect(gateway.log, <String>[
      'watch:$_otherKey',
      'delete:$_otherKey',
      'watch:$_otherKey',
    ]);
    expect(streams.streamOf('owner'), isNull);
    expect(streams.streamOf('their-phone'), isNotNull);
  });

  group('a screen on the voice connection', () {
    final int lane = EngineClient.screenLaneOf(9);

    setUp(() async {
      await streams.close();
      streams = EngineStreams(
        client: client,
        voice: testGrant(),
        gateway: gateway,
        voiceConnection: () => 9,
      );
    });

    test('is shared without a connection of its own', () async {
      state(lane, 'connected');
      final FakeScreenCapture capture = FakeScreenCapture();
      await streams.publish(capture);
      expect(gateway.log, <String>['create']);
      expect(capture.log, <String>['start:$lane']);
      expect(streams.isPublishing, isTrue);

      streams.onDeleted(streamKey: _ownKey, reason: 'user_requested');
      grant(_ownKey);
      expect(backend.sent('connect'), isEmpty);
      expect(streams.isPublishing, isTrue);

      await streams.stopPublishing();
      expect(gateway.log.last, 'delete:$_ownKey');
      expect(backend.sent('set_video_published').last, <String, Object?>{
        'type': 'set_video_published',
        'connection': lane,
        'published': false,
      });
      expect(backend.sent('disconnect'), isEmpty);
      expect(capture.log.last, 'stop');
    });

    test('ends when the server has no room for it', () async {
      state(lane, 'connected');
      await streams.publish(FakeScreenCapture());
      state(lane, 'closed', 'ingress_full');
      expect(streams.isPublishing, isFalse);
      expect(gateway.log.last, 'delete:$_ownKey');
    });

    test('is watched on the voice connection', () {
      state(lane, 'connected');
      streams.setWatched(_watched);
      grant(_otherKey);
      expect(backend.sent('connect'), hasLength(1));
      video(lane, active: true);
      expect(backend.sent('disconnect').single['connection'], 1);
      final EngineStream stream = streams.streamOf('owner')!;
      expect(stream.video!.connection, lane);
      expect(stream.isConnected, isTrue);
      backend.emit('speaking', <String, Object?>{
        'connection': lane,
        'session_id': 'owner',
        'source': 'screen_audio',
        'speaking': true,
      });
      expect(stream.hasAudio, isTrue);
      grant(_otherKey);
      expect(backend.sent('connect'), hasLength(1));

      streams.setWatched(const <String, String>{});
      expect(backend.sent('set_video_wants').last['wants'], isEmpty);
      expect(backend.sent('disconnect'), hasLength(1));
    });

    test('is shown at once to someone who starts watching later', () {
      video(lane, active: true);
      expect(streams.streamOf('owner'), isNull);
      streams.setWatched(_watched);
      expect(streams.streamOf('owner')!.video!.connection, lane);
      expect(gateway.log, <String>['watch:$_otherKey']);
    });

    test('ends when its owner leaves the call', () {
      streams.setWatched(_watched);
      video(lane, active: true);
      backend.emit('participant_left', <String, Object?>{
        'connection': 9,
        'user_id': '10',
        'session_id': 'owner',
      });
      expect(streams.streamOf('owner')!.video, isNull);
      expect(streams.streamOf('owner')!.isConnected, isFalse);
    });

    test('of others does not move a share from here onto it', () async {
      video(lane, active: true);
      final Future<void> published = streams.publish(FakeScreenCapture());
      await pumpEventQueue();
      grant(_ownKey);
      expect(backend.sent('connect').single['kind'], 'stream_publish');
      state(1, 'connected');
      await published;
      expect(streams.isPublishing, isTrue);
    });

    test('keeps every watched screen when one more is added', () {
      state(lane, 'connected');
      video(lane, active: true);
      video(lane, active: true, userId: '11', sessionId: 'third');
      streams.setWatched(const <String, String>{'owner': '10', 'third': '11'});
      expect(backend.sent('set_video_wants').last['wants'], hasLength(2));
    });
  });
}
