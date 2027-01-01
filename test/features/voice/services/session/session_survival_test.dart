import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../helpers/open_test_database.dart';

class _Gateway extends Fake implements GatewayConnection {
  final StreamController<GatewayState> states =
      StreamController<GatewayState>.broadcast(sync: true);
  final List<GatewayVoiceStateUpdate> sent = <GatewayVoiceStateUpdate>[];
  GatewayState current = GatewayState.connected;

  @override
  String? get sessionId => 'new-session';

  @override
  GatewayState get state => current;

  @override
  Stream<GatewayState> get stateChanges => states.stream;

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    if (current != GatewayState.connected) {
      return false;
    }
    sent.add(update);
    return true;
  }

  void emit(GatewayState value) {
    current = value;
    states.add(value);
  }
}

class _RecordingSfx extends Fake implements FluxerSFX {
  final List<FluxerSfxClip> played = <FluxerSfxClip>[];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0,
    bool ignoreRingerPolicy = false,
  }) async {
    played.add(clip);
  }
}

class _SeededSession extends VoiceSession {
  VoiceSessionState get seeded => state;
  set seeded(VoiceSessionState value) => state = value;
}

const VoiceSessionState _inCall = VoiceSessionState(
  isConnected: true,
  guildId: 'g1',
  channelId: 'v1',
  activeConnectionId: 'c1',
);

VoiceState _selfState(String sessionId) => VoiceState(
  userId: 'me',
  guildId: 'g1',
  channelId: 'v1',
  connectionId: 'c1',
  sessionId: sessionId,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Gateway gateway;
  late _RecordingSfx sfx;
  late ProviderContainer container;
  late _SeededSession session;

  setUp(() {
    gateway = _Gateway();
    sfx = _RecordingSfx();
    final FluxerDatabase database = openTestDatabase();
    container = ProviderContainer(
      overrides: [
        gatewayConnectionProvider.overrideWithValue(gateway),
        fluxerSfxProvider.overrideWithValue(sfx),
        fluxerDatabaseProvider.overrideWithValue(database),
        voiceSessionProvider.overrideWith(_SeededSession.new),
      ],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set('me');
    session = container.read(voiceSessionProvider.notifier) as _SeededSession;
  });

  void freshReady(FakeAsync async) {
    container.read(gatewayFullRecoveryProvider.notifier).bump();
    async
      ..elapse(kPostReadyVoiceReassertDelay)
      ..flushMicrotasks();
  }

  bool isJoin(GatewayVoiceStateUpdate update) =>
      update.channelId == 'v1' && update.connectionId == null;

  test('a call owned by an old session is rejoined under the new one', () {
    fakeAsync((FakeAsync async) {
      container
          .read(voiceStatesMapProvider('me').notifier)
          .update(_selfState('old-session'));
      session.seeded = _inCall;
      freshReady(async);
      async.elapse(const Duration(seconds: 2));

      expect(gateway.sent.first.channelId, isNull);
      expect(gateway.sent.first.connectionId, 'c1');
      expect(gateway.sent.where(isJoin), hasLength(1));
      expect(session.seeded.channelId, 'v1');
    });
  });

  test('a call already owned by this session is left alone', () {
    fakeAsync((FakeAsync async) {
      container
          .read(voiceStatesMapProvider('me').notifier)
          .update(_selfState('new-session'));
      session.seeded = _inCall;
      freshReady(async);
      async.elapse(const Duration(seconds: 2));

      expect(gateway.sent, isEmpty);
      expect(session.seeded, _inCall);
    });
  });

  test('a forgotten connection is rejoined after the gateway refuses it', () {
    fakeAsync((FakeAsync async) {
      session.seeded = _inCall;
      freshReady(async);
      expect(gateway.sent.single.connectionId, 'c1');

      session.handleGatewayError(
        const GatewayErrorEvent(
          code: GatewayErrorCodes.voiceConnectionNotFound,
          message: 'Voice connection not found',
        ),
      );
      async.elapse(const Duration(seconds: 2));

      expect(gateway.sent.where(isJoin), hasLength(1));
    });
  });

  test('recovery waits for the gateway and then rejoins', () {
    fakeAsync((FakeAsync async) {
      container
          .read(voiceStatesMapProvider('me').notifier)
          .update(_selfState('old-session'));
      session.seeded = _inCall;
      container.read(gatewayFullRecoveryProvider.notifier).bump();
      async.elapse(
        kPostReadyVoiceReassertDelay + const Duration(milliseconds: 500),
      );
      gateway
        ..sent.clear()
        ..emit(GatewayState.reconnecting);
      async.elapse(const Duration(minutes: 3));
      expect(gateway.sent, isEmpty);
      expect(session.seeded.channelId, 'v1');

      gateway.emit(GatewayState.connected);
      async.elapse(const Duration(seconds: 2));
      expect(gateway.sent.where(isJoin), hasLength(1));
    });
  });

  test('an unavailable guild keeps the call until the grace ends', () {
    fakeAsync((FakeAsync async) {
      session
        ..seeded = _inCall
        ..handleGuildUnavailable('g1');
      async.elapse(kUnavailableGuildVoiceGrace - const Duration(seconds: 1));
      expect(session.seeded.isConnected, isTrue);

      expect(sfx.played, isNot(contains(FluxerSfxClip.voiceDisconnect)));

      async.elapse(const Duration(seconds: 2));
      expect(sfx.played, contains(FluxerSfxClip.voiceDisconnect));
    });
  });

  test('a guild that comes back keeps the call', () {
    fakeAsync((FakeAsync async) {
      container
          .read(voiceStatesMapProvider('me').notifier)
          .update(_selfState('new-session'));
      session
        ..seeded = _inCall
        ..handleGuildUnavailable('g1')
        ..handleGuildAvailable('g1');
      async.elapse(kUnavailableGuildVoiceGrace * 2);

      expect(session.seeded.isConnected, isTrue);
    });
  });
}
