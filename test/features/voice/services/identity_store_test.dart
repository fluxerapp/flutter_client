import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/features/voice/services/identity_store.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/open_test_device_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DeviceDatabase device;
  late LocalSettingsStore settings;
  late IdentityStore store;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    FlutterSecureStorage.setMockInitialValues(<String, String>{});
    device = openTestDeviceDatabase();
    settings = LocalSettingsStore(() => device);
    addTearDown(settings.dispose);
    await settings.load();
    store = IdentityStore(settings);
  });

  test('keeps one key for as long as the sign-in lasts', () async {
    final EngineSavedIdentity first = await store.loadOrCreate(
      '3',
      sessionId: 'one',
    );
    final EngineSavedIdentity again = await IdentityStore(
      settings,
    ).loadOrCreate('3', sessionId: 'one');
    expect(isIdentityKey(first.privateKey), isTrue);
    expect(again.privateKey, first.privateKey);
    final EngineSavedIdentity next = await store.loadOrCreate(
      '3',
      sessionId: 'two',
    );
    expect(next.privateKey, isNot(first.privateKey));
    expect(next.sessionId, 'two');
  });

  test('accounts have their own keys', () async {
    final EngineSavedIdentity mine = await store.loadOrCreate(
      '3',
      sessionId: 'one',
    );
    final EngineSavedIdentity other = await store.loadOrCreate(
      '4',
      sessionId: 'one',
    );
    expect(other.privateKey, isNot(mine.privateKey));
  });

  for (final String broken in <String>[
    'not json',
    '{"session_id":"one","private_key":"AAAA"}',
    '{"session_id":"one"}',
  ]) {
    test('replaces a broken key: $broken', () async {
      FlutterSecureStorage.setMockInitialValues(<String, String>{
        'voice_identity_3': broken,
      });
      final EngineSavedIdentity identity = await store.loadOrCreate(
        '3',
        sessionId: 'one',
      );
      expect(isIdentityKey(identity.privateKey), isTrue);
    });
  }

  test('verified people are still there after a restart', () async {
    await store.saveVerified('3', userId: '10', fingerprint: 'a');
    await store.saveVerified('3', userId: '10', fingerprint: 'a');
    await store.saveVerified('3', userId: '11', fingerprint: 'b');
    final LocalSettingsStore restarted = LocalSettingsStore(() => device);
    addTearDown(restarted.dispose);
    await restarted.load();
    expect(IdentityStore(restarted).verifiedKeys('3'), <String, List<String>>{
      '10': <String>['a'],
      '11': <String>['b'],
    });
    expect(store.verifiedKeys('4'), isEmpty);
  });

  test('remembers the latest 16 keys of a person', () async {
    for (int index = 0; index < 18; index++) {
      await store.saveVerified('3', userId: '10', fingerprint: '$index');
    }
    final List<String> keys = store.verifiedKeys('3')['10']!;
    expect(keys, hasLength(16));
    expect(keys.first, '2');
    expect(keys.last, '17');
  });

  test('says so when a verification could not be saved', () async {
    final LocalSettingsStore closed = LocalSettingsStore(() => device);
    addTearDown(closed.dispose);
    await expectLater(
      IdentityStore(closed).saveVerified('3', userId: '10', fingerprint: 'a'),
      throwsA(isA<IdentityStoreException>()),
    );
  });

  test('signing out removes the key and the verified people', () async {
    final EngineSavedIdentity before = await store.loadOrCreate(
      '3',
      sessionId: 'one',
    );
    await store.saveVerified('3', userId: '10', fingerprint: 'a');
    await store.forget('3');
    expect(store.verifiedKeys('3'), isEmpty);
    final EngineSavedIdentity after = await store.loadOrCreate(
      '3',
      sessionId: 'one',
    );
    expect(after.privateKey, isNot(before.privateKey));
  });

  test('a fingerprint is the hash of the key', () {
    final String key = base64.encode(utf8.encode('abc'));
    expect(
      IdentityStore.fingerprint(key),
      'ungWv48Bz+pBQUDeXa4iI7ADYaOWF3qctBD/YfIAFa0=',
    );
  });
}
