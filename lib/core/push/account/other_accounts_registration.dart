import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/endpoint_normalizer.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/account/account_client.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_provider.dart';
import 'package:fluxer_app/core/push/web_push/web_push_key_store.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_dart/export.dart';

class OtherAccountsPushRegistration {
  const OtherAccountsPushRegistration(this._ref, this._keyStore);

  static final Set<(String, String)> _registered = <(String, String)>{};

  static void forget() => _registered.clear();

  final Ref _ref;
  final WebPushKeyStore _keyStore;

  Future<void> register({
    required String activeUserId,
    required String relayUrl,
    required RegisterMobileDeviceRequestPlatformPlatform platform,
    RegisterMobileDeviceRequestProviderEnvironmentProviderEnvironment?
    providerEnvironment,
    bool allowPrompt = true,
  }) async {
    try {
      final List<AccountRow> accounts = await _ref
          .read(deviceDatabaseProvider)
          .accountDao
          .getAccounts();
      for (final AccountRow account in accounts) {
        final (String, String) key = (relayUrl, account.userId);
        if (account.isValid &&
            account.userId != activeUserId &&
            !_registered.contains(key) &&
            await _registerAccount(
              userId: account.userId,
              relayUrl: relayUrl,
              platform: platform,
              providerEnvironment: providerEnvironment,
              allowPrompt: allowPrompt,
            )) {
          _registered.add(key);
        }
      }
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Push] Could not register the other accounts',
        error,
        stackTrace,
      );
    }
  }

  Future<bool> _registerAccount({
    required String userId,
    required String relayUrl,
    required RegisterMobileDeviceRequestPlatformPlatform platform,
    required RegisterMobileDeviceRequestProviderEnvironmentProviderEnvironment?
    providerEnvironment,
    required bool allowPrompt,
  }) async {
    final WebPushAccountKeys? keys = await _keyStore.read(userId);
    final AuthTokenStorage storage = _ref.read(authTokenStorageProvider);
    final String? token = await storage.readToken(userId);
    final String? apiBaseUrl = await storage.readApiBaseUrl(userId);
    if (keys == null ||
        keys.privateKey == null ||
        token == null ||
        token.isEmpty ||
        apiBaseUrl == null ||
        apiBaseUrl.isEmpty) {
      return true;
    }
    if (!await ensurePushRelayConsent(
      _ref,
      relayUrl,
      userId: userId,
      allowPrompt: allowPrompt,
      isOfficialInstance: const InstanceEndpointNormalizer()
          .isOfficialInstanceInput(apiBaseUrl),
    )) {
      return true;
    }
    final Dio dio = createPushAccountDio(
      _ref,
      token: token,
      apiBaseUrl: apiBaseUrl,
    );
    try {
      await UsersApi(dio, baseUrl: apiBaseUrl).registerMobilePushDevice(
        body: RegisterMobileDeviceRequest(
          platform: platform,
          token: relayUrl,
          userAgent: _ref.read(fluxerClientPropertiesProvider).userAgent,
          appId: AppBuildConfig.mobilePushAppId,
          providerEnvironment: providerEnvironment,
          encryptionKey: keys.publicKey,
          authSecret: keys.authSecret,
        ),
      );
      return true;
    } on DioException catch (error, stackTrace) {
      talker.warning(
        '[Push] Could not register an inactive account',
        error,
        stackTrace,
      );
      return error.response?.statusCode == 401;
    } finally {
      dio.close();
    }
  }
}
