import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/push_provider_guard.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/push/account/other_accounts_registration.dart';
import 'package:fluxer_app/core/push/notification/permission.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_provider.dart';
import 'package:fluxer_app/core/push/services/apple_push_service.dart';
import 'package:fluxer_app/core/push/web_push/web_push_key_store.dart';
import 'package:fluxer_app/core/push/web_push/web_push_registration.dart';
import 'package:fluxer_app/core/push/web_push/web_push_relay.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voip_mobile_device_registration.g.dart';

@Riverpod(keepAlive: true)
class ApnsVoipMobileDeviceRegistration
    extends _$ApnsVoipMobileDeviceRegistration {
  static const int _tokenPollAttempts = 30;
  static const Duration _tokenPollDelay = Duration(milliseconds: 200);
  String? _lastRegisteredUserId;
  bool _apnsSandbox = kDebugMode;
  String? _lastRegisteredRelayUrl;
  String? _lastRegisteredPublicKey;
  String? _unregisteredWithoutConsentKey;
  bool _syncInFlight = false;
  bool _syncQueued = false;
  final WebPushKeyStore _keyStore = WebPushKeyStore(
    keyPrefix: kWebPushVoipKeysPrefix,
  );

  @override
  int build() {
    if (!PushProviderGuard.isApple) {
      return 0;
    }
    ref
      ..listen<String?>(fluxerAuthTokenProvider, (_, _) {
        unawaited(sync());
      })
      ..listen<bool>(authStateProvider, (_, _) {
        unawaited(sync());
      })
      ..listen<String?>(currentUserIdProvider, (
        String? previous,
        String? next,
      ) {
        if (previous != next) {
          unawaited(sync());
        }
      })
      ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
        if (next && previous == false) {
          unawaited(sync());
        }
      })
      ..listen<bool>(pushRelayConsentProvider, (bool? previous, bool next) {
        if (next && previous == false) {
          OtherAccountsPushRegistration.forget();
          unawaited(sync());
        }
      });
    SchedulerBinding.instance.addPostFrameCallback((_) {
      unawaited(sync());
    });
    return 0;
  }

  RegisterMobileDeviceRequestProviderEnvironmentProviderEnvironment
  get _registerProviderEnvironment {
    return _apnsSandbox
        ? RegisterMobileDeviceRequestProviderEnvironmentProviderEnvironment
              .development
        : RegisterMobileDeviceRequestProviderEnvironmentProviderEnvironment
              .production;
  }

  String get _environmentName => _apnsSandbox ? 'development' : 'production';

  UnregisterMobileDeviceRequestProviderEnvironmentProviderEnvironment
  get _unregisterProviderEnvironment {
    return _apnsSandbox
        ? UnregisterMobileDeviceRequestProviderEnvironmentProviderEnvironment
              .development
        : UnregisterMobileDeviceRequestProviderEnvironmentProviderEnvironment
              .production;
  }

  bool get _shouldRunOnThisPlatform {
    if (!Platform.isIOS || !PushProviderGuard.isApple) {
      return false;
    }
    return true;
  }

  Future<void> sync() async {
    if (!_shouldRunOnThisPlatform) {
      return;
    }
    if (_syncInFlight) {
      _syncQueued = true;
      return;
    }
    _syncInFlight = true;
    try {
      while (true) {
        _syncQueued = false;
        await _syncImpl();
        if (!_syncQueued) {
          break;
        }
      }
    } finally {
      _syncInFlight = false;
      if (_syncQueued) {
        _syncQueued = false;
        unawaited(sync());
      }
    }
  }

  Future<void> _syncImpl() async {
    final String? bearer = ref.read(fluxerAuthTokenProvider);
    if (bearer == null || bearer.isEmpty || !ref.read(authStateProvider)) {
      return;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null || userId.isEmpty) {
      return;
    }
    String? hex;
    for (var attempt = 0; attempt < _tokenPollAttempts; attempt++) {
      hex = await FlutterCallkitIncoming.getDevicePushTokenVoIP();
      if (hex != null && hex.isNotEmpty) {
        break;
      }
      await Future<void>.delayed(_tokenPollDelay);
    }
    if (hex == null || hex.isEmpty) {
      talker.warning(
        '[ApnsVoipMobileDeviceRegistration] no PushKit token after polling',
      );
      return;
    }
    _apnsSandbox = await ApplePushService.apnsUsesSandbox();
    final String environmentName = _environmentName;
    final String relayUrl = apnsVoipRelayUrl(
      appId: AppBuildConfig.mobilePushAppId,
      environment: environmentName,
      deviceTokenHex: hex,
    );
    if (!await ensurePushRelayConsent(
      ref,
      relayUrl,
      userId: userId,
      allowPrompt: await isPushNotificationPermissionGranted(),
    )) {
      talker.warning(
        '[ApnsVoipMobileDeviceRegistration] push relay consent not granted',
      );
      await _unregisterWithoutConsent(userId: userId, relayUrl: relayUrl);
      return;
    }
    final WebPushAccountKeys keys = await _keyStore.ensureKeys(userId);
    if (shouldSkipWebPushRegistration(
      currentUserId: userId,
      relayUrl: relayUrl,
      publicKey: keys.publicKey,
      lastRegisteredUserId: _lastRegisteredUserId,
      lastRegisteredRelayUrl: _lastRegisteredRelayUrl,
      lastRegisteredPublicKey: _lastRegisteredPublicKey,
    )) {
      await _registerOtherAccounts(userId, relayUrl);
      return;
    }
    try {
      await ref
          .read(fluxerClientProvider)
          .users
          .registerMobilePushDevice(
            body: RegisterMobileDeviceRequest(
              platform: RegisterMobileDeviceRequestPlatformPlatform.iosApnsVoip,
              token: relayUrl,
              userAgent: ref.read(fluxerClientPropertiesProvider).userAgent,
              appId: AppBuildConfig.mobilePushAppId,
              providerEnvironment: _registerProviderEnvironment,
              encryptionKey: keys.publicKey,
              authSecret: keys.authSecret,
            ),
          );
      _lastRegisteredUserId = userId;
      _lastRegisteredRelayUrl = relayUrl;
      _lastRegisteredPublicKey = keys.publicKey;
      talker.info('[ApnsVoipMobileDeviceRegistration] registered user $userId');
      await _registerOtherAccounts(userId, relayUrl);
    } on DioException catch (e, st) {
      talker.handle(
        e,
        st,
        '[ApnsVoipMobileDeviceRegistration] register failed',
      );
    }
  }

  Future<void> _registerOtherAccounts(
    String activeUserId,
    String relayUrl,
  ) async => await OtherAccountsPushRegistration(ref, _keyStore).register(
    activeUserId: activeUserId,
    relayUrl: relayUrl,
    platform: RegisterMobileDeviceRequestPlatformPlatform.iosApnsVoip,
    providerEnvironment: _registerProviderEnvironment,
    allowPrompt: await isPushNotificationPermissionGranted(),
  );

  Future<void> unregisterCurrentToken() async {
    if (!_shouldRunOnThisPlatform) {
      return;
    }
    _apnsSandbox = await ApplePushService.apnsUsesSandbox();
    final String? bearer = ref.read(fluxerAuthTokenProvider);
    if (bearer == null || bearer.isEmpty) {
      return;
    }
    final String? hex = await FlutterCallkitIncoming.getDevicePushTokenVoIP();
    final String relayUrl =
        _lastRegisteredRelayUrl ??
        (hex == null || hex.isEmpty
            ? ''
            : apnsVoipRelayUrl(
                appId: AppBuildConfig.mobilePushAppId,
                environment: _environmentName,
                deviceTokenHex: hex,
              ));
    if (relayUrl.isEmpty) {
      return;
    }
    try {
      await _unregisterToken(relayUrl);
      _lastRegisteredUserId = null;
      _lastRegisteredRelayUrl = null;
      _lastRegisteredPublicKey = null;
    } on DioException catch (e, st) {
      talker.handle(
        e,
        st,
        '[ApnsVoipMobileDeviceRegistration] unregister failed',
      );
    }
  }

  Future<void> _unregisterWithoutConsent({
    required String userId,
    required String relayUrl,
  }) async {
    final String key = '$userId|$relayUrl';
    if (_unregisteredWithoutConsentKey == key) {
      return;
    }
    try {
      await _unregisterToken(relayUrl);
      _unregisteredWithoutConsentKey = key;
      _lastRegisteredUserId = null;
      _lastRegisteredRelayUrl = null;
      _lastRegisteredPublicKey = null;
    } on DioException catch (e, st) {
      talker.handle(
        e,
        st,
        '[ApnsVoipMobileDeviceRegistration] unregister failed',
      );
    }
  }

  Future<void> _unregisterToken(String relayUrl) {
    return ref
        .read(fluxerClientProvider)
        .users
        .unregisterMobilePushDevice(
          body: UnregisterMobileDeviceRequest(
            platform: UnregisterMobileDeviceRequestPlatformPlatform.iosApnsVoip,
            token: relayUrl,
            appId: AppBuildConfig.mobilePushAppId,
            providerEnvironment: _unregisterProviderEnvironment,
          ),
        );
  }
}
