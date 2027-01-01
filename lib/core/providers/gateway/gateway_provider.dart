import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/event_dispatcher.dart';
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/gateway/session_reset_scheduler.dart';
import 'package:fluxer_app/core/observability/startup_timeline.dart';
import 'package:fluxer_app/core/permissions/cache_reset.dart';
import 'package:fluxer_app/core/permissions/channel_effective_permissions.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_profile.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/shell_cache.dart';
import 'package:fluxer_app/core/providers/app/splash_exit_allowed_provider.dart';
import 'package:fluxer_app/core/providers/app/startup_gateway_fallback_provider.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/current_auth_session_provider.dart';
import 'package:fluxer_app/features/bookmarks/providers/bookmark_items_provider.dart';
import 'package:fluxer_app/features/bookmarks/utils/saved_message_actions.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/channels/providers/read_state_write_batcher_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/abandoned_message_sends_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_votes_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_sync_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/forum/providers/post_unreads_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/guilds/providers/availability_provider.dart';
import 'package:fluxer_app/features/guilds/providers/channel_member_count_cache_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/members/data/cache_evictor.dart';
import 'package:fluxer_app/features/members/data/member_list_update_batcher.dart';
import 'package:fluxer_app/features/members/providers/guild_member_chunk_waiter.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_desired_ranges_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_viewport_provider.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/operator_pass_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_settings_state_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/known_guild_bans_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/webhook_live_refresh_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/connections_view_model.dart';
import 'package:fluxer_app/features/settings/providers/view_models/webauthn_credentials_view_model.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/soundboard/services/gateway.dart';
import 'package:fluxer_app/features/threads/providers/thread_member_list_provider.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/voice/providers/afk_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:fluxer_app/shared/services/guild_member_hydration_service.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'connection_provider.dart';
export 'reconnect_provider.dart';

part 'gateway_provider.g.dart';

const Duration _kGuildPermissionsRecomputeDelay = Duration(milliseconds: 16);

@Riverpod(keepAlive: true)
void gatewayConnectBinding(Ref ref) {
  StreamSubscription<GatewayState>? backgroundDropGuard;
  ref.onDispose(() => unawaited(backgroundDropGuard?.cancel()));

  bool mayHoldGateway() => sessionMayHoldGateway(ref);

  ref.listen<SessionVisibility>(sessionVisibilityProvider, (
    SessionVisibility? previous,
    SessionVisibility next,
  ) {
    if (next == SessionVisibility.active ||
        !ref.read(gatewayHasAuthTokenProvider)) {
      return;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (mayHoldGateway()) {
      if (next == SessionVisibility.warm && connection.isReconnectSuspended) {
        unawaited(connection.unsuspendAndReconnect());
      }
      return;
    }
    if (!connection.isReconnectSuspended) {
      talker.info('[Gateway] Account put to sleep');
      unawaited(connection.suspend());
    }
  });

  ref.listen<GatewayConnection>(gatewayConnectionProvider, (
    GatewayConnection? previous,
    GatewayConnection next,
  ) {
    if (previous != null) {
      final bool shellShown =
          ref.read(gatewayReadyProvider) ||
          ref.read(startupGatewayFallbackProvider).showsShell;
      ref.read(gatewayReadyProvider.notifier).reset();
      ref.read(serverReachableProvider.notifier).setReachable(value: true);
      ref.read(guildAvailabilityProvider.notifier).clear();
      ref.read(guildDegradedProvider.notifier).clear();
      if (shellShown) {
        ref
            .read(startupGatewayFallbackProvider.notifier)
            .keepShellWhileReconnecting();
      }
    }
    unawaited(backgroundDropGuard?.cancel());
    backgroundDropGuard = next.stateChanges.listen((GatewayState state) {
      if (state == GatewayState.reconnecting && !mayHoldGateway()) {
        talker.info('[Gateway] Socket dropped in background, suspending');
        unawaited(next.suspend());
      }
    });
    if (mayHoldGateway()) {
      unawaited(next.connect());
      return;
    }
    talker.info('[Gateway] Started in background, suspended until resume');
    unawaited(next.suspend());
  }, fireImmediately: true);
}

@Riverpod(keepAlive: true)
Raw<StreamSubscription<GatewayEvent>?> gatewayEventListener(Ref ref) {
  final db = ref.watch(fluxerDatabaseProvider);
  final connection = ref.watch(gatewayConnectionProvider);

  final currentUserId = ref.read(currentUserIdProvider);
  final messageBus = ref.watch(messageRealtimeBusProvider);
  final mentionCache = ref.watch(
    messageMentionContextCacheProvider(watchAccountUserId(ref)),
  );
  ({String? guildId})? pendingReadyHeavyWork;
  final Set<String> pendingPermissionGuildIds = <String>{};
  Timer? permissionRecomputeTimer;
  final SessionResetScheduler sessionResetScheduler = SessionResetScheduler(
    resetSession: connection.invalidateSession,
  );
  int? lastOperatorPassCount;
  ref.onDispose(() {
    permissionRecomputeTimer?.cancel();
    sessionResetScheduler.dispose();
  });

  void ifMounted(void Function() action) {
    if (!ref.mounted) {
      return;
    }
    action();
  }

  void invalidateChannelPermissionBits(Iterable<String> channelIds) {
    for (final String channelId in channelIds) {
      ref
        ..invalidate(effectiveGuildChannelPermissionBitsProvider(channelId))
        ..invalidate(channelLocalGuildChannelPermissionBitsProvider(channelId));
    }
  }

  void recomputeGuildPermissions(String guildId) {
    unawaited(
      ref
          .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
          .refreshPermissions(guildId),
    );
    unawaited(() async {
      final Iterable<String> channelIds = await ref
          .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
          .rebuildGuild(guildId);
      ifMounted(() => invalidateChannelPermissionBits(channelIds));
    }());
  }

  void flushGuildPermissionRecompute() {
    permissionRecomputeTimer = null;
    final List<String> guildIds = pendingPermissionGuildIds.toList();
    pendingPermissionGuildIds.clear();
    ifMounted(() => guildIds.forEach(recomputeGuildPermissions));
  }

  void scheduleGuildPermissionRecompute(String guildId) {
    pendingPermissionGuildIds.add(guildId);
    permissionRecomputeTimer ??= Timer(
      _kGuildPermissionsRecomputeDelay,
      flushGuildPermissionRecompute,
    );
  }

  void forgetGuildSessionState(String guildId) {
    pendingPermissionGuildIds.remove(guildId);
    ref
        .read(guildSyncProvider(readAccountUserId(ref)).notifier)
        .forget(guildId);
    ref.read(channelMemberCountCacheProvider.notifier).evictGuild(guildId);
  }

  void handleEventFailure(GatewayEvent event, Object error, StackTrace stack) {
    talker.error(
      '[Gateway] Failed to apply ${event.runtimeType}',
      error,
      stack,
    );
    if (!ref.mounted || event is TypingStartEvent) {
      return;
    }
    sessionResetScheduler.handleFailure();
  }

  void runReadyGuildSync(String? guildId) {
    ifMounted(() {
      final GuildSync guildSync = ref.read(
        guildSyncProvider(readAccountUserId(ref)).notifier,
      );
      if (guildId != null) {
        guildSync.syncIfNeeded(guildId, force: true);
      }
      final String? sideGuildId = ref.read(chatPanesProvider).sideGuildId;
      if (sideGuildId != null && sideGuildId != guildId) {
        guildSync.syncIfNeeded(sideGuildId, force: true);
      }
      guildSync.flushPending();
    });
  }

  void scheduleReadyHeavyWork(String? guildId) {
    ifMounted(() {
      if (ref.read(splashRevealCompleteProvider)) {
        runReadyGuildSync(guildId);
        return;
      }
      pendingReadyHeavyWork = (guildId: guildId);
    });
  }

  ref
    ..listen<bool>(splashRevealCompleteProvider, (_, bool complete) {
      final ({String? guildId})? pending = pendingReadyHeavyWork;
      if (!complete || pending == null) {
        return;
      }
      pendingReadyHeavyWork = null;
      runReadyGuildSync(pending.guildId);
    })
    ..listen<Set<String>>(blockedUserIdsProvider, (_, Set<String> next) {
      mentionCache.blockedUserIds = next;
    }, fireImmediately: true)
    ..listen<bool>(appUiForegroundProvider, (bool? previous, bool foreground) {
      if ((previous ?? false) &&
          !foreground &&
          ref.read(gatewayReadyProvider)) {
        unawaited(markShellCacheLive(db));
      }
    });
  void syncVoiceSessionFromStates(List<VoiceState> states) {
    final String? userId = currentUserId;
    if (userId != null) {
      for (final VoiceState vs in states) {
        if (vs.userId == userId) {
          ref
              .read(voiceSessionProvider.notifier)
              .handleSelfVoiceStateUpdate(vs);
        }
      }
    }
    final VoiceSessionState session = ref.read(voiceSessionProvider);
    if (session.isConnected && session.channelId != null) {
      final bool hasRelevantUpdate = states.any(
        (VoiceState vs) =>
            vs.channelId == session.channelId && vs.guildId == session.guildId,
      );
      if (hasRelevantUpdate) {
        ref.read(voiceSessionProvider.notifier).syncE2eeFromVoiceStates();
      }
    }
  }

  final handler = GatewayEventHandler(
    database: db,
    readStateRepository: ref.read(readStateRepositoryProvider),
    readStateWriteBatcher: ref.read(readStateWriteBatcherProvider),
    ackBatcher: ref.read(ackBatcherProvider),
    messageMentionContextCache: mentionCache,
    messageWriteBatcher: ref.read(messageWriteBatcherProvider),
    channelLastMessageIndex: ref.read(
      channelLastMessageIndexProvider(readAccountUserId(ref)),
    ),
    stageChannelIndex: ref.read(
      stageChannelIndexProvider(readAccountUserId(ref)),
    ),
    mentionFeedWriteBatcher: ref.read(mentionFeedWriteBatcherProvider),
    resolveMentionFilters: () => ref.read(mentionFiltersPreferencesProvider),
    reactionWriteBatcher: ref.read(reactionWriteBatcherProvider),
    currentUserId: currentUserId,
    isAtLiveTail: (channelId) => _ackPlacement(ref, channelId).live,
    isAutoAckActive: (channelId) => _ackPlacement(ref, channelId).auto,
    loadedTailBehindServer:
        ({
          required String channelId,
          required String messageId,
          required String? previousChannelLastMessageId,
        }) =>
            ref.mounted &&
            ref
                .read(chatPanesProvider.notifier)
                .chatFor(channelId)
                .read(chatViewModelProvider.notifier)
                .loadedTailBehindServer(
                  channelId: channelId,
                  messageId: messageId,
                  previousChannelLastMessageId: previousChannelLastMessageId,
                ),
    onReady: () => ifMounted(() {
      talker.info('[Gateway] Setting gatewayReady = true');
      if (!kReleaseMode) {
        final stats = connection.compressionStats;
        talker.info(
          '[Gateway] compression: negotiated=${stats.compressionNegotiated} frames=${stats.frames} wire=${stats.wireBytes} decompressed=${stats.decompressedBytes}',
        );
      }
      final String? recoveryGuildId = ref.read(contextualGuildIdProvider);
      ref.read(gatewayReadyProvider.notifier).setReady();
      StartupTimeline.instance.markLive();
      unawaited(markShellCacheLive(db));
      ref.read(guildSyncProvider(readAccountUserId(ref)).notifier).clearAll();
      unawaited(
        ref
            .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
            .revalidate(),
      );
      clearGuildRolesPrefetchState();
      clearVoiceParticipantUsersCache(ref);
      ref
          .read(memberListViewportProvider(readAccountUserId(ref)).notifier)
          .clearSession();
      ref
          .read(
            memberListDesiredRangesProvider(readAccountUserId(ref)).notifier,
          )
          .clearAll();
      ref
          .read(memberListUpdateBatcherProvider(readAccountUserId(ref)))
          .clearAll();
      ref
          .read(threadMemberListsProvider(readAccountUserId(ref)).notifier)
          .clearAll();
      ref.read(channelMemberCountCacheProvider.notifier).clearAll();
      scheduleReadyHeavyWork(recoveryGuildId);
      ref.read(gatewaySessionRecoveryProvider.notifier).bump();
      ref.read(gatewayFullRecoveryProvider.notifier).bump();
      ref.read(pendingPushNotificationPathProvider.notifier).flushIfReady();
      ref.read(favoritesCopiesProvider.notifier).start();
      ref.read(bookmarkItemsProvider.notifier).invalidate();
      forgetSavedStateChecks(db);
      unawaited(
        ref
            .read(messageRepositoryProvider)
            .preloadMissingDmPreviews()
            .catchError((Object error, StackTrace stack) {
              talker.warning(
                '[Gateway] DM preview preload failed',
                error,
                stack,
              );
            }),
      );
    }),
    onResumed: () => ifMounted(() {
      talker.info('[Gateway] RESUMED, light recovery');
      ref.read(gatewayReadyProvider.notifier).setReady();
      unawaited(markShellCacheLive(db));
      ref.read(gatewaySessionRecoveryProvider.notifier).bump();
      ref.read(pendingPushNotificationPathProvider.notifier).flushIfReady();
      forgetSavedStateChecks(db);
      ref.read(voiceSessionProvider.notifier).handleGatewayResumed();
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .handleResumed();
    }),
    onTypingStart: (channelId, userId) => ifMounted(() {
      ref
          .read(typingIndicatorsProvider(readAccountUserId(ref)).notifier)
          .addTyping(channelId, userId);
    }),
    onTypingClear: (channelId, userId) => ifMounted(() {
      ref
          .read(typingIndicatorsProvider(readAccountUserId(ref)).notifier)
          .removeTyping(channelId, userId);
    }),
    onVoiceStateUpdate: (voiceState) => ifMounted(() {
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .update(voiceState);
      ref
          .read(voiceSessionProvider.notifier)
          .handleSelfVoiceStateUpdate(voiceState);
      final VoiceSessionState session = ref.read(voiceSessionProvider);
      if (session.isConnected &&
          session.channelId != null &&
          voiceState.channelId == session.channelId &&
          voiceState.guildId == session.guildId) {
        ref.read(voiceSessionProvider.notifier).syncE2eeFromVoiceStates();
      }
    }),
    onVoiceStatesBulk: (states) => ifMounted(() {
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .updateBulk(states);
      syncVoiceSessionFromStates(states);
    }),
    onPassiveVoiceStates: (states) => ifMounted(() {
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .updateBulk(states);
    }),
    onGuildVoiceStatesSnapshot: (guildId, states) => ifMounted(() {
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .replaceGuild(guildId, states);
      syncVoiceSessionFromStates(states);
    }),
    onGuildVoiceEnded: (guildId, {required unavailable}) => ifMounted(() {
      final VoiceSession voice = ref.read(voiceSessionProvider.notifier);
      if (unavailable && voice.handleGuildUnavailable(guildId)) {
        return;
      }
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .replaceGuild(guildId, const <VoiceState>[]);
      voice.handleGuildDeleted(guildId);
    }),
    onGatewayError: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleGatewayError(event);
    }),
    onVoiceServerUpdate: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleVoiceServerUpdate(event);
    }),
    onVoiceServerP2pUpdate: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleVoiceServerP2pUpdate(event);
    }),
    onVoiceServerFluxerUpdate: (event) => ifMounted(() {
      ref
          .read(voiceSessionProvider.notifier)
          .handleVoiceServerFluxerUpdate(event);
    }),
    onStreamCreate: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleStreamCreate(event);
    }),
    onStreamServerUpdate: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleStreamServerUpdate(event);
    }),
    onStreamDelete: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleStreamDelete(event);
    }),
    onVoiceSignal: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleVoiceSignal(event);
    }),
    onStageChannelsReady: ({required supported, required guilds}) =>
        ifMounted(() {
          ref
              .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
              .handleReady(supported: supported, guilds: guilds);
          ref
              .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
              .handleReady();
          ref
              .read(afkChannelsProvider(readAccountUserId(ref)).notifier)
              .replaceAll(guilds);
        }),
    onStageGuildCreate: (guild) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .handleGuildCreate(guild);
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .handleGuildCreate(guild.guild.id);
      ref
          .read(afkChannelsProvider(readAccountUserId(ref)).notifier)
          .update(guild.guild);
      final StageWatches watches = ref.read(stageWatchesProvider.notifier);
      scheduleMicrotask(() => watches.resendGuild(guild.guild.id));
    }),
    onStageGuildUpdate: (guild) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .handleGuildUpdate(guild);
      ref
          .read(afkChannelsProvider(readAccountUserId(ref)).notifier)
          .update(guild);
    }),
    onStageGuildDelete: (guildId) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .handleGuildDelete(guildId);
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .handleGuildDelete(guildId);
      ref
          .read(afkChannelsProvider(readAccountUserId(ref)).notifier)
          .remove(guildId);
    }),
    onStageChannelDelete: (channelId) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .handleChannelDelete(channelId);
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .handleChannelDelete(channelId);
    }),
    onStageChannelCreate: (channelId) => ifMounted(() {
      unawaited(
        ref
            .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
            .refreshInstance(channelId),
      );
    }),
    onStageVoiceStateNoted: (voiceState) => ifMounted(() {
      final String? channelId = voiceState.channelId;
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .noteVoiceState(
            voiceState,
            selfModerator:
                channelId != null &&
                voiceState.userId == readAccountUserId(ref) &&
                ref
                    .read(stageChannelIndexProvider(readAccountUserId(ref)))
                    .isStage(channelId) &&
                ref.read(stagePermissionsProvider(channelId)).canModerate,
          );
    }),
    onStageInstanceUpsert: (instance) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .upsertInstance(instance);
    }),
    onStageInstanceDelete: (instance) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .deleteInstance(id: instance.id, channelId: instance.channelId);
    }),
    onStageCounts: (guildId, counts) => ifMounted(() {
      ref
          .read(stageChannelsProvider(readAccountUserId(ref)).notifier)
          .applyPassiveCounts(guildId, counts);
    }),
    onStageAudienceListUpdate: (event) => ifMounted(() {
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .apply(event);
    }),
    onStageVoiceStatesSync: (guildId, channelId, states) => ifMounted(() {
      final String? currentUserId = ref.read(currentUserIdProvider);
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .syncStageChannel(
            guildId: guildId,
            channelId: channelId,
            states: states,
            currentUserId: currentUserId,
          );
    }),
    onVoiceJoinQueued: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleVoiceJoinQueued(event);
    }),
    onCallCreate: (event) => ifMounted(() {
      ref
          .read(activeCallsProvider(readAccountUserId(ref)).notifier)
          .createCall(
            event.channelId,
            messageId: event.messageId,
            region: event.region,
            ringing: event.ringing,
          );
      final List<VoiceState>? voiceStates = event.voiceStates;
      if (voiceStates != null) {
        ref
            .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
            .replacePrivateChannel(event.channelId, voiceStates);
      }
    }),
    onCallUpdate: (event) => ifMounted(() {
      ref
          .read(activeCallsProvider(readAccountUserId(ref)).notifier)
          .updateCall(
            event.channelId,
            messageId: event.messageId,
            region: event.region,
            ringing: event.ringing,
          );
      final List<VoiceState>? voiceStates = event.voiceStates;
      if (voiceStates != null) {
        ref
            .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
            .replacePrivateChannel(event.channelId, voiceStates);
      }
      if (event.ringing == null) {
        final String? uid = ref.read(currentUserIdProvider);
        final bool userJoinedOnAnotherDevice =
            uid != null &&
            (voiceStates?.any((VoiceState vs) => vs.userId == uid) ?? false);
        if (userJoinedOnAnotherDevice) {
          final VoiceSessionState voice = ref.read(voiceSessionProvider);
          final bool onThisDevice =
              voice.isInVoice && voice.channelId == event.channelId;
          if (!onThisDevice) {
            ref
                .read(activeCallsProvider(readAccountUserId(ref)).notifier)
                .removeUserFromPendingRing(
                  channelId: event.channelId,
                  userId: uid,
                );
          }
        }
      }
    }),
    onCallDelete: (channelId) => ifMounted(() {
      ref
          .read(activeCallsProvider(readAccountUserId(ref)).notifier)
          .deleteCall(channelId);
      ref
          .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
          .replacePrivateChannel(channelId, const <VoiceState>[]);
      ref
          .read(
            outgoingVoiceCallInitiatorProvider(readAccountUserId(ref)).notifier,
          )
          .clearChannel(channelId);
    }),
    onGuildPermissionsChanged: (guildId) =>
        ifMounted(() => scheduleGuildPermissionRecompute(guildId)),
    onGuildPermissionsEvict: (guildId, channelIds) => ifMounted(() {
      pendingPermissionGuildIds.remove(guildId);
      ref
          .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
          .evict(guildId);
      ref
          .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
          .evictChannels(channelIds);
      invalidateChannelPermissionBits(channelIds);
    }),
    onGuildRemove: (guildId) => ifMounted(() {
      forgetGuildSessionState(guildId);
      ref.read(bookmarkItemsProvider.notifier).markGuildGone(guildId);
      DrawerNavigationCoordinator.leaveDeletedGuild(ref.container, guildId);
    }),
    onThreadGuildsReady: (active, unavailable) => ifMounted(() {
      ref
          .read(threadGuildsProvider(readAccountUserId(ref)).notifier)
          .handleReady(active, unavailable);
    }),
    onGuildThreadsActive: (guildId, {required active}) => ifMounted(() {
      ref
          .read(threadGuildsProvider(readAccountUserId(ref)).notifier)
          .setActive(guildId, active: active);
    }),
    onChannelPermissionChanged: (channelId) => ifMounted(() {
      unawaited(
        ref
            .read(
              channelPermissionCacheProvider(readAccountUserId(ref)).notifier,
            )
            .rebuildChannel(channelId),
      );
      ref
        ..invalidate(effectiveGuildChannelPermissionBitsProvider(channelId))
        ..invalidate(channelLocalGuildChannelPermissionBitsProvider(channelId));
    }),
    onChannelDelete: (channelId) => ifMounted(() {
      ref
          .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
          .evictChannel(channelId);
      invalidateChannelPermissionBits(<String>[channelId]);
      ref.read(voiceSessionProvider.notifier).handleChannelDeleted(channelId);
      for (final ProviderContainer chat
          in ref.read(chatPanesProvider.notifier).all) {
        chat.read(chatViewModelProvider.notifier).forgetChannel(channelId);
      }
      ref.read(slowmodeTrackerProvider.notifier).clearChannel(channelId);
      ref.read(bookmarkItemsProvider.notifier).markChannelGone(channelId);
      DrawerNavigationCoordinator.leaveDeletedChannel(ref.container, channelId);
    }),
    onPermissionsClearAll: () => ifMounted(() => clearAllPermissionCaches(ref)),
    onMessageCreate: (MessageCreateDispatch dispatch) => ifMounted(() {
      final MessageResponseSchema message = dispatch.event.message;
      final AbandonedMessageSends abandoned = ref.read(
        abandonedMessageSendsProvider.notifier,
      );
      if (abandoned.isAbandoned(message.nonce)) {
        unawaited(
          abandoned.reclaim(
            nonce: message.nonce!,
            channelId: message.channelId,
            messageId: message.id,
          ),
        );
        return;
      }
      messageBus.emit(
        MessageCreated(event: dispatch.event, snapshot: dispatch.snapshot),
      );
    }),
    onMessageUpdate: (event, {required bool mentionsCurrentUser}) =>
        ifMounted(() {
          messageBus.emit(
            MessageUpdated(event, mentionsCurrentUser: mentionsCurrentUser),
          );
        }),
    onMessageDelete: (event) => ifMounted(() {
      ref.read(bookmarkItemsProvider.notifier).markMessagesGone(<String>[
        event.messageId,
      ]);
      messageBus.emit(MessageDeleted(event));
    }),
    onMessageDeleteBulk: (event) => ifMounted(() {
      ref.read(bookmarkItemsProvider.notifier).markMessagesGone(event.ids);
      messageBus.emit(MessagesDeletedBulk(event));
    }),
    onMessageReactionChange: (channelId, messageId, {reactionsJson}) =>
        ifMounted(() {
          messageBus.emit(
            MessageReactionsChanged(
              channelId: channelId,
              messageId: messageId,
              reactionsJson: reactionsJson,
            ),
          );
        }),
    onMessagePollChange: (channelId, messageId, poll) => ifMounted(() {
      messageBus.emit(
        MessagePollChanged(
          channelId: channelId,
          messageId: messageId,
          poll: poll,
        ),
      );
    }),
    onPollOwnVotes: (channelId, messageId, answerIds) => ifMounted(() {
      unawaited(
        ref
            .read(pollVotesProvider)
            .handleOwnVotes(
              channelId: channelId,
              messageId: messageId,
              answerIds: answerIds,
            ),
      );
    }),
    onPollAnswerlessVotes: (channelId, messageId, {required int change}) =>
        ifMounted(() {
          unawaited(
            ref
                .read(pollVotesProvider)
                .handleAnswerlessVotes(
                  channelId: channelId,
                  messageId: messageId,
                  change: change,
                ),
          );
        }),
    onOwnMessageCreated: (channelId, sentAt) => ifMounted(() {
      for (final ProviderContainer chat
          in ref.read(chatPanesProvider.notifier).all) {
        chat
            .read(chatViewModelProvider.notifier)
            .clearStickyUnreadFor(channelId);
      }
      ref
          .read(slowmodeTrackerProvider.notifier)
          .updateSendTimestamp(channelId, sentAt);
      unawaited(
        ref.read(slowmodeSyncProvider.notifier).fetchIfNeeded(channelId),
      );
    }),
    onMessageAcked: (channelId, {required manual}) => ifMounted(() {
      for (final ProviderContainer chat
          in ref.read(chatPanesProvider.notifier).all) {
        chat
            .read(chatViewModelProvider.notifier)
            .applyExternalAck(channelId, manual: manual);
      }
    }),
    onRelationshipsChanged: () => ifMounted(() {
      for (final ProviderContainer chat
          in ref.read(chatPanesProvider.notifier).all) {
        unawaited(
          chat
              .read(chatViewModelProvider.notifier)
              .recomputeMentionsAfterRelationshipChange(),
        );
      }
    }),
    onAuthSessionChange: (event) => ifMounted(() {
      final String? newToken = event.newToken;
      if (newToken != null && newToken.isNotEmpty && currentUserId != null) {
        connection.setToken(newToken);
        ref.read(fluxerAuthTokenProvider.notifier).setToken(newToken);
        unawaited(
          ref
              .read(authRepositoryProvider)
              .persistRotatedToken(userId: currentUserId, token: newToken),
        );
      }
    }),
    onAuthSessionIdHashChanged: (idHash) => ifMounted(() {
      ref.read(currentAuthSessionIdHashProvider.notifier).update(idHash);
    }),
    onStaticClientSessionId: (sessionId) => ifMounted(() {
      ref.read(staticClientSessionIdProvider.notifier).update(sessionId);
    }),
    onConnectionsUpdate: (connections) => ifMounted(() {
      ref
          .read(connectionsViewModelProvider(readAccountUserId(ref)).notifier)
          .setConnections(connections);
    }),
    onWebauthnCredentialsUpdate: (credentials) => ifMounted(() {
      ref
          .read(
            webauthnCredentialsViewModelProvider(
              readAccountUserId(ref),
            ).notifier,
          )
          .setCredentials(credentials);
    }),
    isCacheOwnedBy: (String userId) async =>
        ref.mounted && await isShellCacheTrusted(db, userId),
    onSessionChanging: () => ifMounted(() {
      ref.read(syncedPreferencesStoreProvider).markSessionChanging();
    }),
    onUserSettingsHydrate: (settings) => ifMounted(() {
      unawaited(_handleUserSettingsHydrate(ref, settings));
    }),
    onCurrentUserUpdate: (UserPrivateResponse user) => ifMounted(() {
      _applyCurrentUserUpdate(ref, user);
    }),
    onUnavailableGuildsReady: (unavailableGuilds, guilds) => ifMounted(() {
      ref
          .read(guildAvailabilityProvider.notifier)
          .loadFromReady(unavailableGuilds);
      ref.read(guildDegradedProvider.notifier).loadFromReady(guilds);
    }),
    onGuildAvailabilityChanged:
        (guildId, {required unavailable, unavailableHidden = false}) =>
            ifMounted(() {
              if (unavailable) {
                forgetGuildSessionState(guildId);
              }
              ref
                  .read(guildAvailabilityProvider.notifier)
                  .handleGuildAvailability(
                    guildId,
                    unavailable: unavailable,
                    unavailableHidden: unavailableHidden,
                  );
            }),
    onGuildAvailable: (guildId, {required synced}) => ifMounted(() {
      ref.read(guildAvailabilityProvider.notifier).setGuildAvailable(guildId);
      ref.read(voiceSessionProvider.notifier).handleGuildAvailable(guildId);
      if (!synced && ref.read(activeGuildIdProvider) == guildId) {
        ref
            .read(guildSyncProvider(readAccountUserId(ref)).notifier)
            .syncIfNeeded(guildId, force: true);
      }
    }),
    onMembersChunk: (guildId, userIds, {required chunkCount, nonce}) =>
        ifMounted(() {
          ref
              .read(guildMemberChunkWaiterProvider)
              .notifyChunk(
                nonce: nonce,
                chunkCount: chunkCount,
                userIds: userIds,
              );
          unawaited(
            ref
                .read(memberCacheEvictorProvider)
                .evictIfNeeded(
                  guildId: guildId,
                  protectedUserIds: collectProtectedMemberUserIds(
                    ref: ref,
                    guildId: guildId,
                  ),
                ),
          );
        }),
    onGuildMembersSeen: (guildId, userIds) => ifMounted(() {
      ref
          .read(guildMemberHydrationServiceProvider)
          .clearNonMembers(guildId, userIds);
    }),
    onMemberListUpdate: (event) => ifMounted(() {
      ref
          .read(memberListUpdateBatcherProvider(readAccountUserId(ref)))
          .enqueue(event);
    }),
    onChannelMemberCountsUpdate: (event) => ifMounted(() {
      ref
          .read(channelMemberCountCacheProvider.notifier)
          .applyUpdates(event.counts);
    }),
    onGuildBanAdd: (guildId, userId) => ifMounted(() {
      ref.read(knownGuildBansProvider.notifier).noteBan(guildId, userId);
    }),
    onGuildBanRemove: (guildId, userId) => ifMounted(() {
      ref.read(knownGuildBansProvider.notifier).noteUnban(guildId, userId);
    }),
    onWebhooksUpdate: (guildId, channelId) => ifMounted(() {
      ref
          .read(webhookLiveRefreshProvider.notifier)
          .markUpdated(guildId: guildId, channelId: channelId);
    }),
    onSoundboardEvent: (event) =>
        ifMounted(() => handleSoundboardEvent(ref.container, event)),
    onEntranceSoundPlay: (event) => ifMounted(() {
      ref.read(voiceSessionProvider.notifier).handleEntranceSoundPlay(event);
    }),
    resolveParentThreadActor: (String guildId, String parentId) => ref.mounted
        // One-off snapshot; read does not retain the autoDispose family.
        // ignore: riverpod_lint/only_use_keep_alive_inside_keep_alive
        ? ref.read(parentThreadActorProvider(guildId, parentId))
        : null,
    openChannelIds: () => ref.mounted
        ? <String>{
            ?ref.read(activeChannelIdProvider),
            ?ref.read(chatPanesProvider).sideChannelId,
          }
        : const <String>{},
    onThreadMemberListUpdate: (event) => ifMounted(() {
      ref
          .read(threadMemberListsProvider(readAccountUserId(ref)).notifier)
          .apply(event);
    }),
    onForumUnreads: (event) => ifMounted(() {
      ref.read(forumPostUnreadsProvider.notifier).apply(event);
    }),
    onGuildChannelUpdated: (channelId) => ifMounted(() {
      unawaited(
        ref.read(voiceSessionProvider.notifier).handleChannelUpdated(channelId),
      );
    }),
    onFavoritesReady: (state) => ifMounted(() {
      ref.read(favoriteItemsProvider.notifier).handleReady(state);
    }),
    onFavoriteItemCreate: (event) => ifMounted(() {
      ref
          .read(favoriteItemsProvider.notifier)
          .handleItemCreate(event.item, event.version, event.nonce);
    }),
    onFavoriteItemsChange: (items, version) => ifMounted(() {
      ref
          .read(favoriteItemsProvider.notifier)
          .handleItemsUpdate(items, version);
    }),
    onFavoriteItemDelete: (event) => ifMounted(() {
      ref
          .read(favoriteItemsProvider.notifier)
          .handleItemDelete(event.itemIds, event.version);
    }),
    onFavoritesStateUpdate: (event) => ifMounted(() {
      ref
          .read(favoriteItemsProvider.notifier)
          .handleStateUpdate(event.state, resync: event.resync);
    }),
    onSavedMessageItemCreate: (item) => ifMounted(() {
      ref.read(bookmarkItemsProvider.notifier).upsert(item);
    }),
    onSavedMessageItemUpdate: (item) => ifMounted(() {
      ref.read(bookmarkItemsProvider.notifier).replace(item);
    }),
    onSavedMessageItemDelete: (event) => ifMounted(() {
      final BookmarkItemsNotifier bookmarks = ref.read(
        bookmarkItemsProvider.notifier,
      );
      if (event.resync) {
        bookmarks.invalidate();
        forgetSavedStateChecks(db);
      } else {
        bookmarks.removeIds(event.itemIds);
      }
    }),
    onOperatorPassUpdate: (passes) => ifMounted(() {
      final int? previousCount = lastOperatorPassCount;
      lastOperatorPassCount = passes.count;
      ref.invalidate(operatorPassSettingsProvider);
      if (previousCount != passes.count) {
        unawaited(ref.read(currentUserFullProfileProvider.notifier).refresh());
      }
    }),
    resolveCurrentUserId: () =>
        ref.mounted ? ref.read(currentUserIdProvider) : null,
    onGuildDegradedChanged: (guildId, {required degraded}) => ifMounted(() {
      ref
          .read(guildDegradedProvider.notifier)
          .setDegraded(guildId, degraded: degraded);
    }),
  );

  final dispatcher = GatewayEventDispatcher(
    onEvent: (GatewayEvent event) {
      if (event is ReadyEvent) {
        sessionResetScheduler.handleSessionStarted();
      }
      return handler.handle(event);
    },
    onFlushWriteBatchers: ref.read(gatewayWriteBatcherFlushAllProvider),
    onEventFailed: handleEventFailure,
  );

  final subscription = connection.events.listen(
    dispatcher.dispatch,
    onError: (Object error) {
      talker.error('[Gateway] Event stream error: $error');
    },
  );

  ref.onDispose(() {
    handler.dispose();
    unawaited(subscription.cancel());
    unawaited(dispatcher.dispose());
  });
  return subscription;
}

Future<void> _handleUserSettingsHydrate(
  Ref ref,
  UserSettingsResponse settings,
) async {
  if (!ref.mounted) {
    return;
  }
  final notifier = ref.read(themePreferenceProvider.notifier);
  final store = ref.read(syncedPreferencesStoreProvider);
  final int accountGeneration = store.accountGeneration;
  await store.hydrateFromUserSettings(
    settings,
    themeCustomizationApplier: notifier.applySyncedThemeCustomization,
  );
  if (!ref.mounted || store.accountGeneration != accountGeneration) {
    return;
  }
  await notifier.applyServerSettings(settings);
}

void _applyCurrentUserUpdate(Ref ref, UserPrivateResponse user) {
  final String? userId = ref.read(currentUserIdProvider);
  if (userId == null || user.id != userId) {
    return;
  }
  unawaited(saveAccountProfile(ref, user));
  final UserPrivateResponse? previous = ref.read(
    currentUserPrivateReadProvider(readAccountUserId(ref)),
  );
  ref
      .read(currentUserPrivateReadProvider(readAccountUserId(ref)).notifier)
      .apply(user);
  if (!_currentUserPremiumChanged(previous, user)) {
    return;
  }
  unawaited(
    ref.read(premiumSettingsStateProvider.notifier).refresh(silent: true),
  );
}

bool _currentUserPremiumChanged(
  UserPrivateResponse? previous,
  UserPrivateResponse next,
) {
  if (previous == null) {
    return _userHasPremium(next);
  }
  return previous.premiumType != next.premiumType ||
      previous.premiumPerksDisabled != next.premiumPerksDisabled ||
      previous.premiumWillCancel != next.premiumWillCancel ||
      previous.premiumUntil != next.premiumUntil ||
      previous.premiumSince != next.premiumSince ||
      previous.premiumGraceEndsAt != next.premiumGraceEndsAt ||
      previous.premiumBillingCycle != next.premiumBillingCycle ||
      previous.premiumLifetimeSequence != next.premiumLifetimeSequence ||
      previous.hasEverPurchased != next.hasEverPurchased ||
      !_sameTraits(previous.traits, next.traits);
}

bool _userHasPremium(UserPrivateResponse user) {
  final UserPremiumTypes? type = user.premiumType;
  return (type != null && type != UserPremiumTypes.none) ||
      user.premiumPerksDisabled ||
      user.traits.contains('premium');
}

({bool live, bool auto}) _ackPlacement(Ref ref, String channelId) {
  if (!ref.mounted) {
    return (live: false, auto: false);
  }
  final ProviderContainer? pane = ref
      .read(chatPanesProvider.notifier)
      .showing(channelId);
  if (pane == null) {
    return (live: false, auto: false);
  }
  final chat = pane.read(chatViewModelProvider);
  if (chat.channelId != channelId) {
    return (live: false, auto: false);
  }
  final ChatReadViewportState viewport = pane.read(chatReadViewportProvider);
  final bool live = isAtLiveTail(
    viewport: viewport,
    channelId: channelId,
    hasMoreNewerMessages: chat.hasMoreNewerMessages,
    currentTailId: newestServerBackedMessageId(chat.messages),
  );
  final bool windowSettled =
      !chat.isLoading &&
      !chat.isSyncingMessages &&
      !pane.read(chatViewModelProvider.notifier).resyncPending;
  return (live: live, auto: live && windowSettled && viewport.canAutoAck);
}

bool _sameTraits(List<String> previous, List<String> next) {
  final Set<String> before = previous.toSet();
  final Set<String> after = next.toSet();
  return before.length == after.length && before.containsAll(after);
}
