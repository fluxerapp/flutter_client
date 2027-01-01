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
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/send_bucket.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/send_tokens_provider.dart';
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
  String scope = 'user';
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
        if (status == 429) 'x-ratelimit-scope': <String>[scope],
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

  void within(
    void Function(FakeAsync async, ProviderContainer container) body,
  ) => fakeAsync((FakeAsync async) => body(async, open()));

  Object? sendNow(FakeAsync async, ProviderContainer container) {
    Object? failure;
    container
        .read(soundboardActionsProvider)
        .send(_own)
        .then<Object?>((_) => null, onError: (Object error) => failure = error);
    async.elapse(Duration.zero);
    return failure;
  }

  SoundCooldown? cooldownOf(ProviderContainer container) =>
      container.read(activeSoundCooldownProvider);

  test('sends the sound with the community it comes from', () {
    within((FakeAsync async, ProviderContainer container) {
      expect(sendNow(async, container), isNull);
      final (String path, Object? body) = server.requests.single;
      expect(path, '/channels/c1/send-soundboard-sound');
      expect(body, <String, Object?>{'sound_id': '7', 'source_guild_id': 'g1'});

      container
          .read(soundboardActionsProvider)
          .send(const SoundboardSound(id: '1', name: 'Quack'))
          .ignore();
      async.elapse(Duration.zero);
      expect(server.requests.last.$2, <String, Object?>{'sound_id': '1'});
    });
  });

  test('sends four sounds in a row and then one for every refill', () {
    within((FakeAsync async, ProviderContainer container) {
      for (int sent = 1; sent < kSoundSendBurst; sent++) {
        sendNow(async, container);
        expect(server.requests, hasLength(sent));
        expect(cooldownOf(container), isNull);
      }
      sendNow(async, container);
      expect(server.requests, hasLength(kSoundSendBurst));
      expect(cooldownOf(container), isNotNull);
      expect(sendNow(async, container), isNull);
      expect(server.requests, hasLength(kSoundSendBurst));

      async.elapse(kSoundSendRefill);
      expect(cooldownOf(container), isNull);
      sendNow(async, container);
      sendNow(async, container);
      expect(server.requests, hasLength(kSoundSendBurst + 1));

      async.elapse(kSoundSendRefill * kSoundSendBurst);
      expect(container.read(soundSendTokensProvider), isEmpty);
    });
  });

  test('waits as long as the server asks', () {
    within((FakeAsync async, ProviderContainer container) {
      server
        ..status = 429
        ..body = <String, Object?>{'retry_after': 5};
      expect(sendNow(async, container), isNull);
      async.elapse(const Duration(seconds: 4));
      expect(cooldownOf(container), isNotNull);
      sendNow(async, container);
      expect(server.requests, hasLength(1));
      async.elapse(const Duration(seconds: 1));
      expect(cooldownOf(container), isNull);
    });
  });

  test('says when the call itself has had too many sounds', () {
    Matcher busyFor(Duration wait) => isA<SoundCallBusyException>().having(
      (SoundCallBusyException error) => error.retryAfter,
      'retryAfter',
      wait,
    );
    within((FakeAsync async, ProviderContainer container) {
      server
        ..status = 429
        ..scope = 'shared'
        ..body = <String, Object?>{'retry_after': 1.25};
      expect(
        sendNow(async, container),
        busyFor(const Duration(milliseconds: 1250)),
      );
      expect(cooldownOf(container), isNull);
      async.elapse(const Duration(seconds: 1));
      expect(
        sendNow(async, container),
        busyFor(const Duration(milliseconds: 250)),
      );
      expect(server.requests, hasLength(1));

      server.status = 204;
      async.elapse(const Duration(milliseconds: 250));
      expect(sendNow(async, container), isNull);
      expect(server.requests, hasLength(2));
    });
  });

  test('a failed send does not count', () {
    within((FakeAsync async, ProviderContainer container) {
      server.status = 403;
      for (int sent = 0; sent <= kSoundSendBurst; sent++) {
        expect(sendNow(async, container), isA<DioException>());
      }
      expect(server.requests, hasLength(kSoundSendBurst + 1));
      expect(container.read(soundSendTokensProvider), isEmpty);
    });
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
