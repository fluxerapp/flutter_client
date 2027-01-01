import 'dart:async';

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/current_auth_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/identity_store_provider.dart';
import 'package:fluxer_app/features/voice/providers/verified_people_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class SavedIdentity {
  SavedIdentity(this._ref);

  static const Duration _kLoadTimeout = Duration(seconds: 3);
  static const String _kDataPrefix = 'data:application/octet-stream;base64,';

  final Ref _ref;
  String? _published;

  bool get _isEnabled =>
      _ref.read(deviceFlagProvider(LocalSettingKeys.voiceSavedIdentity));

  Future<EngineSavedIdentity?> load() async {
    final String? sessionId = _ref.read(staticClientSessionIdProvider);
    if (!_isEnabled || sessionId == null) {
      return null;
    }
    try {
      return await _ref
          .read(identityStoreProvider)
          .loadOrCreate(readAccountUserId(_ref), sessionId: sessionId)
          .timeout(_kLoadTimeout);
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Voice] Could not load the saved identity',
        error,
        stackTrace,
      );
      return null;
    }
  }

  Future<void> publish(
    EngineIdentity identity, {
    required String connectionId,
  }) async {
    final String? signature = identity.signature;
    if (signature == null && !_isEnabled) {
      return;
    }
    final bool isSaved =
        signature != null && await _upload(identity.publicKey, signature);
    if (_ref.mounted) {
      _ref
          .read(unsavedIdentityProvider.notifier)
          .report(connectionId, isSaved: isSaved);
    }
  }

  Future<bool> _upload(String publicKey, String signature) async {
    if (_published == publicKey) {
      return true;
    }
    try {
      await _ref
          .read(fluxerClientProvider)
          .voice
          .publishVoicePublicKey(
            body: VoiceDavePublicKeyUploadRequest(
              keyVersion: kEngineIdentityKeyVersion,
              publicKey: '$_kDataPrefix$publicKey',
              signature: '$_kDataPrefix$signature',
            ),
          );
      _published = publicKey;
      return true;
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Voice] Could not publish the saved identity',
        error,
        stackTrace,
      );
      return false;
    }
  }
}
