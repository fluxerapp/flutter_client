import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderOrFamily;
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/account_sessions/session_hooks.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/badge/app_icon_badge.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/desktop/tray/tray.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/observability/reporting_consent/reporting_prompt_coordinator.dart';
import 'package:fluxer_app/core/observability/reporting_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/memory_trim.dart';
import 'package:fluxer_app/core/providers/app/startup_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/auth/providers/add_account_instance_guard_provider.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_size_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/local_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';

const Duration _kLoadWait = Duration(seconds: 15);

final List<ProviderOrFamily> _deviceSettingsProviders = <ProviderOrFamily>[
  localSettingsProvider,
  desktopBehaviorPreferencesProvider,
  notificationPreferencesProvider,
  streamerModeProvider,
  interfaceExtrasPreferencesProvider,
  keybindPreferencesProvider,
  expressionPickerSizeProvider,
  accountSwitcherOrderProvider,
];

class AppSessionHooks implements SessionHooks {
  final Expando<Future<void>> _prepared = Expando<Future<void>>();

  @override
  bool get suspendsInactive => isFluxerNativeMobileOs;

  Future<void> prepared(AccountSession session) =>
      _prepared[session] ?? Future<void>.value();

  @override
  void started(AccountSessionsController controller, AccountSession session) {
    final Future<void> preparing = _prepare(session.container);
    _prepared[session] = preparing;
    unawaited(_run(controller, session, preparing));
  }

  Future<void> _prepare(ProviderContainer container) async {
    container.read(localSettingsProvider);
    try {
      await Future.wait<void>(<Future<void>>[
        container.read(observabilityReportingProvider.notifier).load(),
        container.read(pushRelayConsentProvider.notifier).load(),
      ]);
      await loadObservabilityReportingPrompt(container);
    } on Object catch (error, stackTrace) {
      talker.error('[Accounts] Session settings failed', error, stackTrace);
    }
  }

  Future<void> _run(
    AccountSessionsController controller,
    AccountSession session,
    Future<void> preparing,
  ) async {
    AccountLoadState result;
    try {
      await preparing;
      if (session.disposed) {
        return;
      }
      await session.container.read(appStartupProvider.future);
      result = AccountLoadState.ready;
    } on Object {
      result = AccountLoadState.failed;
    }
    if (session.disposed) {
      return;
    }
    controller.markLoadState(session, result);
    if (session.accountId == null) {
      session.container.read(deepLinkHandlerProvider);
      return;
    }
    if (result == AccountLoadState.ready) {
      session.container.listen<bool>(
        voiceSessionProvider.select(
          (VoiceSessionState state) => state.isInVoice,
        ),
        (_, bool inCall) => controller.noteCall(session, inCall: inCall),
        fireImmediately: true,
      );
      session.container.listen<AppIconBadgeValue?>(appIconBadgeProvider, (
        _,
        AppIconBadgeValue? badge,
      ) {
        if (controller.tabsEnabled) {
          _saveSummary(session, badge);
        }
      }, fireImmediately: true);
    }
  }

  void _saveSummary(AccountSession session, AppIconBadgeValue? badge) {
    final String? accountId = session.accountId;
    if (accountId == null || badge == null) {
      return;
    }
    unawaited(
      session.container
          .read(deviceDatabaseProvider)
          .accountDao
          .saveSummary(
            userId: accountId,
            mentionCount: badge.count,
            hasUnread: badge.hasUnread || badge.count > 0,
          ),
    );
  }

  @override
  void leaving(AccountSession previous, AccountSession next) {
    final ProviderContainer container = previous.container;
    if (container.read(appIconBadgeProvider.exists)) {
      _saveSummary(previous, container.read(appIconBadgeProvider));
    }
    if (container.read(appLockControllerProvider.exists)) {
      next.container
          .read(appLockControllerProvider.notifier)
          .adopt(container.read(appLockControllerProvider));
    }
    previous.navigatorKeys.root.currentState?.popUntil(
      (Route<Object?> route) => route.settings is Page<Object?>,
    );
    if (container.read(addAccountInstanceGuardProvider.exists)) {
      container.read(addAccountInstanceGuardProvider.notifier).release();
    }
    pauseFluxerAppMedia();
    final List<ProviderContainer> chats =
        container.read(chatPanesProvider.exists)
        ? container.read(chatPanesProvider.notifier).all
        : <ProviderContainer>[container];
    for (final ProviderContainer chat in chats) {
      if (chat.read(chatViewModelProvider.exists)) {
        final ChatViewModel model = chat.read(chatViewModelProvider.notifier)
          ..releaseParkedDisplayWarmers()
          ..releaseParkedWindows();
        unawaited(model.saveDraft());
      }
    }
    unawaited(_shrink(previous));
  }

  Future<void> _shrink(AccountSession session) async {
    try {
      await session.database.customStatement('PRAGMA shrink_memory');
    } on Object catch (error) {
      talker.debug('[Accounts] Could not shrink a database: $error');
    }
  }

  @override
  void entered(AccountSession session) {
    if (session.accountId == null) {
      session.container.read(activeInstanceProvider).apply();
    }
    DesktopTray.rebind(session.container);
  }

  @override
  void useInstance(AccountSession session, InstanceConfigSnapshot instance) =>
      session.container
          .read(activeInstanceProvider.notifier)
          .applySnapshot(instance);

  @override
  void openPath(AccountSession session, String path) => session.container
      .read(pendingPushNotificationPathProvider.notifier)
      .store(path, accountUserId: session.accountId);

  @override
  void deviceSettingsChanged(AccountSession session) =>
      _deviceSettingsProviders.forEach(session.container.invalidate);

  @override
  bool holdsCall(AccountSession session) =>
      session.container.read(voiceSessionProvider.exists) &&
      session.container.read(voiceSessionProvider).isInVoice;

  @override
  Future<void> leaveCall(AccountSession session) => session.container
      .read(voiceSessionProvider.notifier)
      .leaveVoice(endCall: false);

  @override
  Future<void> whenLoaded(AccountSession session) async {
    final Completer<void> ready = Completer<void>();
    final ProviderSubscription<bool> subscription = session.container
        .listen<bool>(gatewayReadyProvider, (_, bool isReady) {
          if (isReady && !ready.isCompleted) {
            ready.complete();
          }
        }, fireImmediately: true);
    try {
      await ready.future.timeout(_kLoadWait, onTimeout: () {});
    } finally {
      subscription.close();
    }
  }

  @override
  Future<void> flush(AccountSession session) async {
    final ProviderContainer container = session.container;
    if (session.disposed || !container.read(ackBatcherProvider.exists)) {
      return;
    }
    try {
      await Future.wait<void>(<Future<void>>[
        container.read(ackBatcherProvider).flushPending(force: true),
        container.read(gatewayWriteBatcherFlushAllProvider)(),
      ]).timeout(const Duration(seconds: 2), onTimeout: () => const <void>[]);
    } on Object catch (error, stackTrace) {
      talker.error('[Accounts] Flush failed', error, stackTrace);
    }
  }

  @override
  Future<void> trim(AccountSession session) async {
    try {
      await session.database.messageDao.trimOversizedChannels(
        kMaxCachedMessagesPerChannel,
      );
    } on Object catch (error, stackTrace) {
      talker.warning('[Accounts] Trim failed', error, stackTrace);
    }
  }
}
