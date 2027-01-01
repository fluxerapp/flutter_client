import 'dart:convert';

import 'package:cryptography/dart.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/platform/fluxer_secure_storage.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/verified_people.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

const String _kIdentityKeyPrefix = 'voice_identity_';
const int _kVerifiedKeysMax = 16;

class IdentityStoreException implements Exception {
  const IdentityStoreException();
}

class IdentityStore {
  IdentityStore(this._settings, {FlutterSecureStorage? storage})
    : _storage = storage ?? createFluxerSecureStorage();

  final LocalSettingsStore _settings;
  final FlutterSecureStorage _storage;

  static String fingerprint(String publicKey) => base64.encode(
    const DartSha256().hashSync(base64.decode(publicKey)).bytes,
  );

  Future<EngineSavedIdentity> loadOrCreate(
    String accountId, {
    required String sessionId,
  }) async {
    final String key = '$_kIdentityKeyPrefix$accountId';
    final String? stored = await runFluxerSecureStorage(
      () => _storage.read(key: key),
    );
    if (_parse(stored, sessionId) case final EngineSavedIdentity identity) {
      return identity;
    }
    final EngineSavedIdentity created = EngineSavedIdentity(
      privateKey: createIdentityKey(),
      sessionId: sessionId,
    );
    await runFluxerSecureStorage(
      () => _storage.write(
        key: key,
        value: jsonEncode(<String, String>{
          'session_id': created.sessionId,
          'private_key': created.privateKey,
        }),
      ),
    );
    return created;
  }

  static EngineSavedIdentity? _parse(String? stored, String sessionId) {
    if (stored == null) {
      return null;
    }
    try {
      return switch (jsonDecode(stored)) {
        {'session_id': final String owner, 'private_key': final String key}
            when owner == sessionId && isIdentityKey(key) =>
          EngineSavedIdentity(privateKey: key, sessionId: owner),
        _ => null,
      };
    } on FormatException {
      return null;
    }
  }

  VerifiedKeys verifiedKeys(String accountId) => <String, List<String>>{
    for (final MapEntry<String, Object?> entry
        in _settings
            .readAccount(
              LocalSettingKeys.voiceVerifiedPeople,
              userId: accountId,
            )
            .entries)
      if (entry.value case final List<Object?> keys)
        entry.key: keys.whereType<String>().toList(),
  };

  Future<void> saveVerified(
    String accountId, {
    required String userId,
    required String fingerprint,
  }) async {
    final VerifiedKeys keys = verifiedKeys(accountId);
    final List<String> known = keys[userId] ?? const <String>[];
    if (!known.contains(fingerprint)) {
      final int surplus = known.length + 1 - _kVerifiedKeysMax;
      _settings.writeAccount<LocalSettingJson>(
        LocalSettingKeys.voiceVerifiedPeople,
        <String, Object?>{
          ...keys,
          userId: <String>[
            ...known.skip(surplus > 0 ? surplus : 0),
            fingerprint,
          ],
        },
        userId: accountId,
      );
    }
    await _settings.flush();
    if (_settings.hasUnsavedChanges) {
      throw const IdentityStoreException();
    }
  }

  Future<void> forget(String accountId) async {
    _settings.removeAccount(
      LocalSettingKeys.voiceVerifiedPeople,
      userId: accountId,
    );
    try {
      await runFluxerSecureStorage(
        () => _storage.delete(key: '$_kIdentityKeyPrefix$accountId'),
      );
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Voice] Could not delete a saved identity',
        error,
        stackTrace,
      );
    }
  }
}
