import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/src/video.dart';
import 'package:fluxer_voice_native/testing.dart';

void main() {
  late FakeBackend backend;
  late FakeHost host;
  late RecordingObserver observer;
  late EngineClient client;
  late EngineCall call;

  EngineCall start({bool stage = false}) {
    backend = FakeBackend();
    observer = RecordingObserver();
    host = FakeHost();
    client = EngineClient(backend, host, videoCodecs: testVideoCodecs);
    return EngineCall(
      client: client,
      grant: testGrant(stage: stage),
      observer: observer,
    )..connect();
  }

  setUp(() => call = start());

  tearDown(() async {
    await call.close();
    await client.dispose();
  });

  void join(String userId, String sessionId) =>
      backend.emit('participant_joined', <String, Object?>{
        'user_id': userId,
        'session_id': sessionId,
      });

  void state(String state, [String? reason]) => backend.emit(
    'state',
    <String, Object?>{'state': state, 'reason': reason},
  );

  test('sends the whole grant when it connects', () {
    final Map<String, Object?> connect = backend.sent('connect').single;
    expect(connect['connection'], 1);
    expect(connect['kind'], 'voice');
    expect(connect['endpoint'], 'wss://voice.example.com');
    expect(connect['server_id'], '1');
    expect(connect['channel_id'], '2');
    expect(connect['user_id'], '3');
    expect(connect['session_id'], 'self');
    expect(connect['stage'], isFalse);
  });

  test('reports connect, reconnect and close in order', () {
    state('connecting');
    state('connected');
    state('reconnecting');
    state('connected');
    state('closed', 'over_limit');
    expect(observer.log, <String>[
      'connected',
      'reconnecting',
      'reconnected',
      'closed:overLimit',
    ]);
    expect(call.everConnected, isTrue);
    expect(call.state, EngineConnectionState.closed);
  });

  test('tracks who is in the call', () {
    int changes = 0;
    call.addListener(() => changes++);
    join('10', 'a');
    join('10', 'b');
    expect(call.remote.keys, <String>['a', 'b']);
    backend
      ..emit('participant_left', <String, Object?>{'session_id': 'a'})
      ..emit('participant_left', <String, Object?>{'session_id': 'a'});
    expect(call.remote.keys, <String>['b']);
    expect(changes, 3);
    expect(observer.log, <String>['joined:10', 'joined:10', 'left:10']);
  });

  test('tracks speakers and drops them when they leave', () {
    join('10', 'a');
    backend
      ..emit('speaking', <String, Object?>{
        'session_id': 'a',
        'source': 'microphone',
        'speaking': true,
      })
      ..emit('speaking', <String, Object?>{
        'session_id': 'a',
        'source': 'screen_audio',
        'speaking': false,
      })
      ..emit('local_speaking', <String, Object?>{'speaking': true});
    expect(call.speaking, <String>{'a', 'self'});
    backend.emit('participant_left', <String, Object?>{'session_id': 'a'});
    expect(call.speaking, <String>{'self'});
  });

  test('ignores speech from someone who is not in the call', () {
    backend.emit('speaking', <String, Object?>{
      'session_id': 'ghost',
      'source': 'microphone',
      'speaking': true,
    });
    expect(call.speaking, isEmpty);
  });

  test('tells when the system already reduces noise', () {
    expect(call.systemReducesNoise, isFalse);
    backend.emit('system_noise_reduction', <String, Object?>{'active': true});
    expect(call.systemReducesNoise, isTrue);
  });

  test('counts the channels of a device once per question', () async {
    final Future<int?> first = client.countInputChannels('Interface');
    final Future<int?> second = client.countInputChannels('Interface');
    final Future<int?> unplugged = client.countInputChannels('Gone');
    expect(backend.sent('count_input_channels'), hasLength(2));
    backend
      ..emit('input_channels', <String, Object?>{
        'device': 'Interface',
        'channels': 4,
      })
      ..emit('input_channels', <String, Object?>{'device': 'Gone'});
    expect(await first, 4);
    expect(await second, 4);
    expect(await unplugged, isNull);
  });

  test('ignores another connection', () {
    backend.emit('state', <String, Object?>{
      'connection': 2,
      'state': 'closed',
      'reason': 'removed',
    });
    expect(observer.log, isEmpty);
  });

  test('keeps the privacy code and the call quality', () {
    int changes = 0;
    call.addListener(() => changes++);
    backend
      ..emit('encrypted', <String, Object?>{'code': '12345 67890'})
      ..emit('stats', <String, Object?>{
        'rtt_ms': 12,
        'packet_loss': 1.5,
        'audio_dropouts': 0,
        'audio_delay_ms': 95,
        'jitter_ms': 6,
        'video': <String, Object?>{
          'freezes': 2,
          'delay_us': 1000000,
          'squared_delay': 40000000000.0,
        },
      });
    expect(call.privacyCode, '12345 67890');
    expect(changes, 1);
    final EngineCallQuality quality = call.quality;
    expect(quality.roundTripMs, 12);
    expect(quality.packetLoss, 1.5);
    expect(quality.audioDropouts, 0);
    expect(quality.audioDelayMs, 95);
    expect(quality.jitterMs, 6);
    expect(quality.video?.freezes, 2);
    expect(quality.video?.framerate, 25);
    backend
      ..emit('encrypted', <String, Object?>{'code': null})
      ..emit('stats', <String, Object?>{'rtt_ms': null, 'video': null});
    expect(call.privacyCode, isNull);
    expect(call.quality, const EngineCallQuality());
  });

  test('knows when nobody else is in the call', () {
    expect(call.isAlone, isFalse);
    backend.emit('state', <String, Object?>{'state': 'connected'});
    expect(call.isAlone, isTrue);
    join('10', 'phone');
    expect(call.isAlone, isFalse);
    backend.emit('participant_left', <String, Object?>{'session_id': 'phone'});
    expect(call.isAlone, isTrue);
    backend.emit('state', <String, Object?>{'state': 'reconnecting'});
    expect(call.isAlone, isFalse);
  });

  test('keeps the keys people are verified with', () async {
    join('10', 'phone');
    expect(await call.verificationCode(call.remote['phone']!), isNull);
    backend
      ..emit('local_identity', <String, Object?>{
        'public_key': 'own',
        'signature': 'signed',
      })
      ..emit('peer_identity', <String, Object?>{
        'user_id': '10',
        'session_id': 'phone',
        'public_key': 'theirs',
      });
    expect(observer.log, contains('identity:own'));
    final EngineParticipant person = call.remote['phone']!;
    expect(person.publicKey, 'theirs');
    final Future<String?> code = call.verificationCode(person);
    final Map<String, Object?> asked = backend
        .sent('compare_identities')
        .single;
    expect(asked['user_id'], '3');
    expect(asked['public_key'], 'own');
    expect(asked['peer_user_id'], '10');
    expect(asked['peer_public_key'], 'theirs');
    backend.emit('verification_code', <String, Object?>{
      'request': asked['request'],
      'code': '12345 67890',
    });
    expect(await code, '12345 67890');
    backend.emit('participant_left', <String, Object?>{'session_id': 'phone'});
    expect(person.publicKey, isNull);
  });

  test('keeps a key that arrives before the member does', () {
    backend.emit('peer_identity', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
      'public_key': 'theirs',
    });
    expect(call.remote, isEmpty);
    join('10', 'phone');
    expect(call.remote['phone']!.publicKey, 'theirs');
  });

  test('only sends a saved identity when there is one', () {
    expect(backend.sent('connect').single, isNot(contains('identity')));
    client.connect(
      const EngineGrant(
        kind: EngineConnectionKind.voice,
        endpoint: 'wss://voice.example.com',
        token: 'token',
        serverId: '1',
        channelId: '2',
        userId: '3',
        sessionId: 'self',
        identity: EngineSavedIdentity(privateKey: 'key', sessionId: 'device'),
      ),
    );
    expect(backend.sent('connect').last['identity'], <String, Object?>{
      'private_key': 'key',
      'session_id': 'device',
    });
  });

  test('tells how the video of a member is doing', () {
    backend
      ..emit('participant_joined', <String, Object?>{
        'user_id': '10',
        'session_id': 'phone',
        'existing': true,
      })
      ..emit('participant_video', <String, Object?>{
        'user_id': '10',
        'session_id': 'phone',
        'active': true,
      })
      ..emit('participant_video_status', <String, Object?>{
        'user_id': '10',
        'session_id': 'phone',
        'status': 'undecodable',
      });
    expect(
      call.remote['phone']?.camera?.status,
      EngineVideoStatus.undecodable,
    );
  });

  test('passes on why the quality changed', () {
    backend
      ..emit('quality', <String, Object?>{'notice': 'node_busy'})
      ..emit('encode_failed');
    expect(observer.log, <String>['quality:nodeBusy']);
  });

  test('reports audio faults', () {
    backend.emit('audio_fault', <String, Object?>{
      'fault': 'microphone_permission',
    });
    expect(observer.log, <String>['fault:microphonePermission']);
  });

  test('sends microphone changes once', () {
    final MicrophoneState open = call.microphone.copyWith(
      open: true,
      muted: false,
    );
    call
      ..setMicrophone(open)
      ..setMicrophone(open);
    final Map<String, Object?> sent = backend.sent('set_microphone').single;
    expect(sent['enabled'], isTrue);
    expect(sent['muted'], isFalse);
    expect(sent['push_to_talk'], isFalse);
    expect(sent['noise_suppression'], 'rnnoise');
  });

  test('knows who speaks with priority until they leave', () {
    void priority(String sessionId, {required bool speaking}) =>
        backend.emit('priority_speaking', <String, Object?>{
          'session_id': sessionId,
          'speaking': speaking,
        });
    join('10', 'phone');
    priority('phone', speaking: true);
    priority('stranger', speaking: true);
    expect(call.prioritySpeaking, <String>{'phone'});
    priority('phone', speaking: false);
    expect(call.prioritySpeaking, isEmpty);
    priority('phone', speaking: true);
    backend.emit('participant_left', <String, Object?>{'session_id': 'phone'});
    expect(call.prioritySpeaking, isEmpty);
  });

  test('the sound of your share can be muted', () {
    client.setShareAudioMuted(muted: true);
    expect(backend.sent('set_share_audio_muted').single['muted'], isTrue);
  });

  test('the threshold and priority reach the microphone', () {
    call
      ..setMicrophone(call.microphone.copyWith(open: true, muted: false))
      ..setMicrophone(
        call.microphone.withGate(
          open: true,
          manual: false,
          priority: true,
          activityThreshold: 70,
        ),
      );
    final Map<String, Object?> sent = backend.sent('set_microphone').last;
    expect(sent['priority'], isTrue);
    expect(sent['activity_threshold'], 70);
    call.setMicrophone(call.microphone.copyWith(gain: 2));
    expect(backend.sent('set_microphone').last['activity_threshold'], 70);
  });

  test('the input level is measured only while someone looks', () {
    List<Object?> meter() => <Object?>[
      for (final Map<String, Object?> sent in backend.sent('set_input_meter'))
        sent['enabled'],
    ];
    void first() {}
    void second() {}
    expect(meter(), isEmpty);
    call.inputLevel
      ..addListener(first)
      ..addListener(second);
    expect(meter(), <Object?>[true]);
    backend.emit('input_level', <String, Object?>{'level': 0.6});
    expect(call.inputLevel.value, 0.6);
    call.inputLevel
      ..removeListener(first)
      ..removeListener(second)
      ..removeListener(second);
    expect(meter(), <Object?>[true, false]);
    backend.emit('input_level', <String, Object?>{'level': 0.6});
    expect(call.inputLevel.value, 0);
  });

  test('voice activity returns when a closed gate opens again', () {
    List<Object?> pushToTalk() => <Object?>[
      for (final Map<String, Object?> sent in backend.sent('set_microphone'))
        (sent['push_to_talk'], sent['push_to_talk_held']),
    ];
    MicrophoneState gated({bool open = true, bool manual = false}) =>
        call.microphone.withGate(
          open: open,
          manual: manual,
          priority: false,
          activityThreshold: null,
        );
    call
      ..setMicrophone(call.microphone.copyWith(open: true, muted: false))
      ..setMicrophone(gated(open: false))
      ..setMicrophone(gated())
      ..setMicrophone(gated(manual: true));
    expect(pushToTalk(), <Object?>[
      (false, true),
      (true, false),
      (false, true),
      (true, true),
    ]);
  });

  test('detecting speech while muted outlasts other changes', () {
    call
      ..setMicrophone(call.microphone.copyWith(detectsMutedSpeech: true))
      ..setMicrophone(call.microphone.copyWith(open: true, muted: false))
      ..setMicrophone(
        call.microphone.withGate(
          open: true,
          manual: true,
          priority: false,
          activityThreshold: null,
        ),
      );
    expect(
      backend
          .sent('set_microphone')
          .map((Map<String, Object?> sent) => sent['detects_muted_speech']),
      everyElement(isTrue),
    );
    expect(backend.sent('set_microphone'), hasLength(3));
  });

  test('only an open microphone restarts', () {
    call.restartMicrophone();
    expect(backend.sent('restart_microphone'), isEmpty);
    call
      ..setMicrophone(call.microphone.copyWith(open: true))
      ..restartMicrophone();
    expect(backend.sent('restart_microphone'), hasLength(1));
  });

  test('the microphone session follows the capture stream', () {
    int changes = 0;
    call.addListener(() => changes++);
    expect(call.microphoneSession, isNull);
    host.listener!
      ..onMicrophoneSession(41)
      ..onMicrophoneSession(41);
    expect(call.microphoneSession, 41);
    expect(changes, 1);
    host.listener!.onMicrophoneSession(0);
    expect(call.microphoneSession, isNull);
    expect(changes, 2);
  });

  test('no processing sends music', () {
    call.setMicrophone(
      call.microphone.copyWith(
        open: true,
        processing: const MicrophoneProcessing(
          echoCancellation: false,
          noiseSuppression: EngineNoiseSuppression.off,
          autoGain: false,
        ),
      ),
    );
    expect(backend.sent('set_microphone').single['music'], isTrue);
  });

  test('the system can take over noise suppression', () {
    call.setMicrophone(
      call.microphone.copyWith(
        open: true,
        processing: const MicrophoneProcessing(
          noiseSuppression: EngineNoiseSuppression.system,
        ),
      ),
    );
    final Map<String, Object?> sent = backend.sent('set_microphone').single;
    expect(sent['noise_suppression'], 'system');
    expect(sent['music'], isFalse);
  });

  test('reports talking while muted and system processing', () {
    int changes = 0;
    call.addListener(() => changes++);
    backend
      ..emit('muted_speech', <String, Object?>{'speaking': true})
      ..emit('system_processing', <String, Object?>{'active': true});
    expect(call.isTalkingWhileMuted, isTrue);
    expect(call.usesSystemProcessing, isTrue);
    expect(changes, 2);
    backend
      ..emit('muted_speech', <String, Object?>{'speaking': false})
      ..emit('system_processing', <String, Object?>{'active': false});
    expect(call.isTalkingWhileMuted, isFalse);
    expect(call.usesSystemProcessing, isFalse);
  });

  test('a stage switches between listening and speaking', () async {
    await call.close();
    call = start(stage: true);
    expect(backend.sent('connect').last['stage'], isTrue);
    expect(backend.sent('connect').last['receive_only'], isTrue);
    call
      ..setReceiveOnly(receiveOnly: true)
      ..setReceiveOnly(receiveOnly: false)
      ..setReceiveOnly(receiveOnly: false)
      ..setReceiveOnly(receiveOnly: true);
    expect(
      <Object?>[
        for (final Map<String, Object?> sent in backend.sent(
          'set_receive_only',
        ))
          sent['receive_only'],
      ],
      <Object?>[false, true],
    );
  });

  test('a role that changes before connecting is sent afterwards', () async {
    await call.close();
    call = EngineCall(
      client: client,
      grant: testGrant(stage: true),
      observer: observer,
    )..setReceiveOnly(receiveOnly: false);
    expect(backend.sent('set_receive_only'), isEmpty);
    call.connect();
    expect(backend.sent('connect').last['receive_only'], isTrue);
    expect(backend.sent('set_receive_only').single['receive_only'], isFalse);
  });

  test('close releases the microphone and ignores later events', () async {
    join('10', 'a');
    await call.close();
    expect(backend.sent('set_microphone').last['enabled'], isFalse);
    expect(backend.sent('disconnect').single['connection'], 1);
    final int sent = backend.commands.length;
    state('closed', 'removed');
    call
      ..setMicrophone(call.microphone.copyWith(open: true))
      ..setDeafened(deafened: true)
      ..setVolume('10', 1)
      ..setInputDevice('Mic')
      ..setOutputDevice('Speaker')
      ..setStreamOutput(null, sameAsVoice: true)
      ..setBalance('10', 1);
    await call.close();
    expect(backend.commands, hasLength(sent));
    expect(observer.log, <String>['joined:10']);
    expect(call.remote, isEmpty);
  });

  final CaptureSettings settings = CaptureSettings(
    maxLongEdge: 1280,
    maxFramerate: 30,
    bitrate: 2000000,
    shareAudio: false,
    screen: false,
  );

  void video(String sessionId, {required bool active}) =>
      backend.emit('participant_video', <String, Object?>{
        'user_id': '10',
        'session_id': sessionId,
        'active': active,
      });

  test('a new grant keeps the call and its camera', () async {
    await call.startCamera('camera', settings);
    backend.emit('grant_expired');
    expect(observer.log, contains('grant_expired'));
    call
      ..renewGrant(endpoint: 'wss://next.example.com', token: 'next')
      ..renewGrant(endpoint: 'wss://next.example.com', token: 'next');
    final Map<String, Object?> sent = backend.sent('renew_grant').single;
    expect(sent['connection'], 1);
    expect(sent['endpoint'], 'wss://next.example.com');
    expect(sent['token'], 'next');
    expect(call.grant.token, 'next');
    expect(call.grant.sessionId, 'self');
    expect(backend.sent('disconnect'), isEmpty);
    expect(host.log, isNot(contains('stopCapture:1')));
  });

  test('audio waits for the phone audio session', () async {
    await call.close();
    host.hasAudioSession = true;
    call = EngineCall(client: client, grant: testGrant(), observer: observer)
      ..connect(speaker: false);
    List<Object?> active() => <Object?>[
      for (final Map<String, Object?> sent in backend.sent('set_audio_active'))
        sent['active'],
    ];
    expect(active(), <Object?>[false]);
    await pumpEventQueue();
    expect(host.log, <String>['startAudio:false']);
    expect(active(), <Object?>[false, true]);
    host.listener!.onAudioActive(active: false);
    host.listener!.onAudioActive(active: true);
    expect(active(), <Object?>[false, true, false, true]);
    await call.close();
    expect(host.log.last, 'stopAudio');
  });

  test('a held call ends silently and the next one has audio', () async {
    call.setAudioHeld(held: true);
    await call.close();
    expect(backend.sent('set_audio_active').single['active'], isFalse);
    call = EngineCall(client: client, grant: testGrant(), observer: observer)
      ..connect();
    expect(backend.sent('set_audio_active').last['active'], isTrue);
  });

  test('audio stays paused while the phone refuses it', () async {
    await call.close();
    host
      ..hasAudioSession = true
      ..audioStarts = false;
    call = EngineCall(client: client, grant: testGrant(), observer: observer)
      ..connect();
    await pumpEventQueue();
    expect(backend.sent('set_audio_active').last['active'], isFalse);
    host.listener!.onAudioActive(active: true);
    expect(backend.sent('set_audio_active').last['active'], isTrue);
  });

  test('a camera that opens after the call ended is stopped', () async {
    final Future<void> camera = call.startCamera('track', settings);
    await call.close();
    await camera;
    expect(host.log.last, 'stopCapture:1');
    expect(backend.sent('set_video_published'), isEmpty);
  });

  test('offers every codec this device can use', () {
    expect(backend.sent('connect').single['video_codecs'], <Object?>[
      <String, Object?>{
        'name': 'VP8',
        'encode': true,
        'decode': true,
        'preferred': false,
      },
      <String, Object?>{
        'name': 'VP9',
        'encode': false,
        'decode': true,
        'preferred': false,
      },
      <String, Object?>{
        'name': 'H264',
        'encode': true,
        'decode': true,
        'preferred': true,
      },
    ]);
    expect(backend.sent('connect').single['screen_encoder'], 'automatic');
  });

  test('a camera opens and closes', () {
    join('10', 'a');
    video('a', active: true);
    final EngineVideo camera = call.remote['a']!.camera!;
    video('a', active: true);
    expect(call.remote['a']!.camera, same(camera));
    video('a', active: false);
    expect(call.remote['a']!.camera, isNull);
  });

  test('asks for wanted cameras once', () {
    join('10', 'a');
    call
      ..setCameraWants(<String, int>{'a': 50, 'ghost': 100})
      ..setCameraWants(<String, int>{'a': 50, 'ghost': 100})
      ..setCameraWants(<String, int>{});
    final List<Object?> wants = <Object?>[
      for (final Map<String, Object?> sent in backend.sent('set_video_wants'))
        sent['wants'],
    ];
    expect(wants, <Object?>[
      <Map<String, Object?>>[
        <String, Object?>{'user_id': '10', 'session_id': 'a', 'quality': 50},
      ],
      <Map<String, Object?>>[],
    ]);
  });

  test('asks for a camera at the size it is shown', () async {
    join('10', 'a');
    video('a', active: true);
    call.setCameraWants(<String, int>{'a': 100});
    final EngineVideo camera = call.remote['a']!.camera!
      ..setExtent('grid', const EngineViewExtent(pixels: 90000, framerate: 120))
      ..setExtent(
        'main',
        const EngineViewExtent(pixels: 921600, framerate: 120),
      );
    await Future<void>.delayed(const Duration(milliseconds: 350));
    expect(backend.sent('set_video_wants').last['wants'], <Object?>[
      <String, Object?>{
        'user_id': '10',
        'session_id': 'a',
        'quality': 100,
        'pixel_count': 921600,
        'max_framerate': 120,
      },
    ]);
    call.setCameraWants(<String, int>{'a': 25});
    expect(
      (backend.sent('set_video_wants').last['wants']! as List<Object?>).single,
      containsPair('max_framerate', 30),
    );
    camera.setExtent('main', null);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    expect(
      (backend.sent('set_video_wants').last['wants']! as List<Object?>).single,
      containsPair('pixel_count', 90000),
    );
  });

  test('a camera wanted before its owner joins is asked for later', () {
    call.setCameraWants(<String, int>{'a': 50});
    expect(backend.sent('set_video_wants'), isEmpty);
    join('10', 'a');
    expect(backend.sent('set_video_wants').single['wants'], hasLength(1));
  });

  test('publishes the camera after capture starts', () async {
    await call.startCamera('track', settings);
    expect(host.log, <String>['startTrack:1:track']);
    expect(backend.sent('set_video_published').single['published'], isTrue);
    await call.stopCamera();
    expect(host.log.last, 'stopCapture:1');
    expect(backend.sent('set_video_published').last['published'], isFalse);
  });

  test('knows what encodes the camera while it is on', () async {
    void encoder({required bool hardware}) =>
        backend.emit('video_encoder', <String, Object?>{
          'connection': 1,
          'codec': 3,
          'hardware': hardware,
        });
    await call.startCamera('track', settings);
    expect(call.cameraEncoder, isNull);
    encoder(hardware: true);
    expect(call.cameraEncoder, (codec: EngineVideoCodec.h264, hardware: true));
    encoder(hardware: false);
    expect(call.cameraEncoder?.hardware, isFalse);
    await call.stopCamera();
    expect(call.cameraEncoder, isNull);
  });

  test('a camera that fails to start is not published', () async {
    host.startError = StateError('no camera');
    await expectLater(call.startCamera('track', settings), throwsStateError);
    expect(backend.sent('set_video_published'), isEmpty);
  });

  test('sends volume, deafen and devices', () {
    call
      ..setVolume('10', 1.5)
      ..setVolume('10', 0, source: EngineAudioSource.screenAudio)
      ..setDeafened(deafened: true)
      ..setInputDevice('Mic')
      ..setInputDevice('Interface', channels: EngineInputChannels.second)
      ..setOutputDevice(null)
      ..setStreamOutput('Speakers', sameAsVoice: false)
      ..setBalance('10', -0.5);
    expect(backend.sent('set_balance').single['balance'], -0.5);
    expect(backend.sent('set_stream_output').single, <String, Object?>{
      'type': 'set_stream_output',
      'same_as_voice': false,
      'device': 'Speakers',
    });
    expect(
      <Object?>[
        for (final Map<String, Object?> sent in backend.sent(
          'set_input_device',
        ))
          (sent['device'], sent['channels']),
      ],
      <Object?>[('Mic', 'first_two'), ('Interface', 'second')],
    );
    expect(backend.sent('set_volume'), <Map<String, Object?>>[
      <String, Object?>{
        'type': 'set_volume',
        'user_id': '10',
        'source': 'microphone',
        'volume': 1.5,
      },
      <String, Object?>{
        'type': 'set_volume',
        'user_id': '10',
        'source': 'screen_audio',
        'volume': 0.0,
      },
    ]);
    expect(backend.sent('set_deafened').single['deafened'], isTrue);
    expect(backend.sent('set_output_device').single['device'], isNull);
  });

  test('hanging up silences the microphone before the camera closes', () async {
    await call.startCamera('track', settings);
    final Future<void> closing = call.close();
    expect(backend.sent('set_microphone').last['enabled'], isFalse);
    expect(backend.sent('disconnect').single['connection'], 1);
    expect(host.log.last, 'startTrack:1:track');
    await closing;
    expect(host.log, contains('stopCapture:1'));
  });

  test('tells who was already there from who joins later', () {
    backend.emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'a',
      'existing': true,
    });
    join('11', 'b');
    expect(observer.log, <String>['present:10', 'joined:11']);
  });

  test('a member keeps one identity from before they join', () {
    final EngineParticipant early = call.participant(
      userId: '10',
      sessionId: 'a',
    );
    expect(call.remote, isEmpty);
    int changes = 0;
    early.addListener(() => changes++);
    join('10', 'a');
    video('a', active: true);
    expect(call.remote['a'], same(early));
    expect(changes, 1);
  });

  test('ending an old call leaves the audio of its replacement on', () async {
    await call.close();
    host.hasAudioSession = true;
    call = EngineCall(client: client, grant: testGrant(), observer: observer)
      ..connect();
    final EngineCall next = EngineCall(
      client: client,
      grant: testGrant(),
      observer: observer,
    )..connect();
    await call.close();
    expect(host.log, isNot(contains('stopAudio')));
    await next.close();
    expect(host.log.last, 'stopAudio');
  });

  group('direct calls', () {
    void direct(Map<String, Object?> body) => backend.emit('direct', body);

    test('follow what the engine reports', () {
      int changes = 0;
      call.addListener(() => changes++);
      expect(call.direct, isNull);
      direct(<String, Object?>{
        'mode': 'direct',
        'relayed': false,
        'notice': null,
        'screen_hosted': false,
        'consent': true,
        'relay_only': false,
        'links': const <Object?>[],
      });
      expect(changes, 1);
      expect(call.direct!.mode, EngineDirectMode.direct);
      expect(call.direct!.isConnected, isTrue);
      direct(<String, Object?>{'mode': 'hosted', 'notice': 'third_member'});
      expect(call.direct!.isConnected, isFalse);
      expect(call.direct!.notice, EngineDirectNotice.thirdMember);
    });

    test('mark the members who cannot be reached', () {
      join('10', 'a');
      join('11', 'b');
      void mesh(String state) => direct(<String, Object?>{
        'mode': 'mesh',
        'relayed': true,
        'consent': true,
        'links': <Object?>[
          <String, Object?>{'user_id': '10', 'session_id': 'a', 'state': state},
          <String, Object?>{'user_id': '11', 'session_id': 'b', 'state': 'up'},
        ],
      });
      int changes = 0;
      call.remote['a']!.addListener(() => changes++);
      mesh('unreachable');
      expect(call.remote['a']!.isUnreachable, isTrue);
      expect(call.remote['b']!.isUnreachable, isFalse);
      mesh('up');
      expect(call.remote['a']!.isUnreachable, isFalse);
      expect(changes, 2);
    });

    test('get the consent given before and during the call', () async {
      await call.close();
      call = EngineCall(client: client, grant: testGrant(), observer: observer)
        ..setDirectConsent((consent: true, relayOnly: false, sequence: 1))
        ..connect()
        ..setDirectConsent((consent: true, relayOnly: false, sequence: 1))
        ..setDirectConsent((consent: true, relayOnly: true, sequence: 2));
      final List<Map<String, Object?>> sent = backend
          .sent('set_direct_consent')
          .toList();
      expect(sent, hasLength(2));
      expect(sent.first['connection'], 2);
      expect(sent.last['relay_only'], isTrue);
      expect(sent.last['seq'], 2);
    });
  });
}
