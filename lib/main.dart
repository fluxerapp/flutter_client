import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/app.dart';
import 'package:fluxer_app/core/account_sessions/account_sessions_host.dart';
import 'package:fluxer_app/core/account_sessions/app_session_hooks.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/loaded_limit.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/chat_attachment/audio_entrypoint.dart';
import 'package:fluxer_app/core/bootstrap/app_exit_flush.dart';
import 'package:fluxer_app/core/bootstrap/flutter_error_ui.dart';
import 'package:fluxer_app/core/bootstrap/image_cache_config.dart';
import 'package:fluxer_app/core/bootstrap/startup_first_frame_gate.dart';
import 'package:fluxer_app/core/bootstrap/touch_resampling_config.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/push_provider_assert.dart';
import 'package:fluxer_app/core/build/push_provider_guard.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/drift_stream_utils.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/desktop/linux/desktop_integration.dart';
import 'package:fluxer_app/core/desktop/linux/safe_connectivity_platform.dart';
import 'package:fluxer_app/core/desktop/tray/tray.dart';
import 'package:fluxer_app/core/desktop/updater/oxygen_updater.dart';
import 'package:fluxer_app/core/desktop/window/window.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/media/disk_image_cache.dart';
import 'package:fluxer_app/core/media/media_cache.dart';
import 'package:fluxer_app/core/observability/fluxer_measure_root.dart';
import 'package:fluxer_app/core/observability/fluxer_observability.dart';
import 'package:fluxer_app/core/observability/measure_log_redaction.dart';
import 'package:fluxer_app/core/observability/reporting_consent/app_foreground_session_watchdog.dart';
import 'package:fluxer_app/core/observability/startup_timeline.dart';
import 'package:fluxer_app/core/platform/android_proc_info.dart';
import 'package:fluxer_app/core/platform/bundled_root_certificates.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/shell_cache.dart';
import 'package:fluxer_app/core/providers/app/splash_exit_allowed_provider.dart';
import 'package:fluxer_app/core/providers/app/startup_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/fcm/fcm_entrypoint.dart';
import 'package:fluxer_app/core/push/notification/launch_account.dart';
import 'package:fluxer_app/core/push/services/apple_push_service.dart';
import 'package:fluxer_app/core/push/services/unified_push_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/zoom/fluxer_app_zoom.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/sticker_image.dart';
import 'package:fluxer_app/features/chat/services/upload_keep_alive.dart';
import 'package:fluxer_app/features/settings/utils/bundled_licenses.dart';
import 'package:fluxer_app/features/ui/input/fluxer_clipboard_scope.dart';
import 'package:fluxer_app/features/ui/input/text_editing_shortcuts.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

void _configureImagePicker() {
  if (!Platform.isAndroid) {
    return;
  }
  final ImagePickerPlatform implementation = ImagePickerPlatform.instance;
  if (implementation is ImagePickerAndroid) {
    implementation.useAndroidPhotoPicker = true;
  }
}

const Duration _kCachedLaunchFirstFrameLimit = Duration(milliseconds: 1500);
const Duration _kWarmProcessFirstFrameLimit = Duration(milliseconds: 300);
const Duration _kWarmProcessMinAge = Duration(seconds: 10);

Duration _cachedLaunchFirstFrameLimit(Duration? processAge) {
  if (processAge != null && processAge > _kWarmProcessMinAge) {
    return _kWarmProcessFirstFrameLimit;
  }
  return _kCachedLaunchFirstFrameLimit;
}

Future<void> _bootstrapStep(String name, Future<void> Function() step) async {
  try {
    await FluxerObservability.instance.traceAsync(name, step);
  } on Object catch (error, stack) {
    FluxerObservability.instance.reportUncaughtError(
      error,
      stack,
      library: 'bootstrap $name',
    );
  }
}

void _bootstrapChatAttachmentAudioAfterSplashReveal(
  ProviderContainer container,
) {
  late final ProviderSubscription<bool> subscription;
  subscription = container.listen<bool>(splashRevealCompleteProvider, (
    bool? previous,
    bool complete,
  ) {
    if (!complete) {
      return;
    }
    subscription.close();
    unawaited(
      _bootstrapStep(
        'app.bootstrap.chat_attachment_audio',
        bootstrapChatAttachmentAudio,
      ),
    );
  });
}

void _registerAppLifecycleHandlers(
  LocalSettingsStore store,
  ProviderContainer Function() container,
) {
  AppLifecycleListener(
    onStateChange: (AppLifecycleState state) {
      if (state != AppLifecycleState.resumed) {
        unawaited(store.flush());
      }
    },
    onExitRequested: () async {
      await flushAppForExit(container());
      return AppExitResponse.exit;
    },
  );
}

void _runFluxerApp(AccountSessionsController sessions) {
  runApp(
    AccountSessionsHost(
      controller: sessions,
      child: const FluxerMeasureRoot(child: FluxerApp()),
    ),
  );
}

Future<String?> _resolveLaunchAccount(
  DeviceDatabase device,
  LocalSettingsStore settings,
  Future<String?> launchPayload,
) async {
  final FluxerDatabase signedOut = FluxerDatabase.signedOut();
  final ProviderContainer container = ProviderContainer(
    overrides: [
      deviceDatabaseProvider.overrideWithValue(device),
      localSettingsStoreProvider.overrideWithValue(settings),
      fluxerDatabaseProvider.overrideWithValue(signedOut),
    ],
  );
  try {
    final AuthRepository repository = container.read(authRepositoryProvider);
    await repository.migrateLegacyInstanceEndpoints();
    await selectStoredAccountForLaunchPayload(
      payloadJson: await launchPayload,
      dao: device.accountDao,
      readSession: repository.getSession,
    );
    final AuthSession? session = await repository.resolveLaunchSession();
    if (session != null) {
      unawaited(
        device.accountDao
            .setActiveUserId(session.userId)
            .catchError(
              (Object error, StackTrace stackTrace) => talker.error(
                '[Accounts] Could not save the open account',
                error,
                stackTrace,
              ),
            ),
      );
    }
    return session?.userId;
  } finally {
    container.dispose();
    await signedOut.close();
  }
}

Future<String?> _takeLaunchPayload() async =>
    PushProviderGuard.isFirebaseMessaging && Platform.isAndroid
    ? await LocalPushNotifications().takeLaunchPayload()
    : null;

Future<void> _settleOtherAccounts(AccountSessionsController sessions) async {
  final AuthRepository repository = sessions.active.container.read(
    authRepositoryProvider,
  );
  await repository.pruneTokenlessSessions();
  await repository.persistApiBaseUrls();
  await sessions.warmBackgroundAccounts();
}

Future<void> _bootstrapFluxer(List<String> args) async {
  if (isFluxerDesktopOs) {
    await _bootstrapStep(
      'app.bootstrap.oxygen_updater',
      OxygenUpdater.initialize,
    );
  }
  final Duration? processAge = androidProcessAge();
  FluxerAppZoomBinding.ensureInitialized();
  if (Platform.isLinux) {
    DartPluginRegistrant.ensureInitialized();
    installSafeLinuxConnectivityPlatform();
  }
  registerBundledLicenses();
  registerEnglishBackedIntlLocales();
  final Future<void> rootCertificates = _bootstrapStep(
    'app.bootstrap.root_certificates',
    trustBundledRootCertificates,
  );
  unawaited(ApplePushService.installReplyHandler());
  assertPushProviderBuildConfig();
  if (Platform.isAndroid &&
      PushProviderGuard.isUnifiedPush &&
      args.contains('--unifiedpush-bg')) {
    DartPluginRegistrant.ensureInitialized();
    await rootCertificates;
    await UnifiedPushService.ensureBackgroundInitialized();
    return;
  }

  if (Platform.isAndroid) {
    installImeEditingShortcutHandler();
    UploadKeepAlive.ensureAndroidResumeSync();
  }
  if (Platform.isIOS) {
    installNativePasteHandler();
  }
  configureFluxerMobileDetection();
  final int? totalMemoryBytes = androidTotalMemoryBytes();
  configureFluxerImageCache(totalMemoryBytes: totalMemoryBytes);
  configureFluxerGpuResourceCache(totalMemoryBytes: totalMemoryBytes);
  configureFluxerTouchResampling();
  configureFluxerErrorUi();
  FluxerObservability.instance.installGlobalErrorHandlers();
  if (AppBuildConfig.hasObservabilityConfig) {
    await _bootstrapStep(
      'app.bootstrap.observability',
      FluxerObservability.instance.prepare,
    );
  }

  final AuthTokenStorage tokenStorage = SecureAuthTokenStorage();
  legacyTokenSaver = tokenStorage.saveToken;
  final DeviceDatabase device = DeviceDatabase();
  final LocalSettingsStore settings = LocalSettingsStore(() => device);
  final AppSessionHooks hooks = AppSessionHooks();
  final AccountSessionsController sessions = AccountSessionsController(
    device: device,
    settings: settings,
    hooks: hooks,
    loadedLimit: () => loadedAccountLimit(settings),
  );
  String? launchAccountId;
  InstanceConfigSnapshot? launchInstance;
  if (Platform.isIOS || Platform.isAndroid) {
    unawaited(
      _bootstrapStep(
        'app.bootstrap.app_media_audio_session',
        AppMediaAudioSession.instance.configure,
      ),
    );
  }
  await Future.wait<void>([
    rootCertificates,
    _bootstrapStep('app.bootstrap.accounts', () async {
      final Future<String?> launchPayload = _takeLaunchPayload();
      await settings.load();
      DiskImageCache.active?.limits = readDiskImageCacheLimits(settings);
      launchAccountId = await _resolveLaunchAccount(
        device,
        settings,
        launchPayload,
      );
      if (launchAccountId case final String accountId) {
        launchInstance = await sessions.storedInstance(accountId);
      }
    }),
    () async {
      await _bootstrapStep(
        'app.bootstrap.foreground_session',
        bootstrapAppForegroundSession,
      );
      await _bootstrapStep(
        'app.bootstrap.settings',
        loadMessageStickerAspectRatios,
      );
      await _bootstrapStep('app.bootstrap.fcm', bootstrapFcmIfNeeded);
    }(),
  ]);
  final AccountSession session = sessions.open(
    launchAccountId,
    instance: launchInstance,
  );
  _registerAppLifecycleHandlers(settings, () => sessions.active.container);
  final ProviderContainer container = session.container;
  bool opensFromCache = false;
  await Future.wait<void>([
    _bootstrapStep('app.bootstrap.session', () => hooks.prepared(session)),
    if (session.accountId != null && (Platform.isAndroid || Platform.isIOS))
      _bootstrapStep('app.bootstrap.shell_cache', () async {
        opensFromCache = await isShellCacheMarkedFresh(session.database);
      }),
  ]);
  await _bootstrapStep('app.bootstrap.image_picker', () async {
    _configureImagePicker();
  });

  if (isFluxerDesktopOs) {
    await _bootstrapStep('app.bootstrap.window', () async {
      await configureDesktopWindow(args, localSettings: settings);
    });
    await _bootstrapStep('app.bootstrap.tray', () async {
      await DesktopTray.start(container);
    });
    if (Platform.isLinux) {
      ProcessSignal.sigterm.watch().listen(
        (_) => DesktopTray.quit(sessions.active.container),
      );
    }
  }

  if (Platform.isLinux) {
    unawaited(
      _bootstrapStep(
        'app.bootstrap.desktop_integration',
        integrateLinuxDesktopForCurrentUser,
      ),
    );
  }

  if (PushProviderGuard.isUnifiedPush) {
    await _bootstrapStep('app.bootstrap.unifiedpush_database', () async {
      UnifiedPushService.instance.attachDatabase(device);
    });
  }

  if (opensFromCache) {
    StartupFirstFrameGate.hold(limit: _cachedLaunchFirstFrameLimit(processAge));
  }

  _bootstrapChatAttachmentAudioAfterSplashReveal(container);
  unawaited(
    FluxerObservability.instance.traceAsync('app.startup.provider', () async {
      try {
        await container.read(appStartupProvider.future);
      } on Object {
        // Surfaced on the splash screen as a retry affordance.
      }
      unawaited(
        _bootstrapStep(
          'app.startup.other_accounts',
          () => _settleOtherAccounts(sessions),
        ),
      );
    }),
  );
  FluxerObservability.instance.traceSync(
    'app.run',
    () => _runFluxerApp(sessions),
  );
  unawaited(
    WidgetsBinding.instance.waitUntilFirstFrameRasterized.then(
      (_) => StartupTimeline.instance.markFirstFrame(),
    ),
  );
}

Future<void> main(List<String> args) async {
  StartupTimeline.instance.start();
  await runZonedGuarded<Future<void>>(
    () async {
      await _bootstrapFluxer(args);
    },
    (Object error, StackTrace stack) {
      if (isDriftCancellation(error) ||
          isTransientNetworkError(unwrapMeasureSanitizedError(error))) {
        return;
      }
      FluxerObservability.instance.reportUncaughtError(
        error,
        stack,
        library: 'Flutter zone',
      );
      FluxerObservability.instance.forceFlush();
    },
  );
}
