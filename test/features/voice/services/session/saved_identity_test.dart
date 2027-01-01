import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/providers/current_auth_session_provider.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/verification_code_provider.dart';
import 'package:fluxer_app/features/voice/providers/verified_people_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/open_test_device_database.dart';
import '../../../../helpers/test_l10n.dart';

class _Gateway extends Fake implements GatewayConnection {
  @override
  String? get sessionId => 'session';

  @override
  GatewayState get state => GatewayState.connected;

  @override
  Stream<GatewayState> get stateChanges => const Stream<GatewayState>.empty();

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) => true;
}

class _Sfx extends Fake implements FluxerSFX {
  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0,
    bool ignoreRingerPolicy = false,
  }) async {}
}

class _VoiceApi extends Fake implements VoiceApi {
  final List<VoiceDavePublicKeyUploadRequest> published =
      <VoiceDavePublicKeyUploadRequest>[];
  bool fails = false;

  @override
  Future<void> publishVoicePublicKey({
    required VoiceDavePublicKeyUploadRequest body,
  }) async {
    if (fails) {
      throw StateError('offline');
    }
    published.add(body);
  }
}

class _Client extends Fake implements FluxerClient {
  _Client(this.voice);

  @override
  final VoiceApi voice;
}

final String _ownKey = base64.encode(<int>[1]);
final String _theirKey = base64.encode(<int>[2]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeBackend backend;
  late _VoiceApi api;
  late ProviderContainer container;

  Future<void> open({required bool enabled}) async {
    SharedPreferences.setMockInitialValues(const <String, Object>{});
    FlutterSecureStorage.setMockInitialValues(<String, String>{});
    backend = FakeBackend();
    api = _VoiceApi();
    final EngineClient client = EngineClient(backend, FakeHost());
    container = ProviderContainer(
      overrides: [
        gatewayConnectionProvider.overrideWithValue(_Gateway()),
        fluxerSfxProvider.overrideWithValue(_Sfx()),
        appLocalizationsProvider.overrideWithValue(testL10n),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
        fluxerClientProvider.overrideWithValue(_Client(api)),
        engineClientProvider.overrideWith(
          (_) => Future<EngineClient?>.value(client),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set('3');
    container.read(staticClientSessionIdProvider.notifier).update('device');
    await container.read(localSettingsStoreProvider).load();
    container
        .read(deviceFlagProvider(LocalSettingKeys.voiceSavedIdentity).notifier)
        .set(value: enabled);
  }

  Future<void> join({String connectionId = 'self'}) async {
    final VoiceSession session = container.read(voiceSessionProvider.notifier);
    await session.connectToVoiceChannel(guildId: '1', channelId: '2');
    session.handleVoiceServerFluxerUpdate(
      VoiceServerFluxerUpdateEvent(
        token: 'token-$connectionId',
        endpoint: 'wss://voice.example.com',
        connectionId: connectionId,
        guildId: '1',
        channelId: '2',
      ),
    );
    await pumpEventQueue();
  }

  Future<void> emit(String type, Map<String, Object?> body) async {
    backend.emit(type, <String, Object?>{
      'connection': backend.sent('connect').length,
      ...body,
    });
    await pumpEventQueue();
  }

  Future<void> meet({String? signature = 'signed'}) async {
    await emit('local_identity', <String, Object?>{
      'public_key': _ownKey,
      'signature': signature,
    });
    await emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
    });
    await emit('peer_identity', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
      'public_key': _theirKey,
    });
  }

  PersonPrivacy? person() => container.read(callPrivacyProvider)?.person('10');

  Future<void> verify() => container
      .read(verifiedPeopleProvider.notifier)
      .verify(userId: '10', publicKey: _theirKey);

  test('a call has its own identity unless one is saved', () async {
    await open(enabled: false);
    await join();
    expect(backend.sent('connect').single, isNot(contains('identity')));
    await meet(signature: null);
    expect(api.published, isEmpty);
    expect(container.read(callPrivacyProvider)?.onlyThisCall, isFalse);
  });

  test('a saved identity joins every call and is published once', () async {
    await open(enabled: true);
    await join();
    await meet();
    await join(connectionId: 'again');
    await meet();
    final List<Object?> identities = <Object?>[
      for (final Map<String, Object?> connect in backend.sent('connect'))
        connect['identity'],
    ];
    expect(identities, hasLength(2));
    expect(identities.first, isNotNull);
    expect(identities.last, identities.first);
    final VoiceDavePublicKeyUploadRequest body = api.published.single;
    expect(body.keyVersion, 2);
    expect(body.publicKey, 'data:application/octet-stream;base64,$_ownKey');
    expect(body.signature, 'data:application/octet-stream;base64,signed');
    expect(container.read(callPrivacyProvider)?.onlyThisCall, isFalse);
  });

  test('says when the identity only holds for this call', () async {
    await open(enabled: true);
    api.fails = true;
    await join();
    await meet();
    expect(container.read(callPrivacyProvider)?.onlyThisCall, isTrue);
  });

  test('verified people stay verified with a saved identity', () async {
    await open(enabled: true);
    await join();
    await meet();
    expect(person()?.isVerified, isFalse);
    await verify();
    expect(person()?.isVerified, isTrue);
    await emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'laptop',
    });
    await emit('peer_identity', <String, Object?>{
      'user_id': '10',
      'session_id': 'laptop',
      'public_key': _theirKey,
    });
    expect(
      container
          .read(callPrivacyProvider)
          ?.people
          .map((PersonPrivacy person) => person.isVerified),
      <bool>[true, true],
    );
    await join(connectionId: 'again');
    await meet();
    expect(person()?.isVerified, isTrue);
  });

  test('without a saved identity people are verified for one call', () async {
    await open(enabled: false);
    await join();
    await meet(signature: null);
    await verify();
    expect(person()?.isVerified, isTrue);
    await join(connectionId: 'again');
    await meet(signature: null);
    expect(person()?.isVerified, isFalse);
  });

  test('a person with a new key has to be verified again', () async {
    await open(enabled: true);
    await join();
    await meet();
    await verify();
    await emit('peer_identity', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
      'public_key': base64.encode(<int>[9]),
    });
    expect(person()?.isVerified, isFalse);
  });

  test('the code is only worked out when it is shown', () async {
    await open(enabled: false);
    await join();
    await meet(signature: null);
    expect(backend.sent('compare_identities'), isEmpty);
    final provider = verificationCodeProvider(
      userId: '10',
      connectionId: 'phone',
    );
    container.listen(provider, (_, _) {});
    await pumpEventQueue();
    await emit('verification_code', <String, Object?>{
      'request': backend.sent('compare_identities').single['request'],
      'code': '12345',
    });
    expect(container.read(provider).value, '12345');
    await emit('peer_identity', <String, Object?>{
      'user_id': '10',
      'session_id': 'phone',
      'public_key': base64.encode(<int>[9]),
    });
    expect(backend.sent('compare_identities'), hasLength(2));
  });
}
