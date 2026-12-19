import 'dart:async';

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/gateway/channel_last_message_index.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/providers/read_state_write_batcher_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/notifications/data/inbox_visit.dart';
import 'package:fluxer_app/features/notifications/data/merge_void_streams.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/data/unread_inbox_calculator.dart';
import 'package:fluxer_app/features/notifications/data/unread_inbox_card_cache.dart';
import 'package:fluxer_app/features/notifications/data/unread_inbox_view.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_providers.g.dart';

enum NotificationsInboxTab { unreads, mentions }

class MentionSeenBoundaryState {
  const MentionSeenBoundaryState({required this.loaded, this.messageId});

  final bool loaded;
  final String? messageId;
}

@Riverpod(keepAlive: true)
class MentionSeenBoundary extends _$MentionSeenBoundary {
  @override
  MentionSeenBoundaryState build() {
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    final String? userId = ref.watch(currentUserIdProvider);
    if (userId == null) {
      return const MentionSeenBoundaryState(loaded: false);
    }
    return MentionSeenBoundaryState(
      loaded: true,
      messageId: store.readAccount(
        LocalSettingKeys.mentionSeenBoundary,
        userId: userId,
      ),
    );
  }

  void markSeen(String messageId) {
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null ||
        !state.loaded ||
        compareSnowflakeIds(messageId, state.messageId) <= 0) {
      return;
    }
    state = MentionSeenBoundaryState(loaded: true, messageId: messageId);
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(
          LocalSettingKeys.mentionSeenBoundary,
          messageId,
          userId: userId,
        );
  }
}

class MentionInboxVisitState {
  final InboxVisit visit = InboxVisit();
  final Set<String> readThisVisit = <String>{};
  String? boundaryId;
  bool boundaryResolved = false;
  String? ceilingId;

  void start() {
    readThisVisit.clear();
    boundaryId = null;
    boundaryResolved = false;
    ceilingId = null;
  }
}

@Riverpod(keepAlive: true)
MentionInboxVisitState mentionInboxVisit(Ref ref) {
  ref.watch(currentUserIdProvider);
  return MentionInboxVisitState();
}

@Riverpod(keepAlive: true)
class NotificationsInboxSegment extends _$NotificationsInboxSegment {
  @override
  NotificationsInboxTab build() => NotificationsInboxTab.mentions;

  void select(NotificationsInboxTab segment) {
    if (state == segment) {
      return;
    }
    state = segment;
  }
}

@Riverpod(keepAlive: true)
NotificationsRepository notificationsRepository(Ref ref) {
  return NotificationsRepository(
    database: ref.watch(fluxerDatabaseProvider),
    messageRepository: ref.watch(messageRepositoryProvider),
    client: ref.watch(fluxerClientProvider),
    currentUserId: ref.watch(currentUserIdProvider),
  );
}

@Riverpod(keepAlive: true)
UnreadInboxCardCache unreadInboxCardCache(Ref ref, String accountUserId) {
  return UnreadInboxCardCache(
    database: ref.watch(fluxerDatabaseProvider),
    repository: ref.watch(notificationsRepositoryProvider),
  );
}

@Riverpod(keepAlive: true)
UnreadInboxView unreadInboxView(Ref ref) {
  final UnreadInboxCardCache cache = ref.watch(
    unreadInboxCardCacheProvider(watchAccountUserId(ref)),
  );
  final UnreadInboxView view = UnreadInboxView(loadCard: cache.load);
  ref.onDispose(view.dispose);
  return view;
}

@Riverpod()
Stream<List<UnreadInboxEntry>> unreadInboxChannelList(Ref ref) {
  final FluxerDatabase db = ref.watch(fluxerDatabaseProvider);
  final String? currentUserId = ref.watch(currentUserIdProvider);
  final ChannelLastMessageIndex lastMessageIndex = ref.watch(
    channelLastMessageIndexProvider(readAccountUserId(ref)),
  );
  final Stream<void> tick = mergeVoidStreams(<Stream<dynamic>>[
    db.readStateDao.watchReadStates(),
    lastMessageIndex.flushStream,
    db.dmChannelDao.watchDmChannels(),
    db.guildDao.watchServers(),
    db.userGuildSettingsDao.watchAll(),
    db.notificationDao.watchUnreadCollapsedRows(),
    db.threadDao.watchJoinedMembers(),
  ]);
  final StreamController<List<UnreadInboxEntry>> controller =
      StreamController<List<UnreadInboxEntry>>();
  List<UnreadInboxEntry>? snapshot;
  var reloading = false;
  var reloadPending = false;
  var closed = false;

  Future<void> emitSnapshot(
    List<UnreadInboxEntry> entries,
    Map<String, bool> collapsed,
  ) async {
    snapshot = entries;
    if (closed) {
      return;
    }
    final List<UnreadInboxEntry>? patched = inboxEntriesWithAckCursor(
      entries,
      ref.read(readStateWriteBatcherProvider),
    );
    if (patched != null) {
      controller.add(patched);
      return;
    }
    final List<UnreadInboxEntry> overlaid = await UnreadInboxCalculator.compute(
      db,
      collapsedByChannelId: collapsed,
      currentUserId: currentUserId,
      readStateBatcher: ref.read(readStateWriteBatcherProvider),
    );
    if (!closed) {
      controller.add(overlaid);
    }
  }

  Future<void> reload() async {
    if (reloading) {
      reloadPending = true;
      return;
    }
    reloading = true;
    try {
      do {
        reloadPending = false;
        final Map<String, bool> collapsed = await _collapsedInboxRows(db);
        final List<UnreadInboxEntry> entries =
            await UnreadInboxCalculator.compute(
              db,
              collapsedByChannelId: collapsed,
              currentUserId: currentUserId,
            );
        if (closed) {
          return;
        }
        if (!reloadPending) {
          await emitSnapshot(entries, collapsed);
        }
      } while (reloadPending && !closed);
    } finally {
      reloading = false;
    }
  }

  final StreamSubscription<void> sub = tick.listen((_) {
    unawaited(reload());
  });
  ref
    ..listen<int>(readStateOverlayVersionProvider, (_, _) {
      final List<UnreadInboxEntry>? base = snapshot;
      if (base == null) {
        unawaited(reload());
        return;
      }
      final batcher = ref.read(readStateWriteBatcherProvider);
      if (batcher.overlayChannelIds().isEmpty) {
        return;
      }
      final List<UnreadInboxEntry>? patched = inboxEntriesWithAckCursor(
        base,
        batcher,
      );
      if (patched == null) {
        unawaited(reload());
        return;
      }
      if (!closed) {
        controller.add(patched);
      }
    })
    ..onDispose(() {
      closed = true;
      unawaited(sub.cancel());
      unawaited(controller.close());
    });
  return controller.stream;
}

Future<Map<String, bool>> _collapsedInboxRows(FluxerDatabase db) async {
  final rows = await db.notificationDao.getUnreadCollapsedRows();
  return <String, bool>{
    for (final NotificationUnreadCollapsedData r in rows)
      r.channelId: r.isCollapsed,
  };
}

class MentionFeedUiState {
  MentionFeedUiState({
    this.fetched = false,
    this.busy = false,
    this.hasMore = false,
    this.lastError,
  });

  final bool fetched;
  final bool busy;
  final bool hasMore;
  final Object? lastError;

  MentionFeedUiState copyWith({
    bool? fetched,
    bool? busy,
    bool? hasMore,
    Object? lastError,
    bool resetError = false,
  }) {
    return MentionFeedUiState(
      fetched: fetched ?? this.fetched,
      busy: busy ?? this.busy,
      hasMore: hasMore ?? this.hasMore,
      lastError: resetError ? null : (lastError ?? this.lastError),
    );
  }
}

@Riverpod(keepAlive: true)
class MentionFeedCoordinator extends _$MentionFeedCoordinator {
  @override
  MentionFeedUiState build() {
    ref
      ..listen<MentionFilters>(mentionFiltersPreferencesProvider, (_, _) {
        if (state.fetched) {
          unawaited(refresh());
        }
      })
      ..listen<int>(gatewayFullRecoveryProvider, (_, _) {
        if (state.fetched) {
          unawaited(refresh());
        }
      });
    return MentionFeedUiState();
  }

  Future<void> refresh() async {
    final MentionFilters filters = ref.read(mentionFiltersPreferencesProvider);
    state = state.copyWith(busy: true, resetError: true);
    try {
      final repo = ref.read(notificationsRepositoryProvider);
      final bool hasMore = await repo.replaceMentionsFromApi(
        includeEveryone: filters.includeEveryone,
        includeRoles: filters.includeRoles,
        includeGuilds: filters.includeGuilds,
      );
      if (ref.mounted) {
        state = MentionFeedUiState(fetched: true, hasMore: hasMore);
      }
    } on Object catch (e) {
      if (ref.mounted) {
        state = MentionFeedUiState(fetched: true, lastError: e);
      }
    }
  }

  Future<void> loadMorePage({required String beforeMessageId}) async {
    if (state.busy || !state.hasMore) {
      return;
    }
    final MentionFilters filters = ref.read(mentionFiltersPreferencesProvider);
    state = state.copyWith(busy: true);
    try {
      final NotificationsRepository repo = ref.read(
        notificationsRepositoryProvider,
      );
      final bool hasMore = await repo.loadMoreMentions(
        includeEveryone: filters.includeEveryone,
        includeRoles: filters.includeRoles,
        includeGuilds: filters.includeGuilds,
        beforeMessageId: beforeMessageId,
      );
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(busy: false, hasMore: hasMore);
    } on Object catch (e) {
      if (!ref.mounted) {
        return;
      }
      state = state.copyWith(busy: false, lastError: e);
    }
  }
}
