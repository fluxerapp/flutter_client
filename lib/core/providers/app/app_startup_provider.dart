import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/api/service_unavailable.dart';
import 'package:fluxer_app/core/build/push_provider_guard.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_binding.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/gateway/gateway_presence_coordinator.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/observability/fluxer_observability.dart';
import 'package:fluxer_app/core/permissions/route_warmup_listener_provider.dart';
import 'package:fluxer_app/core/platform/handoff/handoff_target_binding.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/premium/premium_state_sync_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/app/shell_cache.dart';
import 'package:fluxer_app/core/providers/app/startup_gateway_fallback_provider.dart';
import 'package:fluxer_app/core/providers/app_runtime_info_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/instance/startup_session_expiry.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/fcm/fcm_mobile_device_registration.dart';
import 'package:fluxer_app/core/push/fcm/fcm_notification_tap_binding.dart';
import 'package:fluxer_app/core/push/notification/launch_account.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/push/notification/tap_handler.dart';
import 'package:fluxer_app/core/push/services/firebase_messaging_push_service.dart';
import 'package:fluxer_app/core/push/tray/background_listener_provider.dart';
import 'package:fluxer_app/core/push/unified_push/unified_push_mobile_device_registration.dart';
import 'package:fluxer_app/core/quick_actions/pending_home_quick_action_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_gateway_listener_provider.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_gateway_recovery_listener_provider.dart';
import 'package:fluxer_app/features/chat/providers/chat_wallpaper_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_sync_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/guilds/providers/guild_availability_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_sync_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/notifications/providers/in_app_binding.dart';
import 'package:fluxer_app/features/profile/providers/status_expiry_scheduler.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/default_apps_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/providers/service_status/service_status_maintenance_provider.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_p2p_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_callkit_coordinator.dart';
import 'package:fluxer_app/features/voice/services/voice_system_pip_coordinator.dart';
import 'package:fluxer_app/features/voice/services/voice_wakelock_coordinator.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/riverpod.dart' show ProviderSubscription;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_startup_provider.g.dart';

@Riverpod(keepAlive: true)
void authenticatedSessionBindings(Ref ref) {
  ref
    ..read(gatewayConnectBindingProvider)
    ..read(gatewayEventListenerProvider)
    ..read(gatewayStateListenerProvider)
    ..read(gatewayForegroundListenerProvider)
    ..read(gatewayReconnectBannerListenerProvider)
    ..read(connectivityListenerProvider)
    ..read(gatewayEphemeralStateRecoveryListenerProvider)
    ..read(experimentsProvider)
    ..read(voiceP2pConsentRetryProvider)
    ..read(ackBatcherGatewayListenerProvider)
    ..read(channelListGatewayRecoveryListenerProvider)
    ..read(routeWarmupListenerProvider)
    ..read(handoffTargetBindingProvider)
    ..read(pushTrayBackgroundListenerProvider)
    ..read(fluxerSfxIncomingRingBindingProvider)
    ..read(fluxerMessageSfxBindingProvider)
    ..read(desktopMessageNotificationBindingProvider)
    ..read(inAppBindingProvider)
    ..read(fluxerTtsBindingProvider)
    ..read(voiceCallKitCoordinatorProvider)
    ..read(voiceWakelockCoordinatorProvider)
    ..read(voiceSystemPipCoordinatorProvider)
    ..read(gatewayPresenceCoordinatorProvider)
    ..read(guildListSyncProvider)
    ..read(slowmodeSyncProvider)
    ..read(statusExpiryBindingProvider)
    ..read(premiumStateSyncBindingProvider);
}

bool _isApiUnreachable(DioException error) =>
    isHttpServiceUnavailable(error) ||
    isTransientConnectionError(error) ||
    error.type == DioExceptionType.receiveTimeout;

@Riverpod(keepAlive: true)
class AppStartup extends _$AppStartup {
  ProviderSubscription<bool>? _sessionCheckRetry;

  @override
  Future<void> build() async {
    _sessionCheckRetry = null;
    if (PushProviderGuard.isFirebaseMessaging && Platform.isAndroid) {
      ref.read(fcmNotificationTapBindingProvider);
    }
    debugPrint('[AppStartup] Starting…');
    await _restoreOrThrow();
    if (!ref.mounted) {
      return;
    }
    debugPrint('[AppStartup] Completed');
  }

  Future<void> retry() async {
    _sessionCheckRetry?.close();
    _sessionCheckRetry = null;
    _invalidateGatewayBindings();
    state = const AsyncLoading<void>();
    state = await AsyncValue.guard<void>(_restoreOrThrow);
  }

  Future<void> _restoreOrThrow() async {
    try {
      await _validateAndRestore();
    } catch (e, st) {
      talker.error('[AppStartup] Startup failed', e, st);
      rethrow;
    }
  }

  void _invalidateGatewayBindings() {
    ref.read(gatewayReadyProvider.notifier).reset();
    ref.read(gatewayConnectionFailedProvider.notifier).reset();
    ref.read(guildAvailabilityProvider.notifier).clear();
    ref
      ..invalidate(authenticatedSessionBindingsProvider)
      ..invalidate(gatewayConnectBindingProvider)
      ..invalidate(gatewayEventListenerProvider)
      ..invalidate(gatewayStateListenerProvider)
      ..invalidate(gatewayForegroundListenerProvider)
      ..invalidate(gatewayReconnectBannerListenerProvider)
      ..invalidate(gatewayReconnectBannerProvider)
      ..invalidate(gatewayConnectionProvider)
      ..invalidate(startupGatewayFallbackProvider);
  }

  Future<void> _leaveBoundAccount(FluxerDatabase database) async {
    if (ref.read(voiceSessionProvider.exists) &&
        ref.read(voiceSessionProvider).isInVoice) {
      await ref.read(voiceSessionProvider.notifier).leaveVoice(endCall: false);
    }
    _invalidateGatewayBindings();
    ref.read(syncedPreferencesStoreProvider).reset();
    ref.read(slowmodeTrackerProvider.notifier).reset();
    await database.clearAccountData();
    ref.read(identifyInitialGuildIdProvider.notifier).set(null);
  }

  void _attachAuthenticatedBindings() {
    ref.read(authenticatedSessionBindingsProvider);
  }

  Future<void> _warmLaunchNavigationPlugins() async {
    if (PushProviderGuard.isFirebaseMessaging && Platform.isAndroid) {
      ref.read(pendingPushNotificationPathProvider);
      await LocalPushNotifications().ensureInitialized(
        onNotificationTap: ref
            .read(pushNotificationTapHandlerProvider.notifier)
            .handlePayloadJson,
      );
      await FirebaseMessagingPushService.bootstrapAfterAuth();
      await awaitInFlightFcmTapHandlers();
    }
  }

  Future<void> _flushLaunchNavigation() async {
    ref.read(deepLinkHandlerProvider.notifier).processPendingDeepLink();
    ref.read(pendingHomeQuickActionProvider.notifier).flushIfReady();
  }

  Future<UserPrivateResponse> _fetchCurrentUser({required bool retry}) async {
    final Response<Map<String, Object?>> response = await ref
        .read(fluxerDioProvider)
        .get<Map<String, Object?>>(
          '/users/@me',
          options: Options(extra: <String, Object>{kNoRetryKey: !retry}),
        );
    return UserPrivateResponse.fromJson(response.data!);
  }

  Future<UserPrivateResponse?> _currentUserUnlessCachedShell({
    required bool hasCache,
  }) async {
    final Completer<UserPrivateResponse?> cachedShell =
        Completer<UserPrivateResponse?>();
    final ProviderSubscription<StartupGatewayFallback> subscription = ref
        .listen<StartupGatewayFallback>(startupGatewayFallbackProvider, (
          StartupGatewayFallback? previous,
          StartupGatewayFallback next,
        ) {
          if (next == StartupGatewayFallback.cachedShell &&
              !cachedShell.isCompleted) {
            cachedShell.complete(null);
          }
        });
    try {
      return await Future.any<UserPrivateResponse?>(
        <Future<UserPrivateResponse?>>[
          _fetchCurrentUser(retry: !hasCache),
          cachedShell.future,
        ],
      );
    } finally {
      subscription.close();
    }
  }

  Future<bool> _persistValidatedUser(
    FluxerDatabase database,
    String userId,
    UserPrivateResponse user,
  ) async {
    final active = await database.authSessionDao.getActiveSession();
    if (!ref.mounted || active?.userId != userId) {
      return false;
    }
    await database.authSessionDao.updateUserData(
      userId: userId,
      username: user.username,
      globalName: user.globalName,
      discriminator: user.discriminator,
      avatar: user.avatar,
      email: user.email,
    );
    if (!ref.mounted) {
      return false;
    }
    ref
        .read(currentUserEntitlementsProvider(readAccountUserId(ref)).notifier)
        .applyUserProfile(user);
    ref
        .read(currentUserPremiumTypeProvider(readAccountUserId(ref)).notifier)
        .set(user.premiumType?.json ?? 0);
    unawaited(refreshPremiumState(ref));
    return true;
  }

  void _applyValidatedProfile(UserPrivateResponse user) {
    ref.read(userSettingsViewModelProvider.notifier).applyStartupProfile(user);
    ref
        .read(currentUserPrivateReadProvider(readAccountUserId(ref)).notifier)
        .apply(user);
  }

  bool _isCurrentAccount(String userId) =>
      ref.mounted && ref.read(currentUserIdProvider) == userId;

  Future<void> _validateSessionInBackground(
    FluxerDatabase database,
    String userId, {
    bool retryWhenLive = true,
  }) async {
    try {
      final UserPrivateResponse user = await _fetchCurrentUser(retry: true);
      if (!_isCurrentAccount(userId) ||
          !await _persistValidatedUser(database, userId, user) ||
          !_isCurrentAccount(userId)) {
        return;
      }
      _applyValidatedProfile(user);
    } on DioException catch (e) {
      if (!_isCurrentAccount(userId)) {
        return;
      }
      if (e.response?.statusCode == 401) {
        await _expireCachedSession(userId, e);
        return;
      }
      talker.warning('[AppStartup] Background session check failed', e);
      if (_isApiUnreachable(e)) {
        ref.read(startupGatewayFallbackProvider.notifier).apiUnreachable();
      }
      if (retryWhenLive) {
        _retrySessionCheckWhenLive(database, userId);
      }
    } on Object catch (e, st) {
      if (!_isCurrentAccount(userId)) {
        return;
      }
      talker.error('[AppStartup] Background session check failed', e, st);
      if (retryWhenLive) {
        _retrySessionCheckWhenLive(database, userId);
      }
    }
  }

  void _retrySessionCheckWhenLive(FluxerDatabase database, String userId) {
    _sessionCheckRetry?.close();
    _sessionCheckRetry = null;
    if (ref.read(gatewayReadyProvider)) {
      unawaited(
        _validateSessionInBackground(database, userId, retryWhenLive: false),
      );
      return;
    }
    _sessionCheckRetry = ref.listen<bool>(gatewayReadyProvider, (
      bool? previous,
      bool ready,
    ) {
      if (!ready) {
        return;
      }
      _sessionCheckRetry?.close();
      _sessionCheckRetry = null;
      unawaited(
        _validateSessionInBackground(database, userId, retryWhenLive: false),
      );
    });
  }

  Future<void> _expireCachedSession(String userId, DioException error) async {
    final stored = await ref
        .read(authRepositoryProvider)
        .resolveInstanceSnapshotForUser(userId);
    final bool expire = startupShouldExpireSession(
      mounted: _isCurrentAccount(userId) && ref.read(authStateProvider),
      requestBaseUrl: error.requestOptions.baseUrl,
      storedApiBaseUrl: stored.apiBaseUrl,
    );
    if (!expire) {
      return;
    }
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    await ref.read(accountManagerProvider.notifier).expireCurrentSession();
    if (!ref.mounted) {
      return;
    }
    talker.warning('[AppStartup] Cached session expired, signing out');
    ref
        .read(toastProvider.notifier)
        .show(FluxerToast(message: l10n.sessionExpiredToast));
  }

  Future<void> _validateAndRestore() async {
    final Stopwatch startupStopwatch = Stopwatch()..start();
    await FluxerObservability.instance.traceAsync(
      'startup.session.restore',
      () async {
        await ref.read(appRuntimeInfoProvider.future);
        if (!ref.mounted) {
          return;
        }
        final authRepository = ref.read(authRepositoryProvider);
        debugPrint('[AppStartup] Database obtained, migrating legacy data…');
        await authRepository.migrateLegacyTokens();
        if (!ref.mounted) {
          return;
        }
        if (PushProviderGuard.isFirebaseMessaging && Platform.isAndroid) {
          final String? payloadJson = await LocalPushNotifications()
              .peekLaunchPayload();
          if (!ref.mounted) {
            return;
          }
          await selectStoredAccountForLaunchPayload(
            payloadJson: payloadJson,
            dao: ref.read(fluxerDatabaseProvider).authSessionDao,
            readSession: authRepository.getSession,
          );
          if (!ref.mounted) {
            return;
          }
        }
        await ref
            .read(activeInstanceProvider.notifier)
            .restorePersistedSnapshot(
              authRepository.resolveActiveInstanceSnapshot(),
            );
        if (!ref.mounted) {
          return;
        }
        await authRepository.pruneTokenlessSessions();
        await authRepository.persistApiBaseUrls();
      },
    );
    if (!ref.mounted) {
      return;
    }

    final database = ref.read(fluxerDatabaseProvider);
    final authRepository = ref.read(authRepositoryProvider);
    unawaited(EmojiRegistry.preload());
    unawaited(FluxerHaptics.warmSend());
    unawaited(ref.read(wellKnownProvider.future));
    final Future<void> restoreIdentifyGuildId = restoreIdentifyInitialGuildId(
      ref.read(identifyInitialGuildIdProvider.notifier),
      database,
    );

    debugPrint('[AppStartup] Querying session…');
    var session = await authRepository.getActiveSession();
    debugPrint('[AppStartup] Session: ${session != null ? 'found' : 'none'}');

    if (session == null) {
      return;
    }

    UserPrivateResponse? validatedUser;
    var openedFromCache = false;
    var gatewayBound = false;
    Future<void>? launchPluginWarm;
    while (session != null) {
      if (!ref.mounted) {
        return;
      }
      final String? boundUserId = ref.read(currentUserIdProvider);
      if (boundUserId != null && boundUserId != session.userId) {
        await restoreIdentifyGuildId;
        await _leaveBoundAccount(database);
        if (!ref.mounted) {
          return;
        }
      }
      ref.read(fluxerAuthTokenProvider.notifier).setToken(session.token);
      ref.read(currentUserIdProvider.notifier).set(session.userId);
      launchPluginWarm ??= _warmLaunchNavigationPlugins();
      await restoreIdentifyGuildId;
      if (!ref.mounted) {
        return;
      }
      ref.read(pendingPushNotificationPathProvider);
      if (ref.read(authenticatedSessionBindingsProvider.exists)) {
        _invalidateGatewayBindings();
      }
      _attachAuthenticatedBindings();
      ref.read(startupGatewayFallbackProvider.notifier).arm();
      gatewayBound = true;

      if (await isShellCacheTrusted(database, session.userId)) {
        if (!ref.mounted) {
          return;
        }
        debugPrint('[AppStartup] Opening shell from cache');
        ref.read(startupGatewayFallbackProvider.notifier).openFromCache();
        openedFromCache = true;
        break;
      }

      final bool hasCache = await hasCachedShellData(database, session.userId);
      if (!ref.mounted) {
        return;
      }

      try {
        final UserPrivateResponse? user = await _currentUserUnlessCachedShell(
          hasCache: hasCache,
        );
        if (!ref.mounted) {
          return;
        }
        if (user == null) {
          debugPrint('[AppStartup] API unreachable, opening cached data');
          break;
        }
        validatedUser = user;
        if (!await _persistValidatedUser(database, session.userId, user)) {
          return;
        }
        break;
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          if (!ref.mounted) {
            return;
          }
          final stored = await authRepository.resolveInstanceSnapshotForUser(
            session.userId,
          );
          final bool expire = startupShouldExpireSession(
            mounted: ref.mounted,
            requestBaseUrl: e.requestOptions.baseUrl,
            storedApiBaseUrl: stored.apiBaseUrl,
          );
          if (!expire) {
            if (ref.mounted) {
              debugPrint(
                '[AppStartup] Ignoring 401 for ${session.userId}; '
                'request host does not match the stored instance',
              );
            }
            return;
          }
          debugPrint(
            '[AppStartup] Session invalid for ${session.userId}, '
            'trying next…',
          );
          await database.authSessionDao.markInvalid(session.userId);
          session = await authRepository.getActiveSession();
          continue;
        }
        if (hasCache && _isApiUnreachable(e)) {
          debugPrint('[AppStartup] API unreachable, using cache: $e');
          ref.read(startupGatewayFallbackProvider.notifier).apiUnreachable();
          break;
        }
        if (isHttpServiceUnavailable(e)) {
          debugPrint('[AppStartup] Service unavailable: $e');
          ref.read(authStateProvider.notifier).setAuthenticated(value: true);
          throw ServiceUnavailableException(statusCode: e.response?.statusCode);
        }
        debugPrint('[AppStartup] Server unreachable: $e');
        break;
      }
    }

    if (!ref.mounted) {
      return;
    }
    if (session == null) {
      ref.read(fluxerAuthTokenProvider.notifier).setToken(null);
      if (gatewayBound) {
        _invalidateGatewayBindings();
      }
      return;
    }

    ref.read(authStateProvider.notifier).setAuthenticated(value: true);
    ref.read(currentUserIdProvider.notifier).set(session.userId);
    if (validatedUser != null) {
      _applyValidatedProfile(validatedUser);
    } else if (openedFromCache) {
      unawaited(_validateSessionInBackground(database, session.userId));
    } else {
      unawaited(ref.read(userSettingsViewModelProvider.notifier).loadProfile());
      unawaited(
        ref
            .read(
              currentUserPrivateReadProvider(readAccountUserId(ref)).notifier,
            )
            .refresh(),
      );
    }
    unawaited(ref.read(accountManagerProvider.notifier).loadAccounts());
    final String? token = ref.read(fluxerAuthTokenProvider);
    if (token == null || token.isEmpty) {
      talker.error('[AppStartup] Auth token missing before gateway bind');
      ref.read(authStateProvider.notifier).setAuthenticated(value: false);
      if (gatewayBound) {
        _invalidateGatewayBindings();
      }
      return;
    }

    unawaited(
      Future.wait<void>([
        ref.read(themePreferenceProvider.notifier).load(session.userId),
        ref.read(appearancePreferencesProvider.notifier).load(session.userId),
        ref.read(chatWallpaperProvider.notifier).load(session.userId),
        ref.read(chatPreferencesProvider.notifier).load(session.userId),
        ref.read(advancedPreferencesProvider.notifier).load(session.userId),
        ref.read(defaultAppsPreferencesProvider.notifier).load(session.userId),
        ref.read(voiceSettingsProvider.notifier).load(session.userId),
      ]),
    );
    if (!ref.mounted) {
      return;
    }
    unawaited(ref.read(matureContentAgreementsProvider.notifier).reload());

    unawaited(
      ref.read(serviceStatusMaintenanceReadProvider.notifier).refresh(),
    );

    await FluxerObservability.instance.traceAsync(
      'startup.launch_plugins',
      () => launchPluginWarm ?? _warmLaunchNavigationPlugins(),
    );
    if (!ref.mounted) {
      return;
    }
    await _flushLaunchNavigation();
    if (!ref.mounted) {
      return;
    }

    debugPrint(
      '[AppStartup] Completed in ${startupStopwatch.elapsedMilliseconds}ms',
    );

    if (PushProviderGuard.isFirebaseMessaging) {
      ref.read(fcmMobileDeviceRegistrationProvider);
    }
    if (PushProviderGuard.isUnifiedPush) {
      ref.read(unifiedPushMobileDeviceRegistrationProvider);
    }

    debugPrint(
      '[AppStartup] Session restored '
      'for user ${session.userId}',
    );
  }
}
