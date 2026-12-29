import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/cooldowns_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/services/actions.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

const SoundboardSound _own = SoundboardSound(
  id: '7',
  name: 'Horn',
  guildId: 'g1',
);

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: 'g1',
    channelId: 'c1',
    activeConnectionId: 'mine',
  );
}

class _JoinSounds extends JoinSounds {
  _JoinSounds(this.initial);

  final Map<String?, JoinSound> initial;

  @override
  Map<String?, JoinSound> build() => initial;
}

class _Server implements HttpClientAdapter {
  final List<(String, Object?)> requests = <(String, Object?)>[];
  int status = 204;
  Map<String, Object?> body = <String, Object?>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add((options.uri.path, options.data));
    return ResponseBody.fromString(
      status == 204 ? '' : jsonEncode(body),
      status,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _Server server;

  setUp(() => server = _Server());

  ProviderContainer open({
    Map<String?, JoinSound> joinSounds = const <String?, JoinSound>{
      null: JoinSound(soundId: '9', guildId: '0'),
    },
    List<VoiceState> here = const <VoiceState>[],
    bool active = true,
    bool perk = true,
    String? call = 'c1',
  }) {
    final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'))
      ..httpClientAdapter = server;
    final ProviderContainer container = ProviderContainer(
      overrides: [
        currentUserIdProvider.overrideWithValue('me'),
        fluxerClientProvider.overrideWithValue(FluxerClient(dio)),
        voiceSessionProvider.overrideWith(_Session.new),
        soundboardCallProvider.overrideWithValue(call),
        userSoundboardActiveProvider.overrideWithValue(active),
        instanceFeatureEnabledProvider(
          LimitKeys.featureVoiceEntranceSounds,
        ).overrideWithValue(perk),
        joinSoundsProvider.overrideWith(() => _JoinSounds(joinSounds)),
        voiceStatesInChannelProvider('g1', 'c1').overrideWithValue(here),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('sends a sound once per cooldown', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = open();
      final SoundboardActions actions = container.read(
        soundboardActionsProvider,
      );
      actions.send(_own).ignore();
      actions.send(_own).ignore();
      async.elapse(const Duration(seconds: 1));
      expect(server.requests, hasLength(1));
      final (String path, Object? body) = server.requests.single;
      expect(path, '/channels/c1/send-soundboard-sound');
      expect(body, <String, Object?>{'sound_id': '7', 'source_guild_id': 'g1'});

      async.elapse(const Duration(seconds: 2));
      expect(container.read(soundCooldownsProvider), isEmpty);
      actions.send(const SoundboardSound(id: '1', name: 'Quack')).ignore();
      async.elapse(const Duration(seconds: 1));
      expect(server.requests.last.$2, <String, Object?>{'sound_id': '1'});
    });
  });

  test('waits as long as the server asks', () {
    fakeAsync((FakeAsync async) {
      server
        ..status = 429
        ..body = <String, Object?>{'retry_after': 5};
      final ProviderContainer container = open();
      container.read(soundboardActionsProvider).send(_own).ignore();
      async.elapse(const Duration(seconds: 4));
      expect(container.read(soundCooldownsProvider), contains('c1'));
      async.elapse(const Duration(seconds: 2));
      expect(container.read(soundCooldownsProvider), isEmpty);
    });
  });

  test('a failed send can be tried again right away', () async {
    server.status = 403;
    final ProviderContainer container = open();
    await expectLater(
      container.read(soundboardActionsProvider).send(_own),
      throwsA(isA<DioException>()),
    );
    expect(container.read(soundCooldownsProvider), isEmpty);
  });

  group('entrance sound', () {
    Future<int> announced(ProviderContainer container) async {
      await container.read(soundboardActionsProvider).announceArrival();
      return server.requests.length;
    }

    test('plays when you join a call', () async {
      expect(await announced(open()), 1);
      expect(server.requests.single.$1, '/channels/c1/custom-call-sounds');
    });

    test('stays quiet without a sound, the perk or a soundboard', () async {
      expect(await announced(open(joinSounds: const {})), 0);
      expect(await announced(open(perk: false)), 0);
      expect(await announced(open(active: false)), 0);
      expect(await announced(open(call: null)), 0);
    });

    test('stays quiet when another device of yours is in the call', () async {
      const VoiceState mine = VoiceState(
        userId: 'me',
        channelId: 'c1',
        guildId: 'g1',
        connectionId: 'mine',
      );
      const VoiceState other = VoiceState(
        userId: 'me',
        channelId: 'c1',
        guildId: 'g1',
        connectionId: 'phone',
      );
      expect(await announced(open(here: const <VoiceState>[mine, other])), 0);
      expect(await announced(open(here: const <VoiceState>[mine])), 1);
    });
  });
}
