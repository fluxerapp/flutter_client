import 'dart:async';

import 'package:drift/drift.dart' show CancellationException;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/notifications/message_notification_binding.dart';
import 'package:fluxer_app/core/desktop/notifications/message_notification_content.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/services/message_notification_sfx_gate.dart';
import 'package:fluxer_app/features/chat/utils/messages/accessibility_summary.dart';
import 'package:fluxer_app/features/chat/utils/messages/content_stripper.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:fluxer_app/features/notifications/providers/in_app_queue_provider.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'in_app_binding.g.dart';

bool shouldShowInAppMessage({
  required MessageResponseSchema message,
  required MessagePersistSnapshot snapshot,
  required String currentUserId,
  required Set<String> blockedUserIds,
  required bool selfIsDnd,
  required bool popupsEnabled,
  required bool inAppEnabled,
  required bool foreground,
  required String? activeChannelId,
}) {
  if (!inAppEnabled || !foreground) {
    return false;
  }
  return shouldShowDesktopMessageNotification(
    message: message,
    snapshot: snapshot,
    currentUserId: currentUserId,
    blockedUserIds: blockedUserIds,
    selfIsDnd: selfIsDnd,
    popupsEnabled: popupsEnabled,
    windowFocused: true,
    activeChannelId: activeChannelId,
  );
}

@Riverpod(keepAlive: true)
void inAppBinding(Ref ref) {
  if (!isFluxerNativeMobileOs) {
    return;
  }
  final InAppQueue queue = ref.read(inAppQueueProvider.notifier);
  final MessageNotificationSfxDeduper deduper = MessageNotificationSfxDeduper(
    capacity: 500,
  );

  ref
    ..listen<String?>(activeChannelIdProvider, (_, String? channelId) {
      if (channelId != null) {
        queue.removeChannel(channelId);
      }
    })
    ..listen<String?>(
      chatPanesProvider.select((ChatPanesState state) => state.sideChannelId),
      (_, String? channelId) {
        if (channelId != null) {
          queue.removeChannel(channelId);
        }
      },
    )
    ..listen<bool>(appUiForegroundProvider, (_, bool foreground) {
      if (!foreground) {
        queue.clear();
      }
    })
    ..listen<NotificationPreferencesState>(notificationPreferencesProvider, (
      _,
      NotificationPreferencesState prefs,
    ) {
      if (!prefs.inAppNotificationsEnabled) {
        queue.clear();
      }
    })
    ..listen<String?>(currentUserIdProvider, (_, _) => queue.clear());

  bool shouldShow(MessageCreated event, String currentUserId) {
    final NotificationPreferencesState prefs = ref.read(
      notificationPreferencesProvider,
    );
    return shouldShowInAppMessage(
      message: event.event.message,
      snapshot: event.snapshot,
      currentUserId: currentUserId,
      blockedUserIds: ref.read(blockedUserIdsProvider),
      selfIsDnd: isPresenceDoNotDisturb(
        ref.read(userSettingsStatusProvider)?.status,
      ),
      popupsEnabled:
          prefs.notificationsEnabled &&
          !ref.read(streamerModeProvider).shouldDisableNotifications,
      inAppEnabled: prefs.inAppNotificationsEnabled,
      foreground: ref.read(appUiForegroundProvider),
      activeChannelId: ref
          .read(chatPanesProvider.notifier)
          .onScreenOrNull(event.event.message.channelId),
    );
  }

  Future<void> handleCreated(MessageCreated event) async {
    final String? currentUserId = ref.read(currentUserIdProvider);
    if (currentUserId == null || !shouldShow(event, currentUserId)) {
      return;
    }
    final MessageResponseSchema raw = event.event.message;
    if (!deduper.claim(raw.id)) {
      return;
    }
    final Message message = Message.fromSdk(raw, currentUserId: currentUserId);
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final DesktopMessageNotificationContent? content =
        await buildDesktopMessageNotification(
          database: ref.read(fluxerDatabaseProvider),
          message: message.copyWith(
            content: message.content.replaceAll(
              MessageContentPatterns.spoiler,
              l10n.chatAttachmentSpoiler,
            ),
          ),
          l10n: l10n,
          useSubtitle: true,
        );
    if (content == null ||
        !ref.mounted ||
        !ref.read(appUiForegroundProvider) ||
        ref.read(chatPanesProvider.notifier).isOnScreen(message.channelId)) {
      return;
    }
    final String? path = resolvePushNotificationPath(
      buildDesktopNotificationPayload(
        channelId: message.channelId,
        messageId: message.id,
        guildId: content.guildId,
        currentUserId: currentUserId,
      ),
    );
    if (path == null) {
      return;
    }
    final String markdown = message.content.trim();
    queue.enqueue(
      InAppMessage(
        messageId: message.id,
        channelId: message.channelId,
        guildId: content.guildId,
        title: content.title,
        subtitle: content.subtitle,
        body: markdown.isEmpty
            ? content.body
            : plainTextFromMessageContent(content.body, l10n),
        markdown: markdown.isEmpty ? null : markdown,
        mentionChannels: message.mentionChannels,
        avatarUrl: content.avatarUrl,
        path: path,
      ),
    );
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
              queue.removeMessages(deleted.channelId, <String>[
                deleted.messageId,
              ]);
            case MessagesDeletedBulk(event: final MessageDeleteBulkEvent bulk):
              queue.removeMessages(bulk.channelId, bulk.ids);
            default:
              break;
          }
        } on CancellationException {
          return;
        } on Object catch (e, st) {
          if (kDebugMode) {
            debugPrint('[InAppMessage] $e\n$st');
          }
        }
      });
  ref.onDispose(sub.cancel);
}
