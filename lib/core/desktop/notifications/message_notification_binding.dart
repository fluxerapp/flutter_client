import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show CancellationException;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/desktop/notifications/message_notification_content.dart';
import 'package:fluxer_app/core/desktop/notifications/notification_tracker.dart';
import 'package:fluxer_app/core/desktop/window/main_window.dart';
import 'package:fluxer_app/core/desktop/window/window_focus_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/android/media/cache.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/push/notification/tap_handler.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/services/message_notification_sfx_gate.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'message_notification_binding.g.dart';

bool shouldShowDesktopMessageNotification({
  required MessageResponseSchema message,
  required MessagePersistSnapshot snapshot,
  required String currentUserId,
  required Set<String> blockedUserIds,
  required bool selfIsDnd,
  required bool popupsEnabled,
  required bool windowFocused,
  required String? activeChannelId,
}) {
  if (!popupsEnabled) {
    return false;
  }
  if (!isNotifiableMessageAuthor(
    message: message,
    currentUserId: currentUserId,
    blockedUserIds: blockedUserIds,
  )) {
    return false;
  }
  if (windowFocused && activeChannelId == message.channelId) {
    return false;
  }
  if (message.type != MessageType.valueDefault &&
      message.type != MessageType.reply &&
      message.type != MessageType.pollResult) {
    return false;
  }
  return passesMessageNotificationRules(
    message: message,
    snapshot: snapshot,
    selfIsDnd: selfIsDnd,
  );
}

Map<String, String> buildDesktopNotificationPayload({
  required String channelId,
  required String messageId,
  required String? guildId,
  required String currentUserId,
}) {
  return <String, String>{
    'channel_id': channelId,
    'message_id': messageId,
    'guild_id': ?guildId,
    'target_user_id': currentUserId,
    kLocalNotificationMessageIdKey: messageId,
  };
}

const Duration _kAvatarWait = Duration(seconds: 3);

Future<String?> _downloadAvatar(String? url) async {
  if (url == null) {
    return null;
  }
  try {
    return await downloadPushNotificationAvatar(
      resolvePushAvatarDownloadUrl(url),
    ).timeout(_kAvatarWait, onTimeout: () => null);
  } on Object {
    return null;
  }
}

@Riverpod(keepAlive: true)
void desktopMessageNotificationBinding(Ref ref) {
  if (!isFluxerDesktopOs) {
    return;
  }
  final LocalPushNotifications notifications = LocalPushNotifications();
  final MessageNotificationSfxDeduper deduper = MessageNotificationSfxDeduper(
    capacity: 500,
  );
  final DesktopNotificationTracker tracker = DesktopNotificationTracker();
  void cancel(List<int> ids) {
    if (ids.isNotEmpty) {
      unawaited(notifications.cancelIds(ids));
    }
  }

  bool isOnScreen() => isDesktopMainWindowFocused() && isActiveSession(ref);

  void clearActiveChannelIfFocused() {
    if (!isOnScreen()) {
      return;
    }
    for (final String channelId
        in ref.read(chatPanesProvider.notifier).onScreenChannelIds) {
      cancel(tracker.takeChannel(channelId));
    }
  }

  applyWhenActive(ref, () {
    unawaited(
      notifications.ensureInitialized(
        onNotificationTap: ref
            .read(pushNotificationTapHandlerProvider.notifier)
            .handlePayloadJson,
      ),
    );
    clearActiveChannelIfFocused();
  });
  ref
    ..listen<String?>(
      activeChannelIdProvider,
      (_, _) => clearActiveChannelIfFocused(),
    )
    ..listen<(String?, bool, bool)>(
      chatPanesProvider.select(
        (ChatPanesState state) =>
            (state.sideChannelId, state.sideHidden, state.mainHidden),
      ),
      (_, _) => clearActiveChannelIfFocused(),
    )
    ..listen<bool>(desktopWindowFocusedProvider, (_, bool focused) {
      if (focused) {
        clearActiveChannelIfFocused();
      }
    });

  String? backgroundAccountLabel(String userId, FluxerLocalizations l10n) {
    if (isActiveSession(ref)) {
      return null;
    }
    final List<StoredAccount> accounts = ref.read(switcherAccountsProvider);
    for (final StoredAccount account in accounts) {
      if (account.userId == userId) {
        return accountsSpanSeveralInstances(accounts)
            ? l10n.accountsRailNameOnHost(
                account.displayName,
                account.instanceDomain,
              )
            : account.displayName;
      }
    }
    return null;
  }

  Future<void> handleCreated(MessageCreated event) async {
    final String? currentUserId = ref.read(currentUserIdProvider);
    if (currentUserId == null) {
      return;
    }
    final MessageResponseSchema raw = event.event.message;
    if (!shouldShowDesktopMessageNotification(
      message: raw,
      snapshot: event.snapshot,
      currentUserId: currentUserId,
      blockedUserIds: ref.read(blockedUserIdsProvider),
      selfIsDnd: isPresenceDoNotDisturb(
        ref.read(userSettingsStatusProvider)?.status,
      ),
      popupsEnabled:
          ref.read(notificationPreferencesProvider).notificationsEnabled &&
          !ref.read(streamerModeProvider).shouldDisableNotifications,
      windowFocused: isOnScreen(),
      activeChannelId: ref
          .read(chatPanesProvider.notifier)
          .onScreenOrNull(raw.channelId),
    )) {
      return;
    }
    if (!deduper.claim(raw.id)) {
      return;
    }
    final Message message = Message.fromSdk(raw, currentUserId: currentUserId);
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final DesktopMessageNotificationContent? content =
        await buildDesktopMessageNotification(
          database: ref.read(fluxerDatabaseProvider),
          message: message,
          l10n: l10n,
          useSubtitle: Platform.isMacOS,
          accountLabel: backgroundAccountLabel(currentUserId, l10n),
          mediaBaseUrl: ref.read(instanceMediaBaseUrlProvider),
          staticCdn: ref.read(instanceStaticCdnBaseUrlProvider),
        );
    if (content == null || !ref.mounted) {
      return;
    }
    final String? iconPath = await _downloadAvatar(content.avatarUrl);
    if (!ref.mounted ||
        (isOnScreen() &&
            ref
                .read(chatPanesProvider.notifier)
                .isOnScreen(message.channelId))) {
      return;
    }
    final int id = pushMessageNotificationId(message.id);
    final bool shown = await notifications.showDesktopMessage(
      id: id,
      title: content.title,
      subtitle: content.subtitle,
      body: content.body,
      iconPath: iconPath,
      payload: buildDesktopNotificationPayload(
        channelId: message.channelId,
        messageId: message.id,
        guildId: content.guildId,
        currentUserId: currentUserId,
      ),
      l10n: l10n,
    );
    if (shown) {
      cancel(
        tracker.track(
          channelId: message.channelId,
          messageId: message.id,
          id: id,
        ),
      );
    }
  }

  final StreamSubscription<MessageRealtimeEvent> sub = ref
      .read(messageRealtimeBusProvider)
      .stream
      .listen((MessageRealtimeEvent event) async {
        try {
          switch (event) {
            case MessageCreated():
              await handleCreated(event);
            case MessageDeleted(event: final MessageDeleteEvent deleted):
              cancel(
                tracker.takeMessages(deleted.channelId, <String>[
                  deleted.messageId,
                ]),
              );
            case MessagesDeletedBulk(event: final MessageDeleteBulkEvent bulk):
              cancel(tracker.takeMessages(bulk.channelId, bulk.ids));
            default:
              break;
          }
        } on CancellationException {
          return;
        } on Object catch (e, st) {
          if (kDebugMode) {
            debugPrint('[DesktopMessageNotification] $e\n$st');
          }
        }
      });
  ref.onDispose(sub.cancel);
}
