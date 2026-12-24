import 'dart:async';

import 'package:drift/drift.dart' show CancellationException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/audio/message_notification_sfx_scheduler.dart';
import 'package:fluxer_app/core/audio/notification_sound_cooldown.dart';
import 'package:fluxer_app/core/audio/sound_effect_policy.dart';
import 'package:fluxer_app/core/desktop/window/main_window.dart';
import 'package:fluxer_app/core/desktop/window/window_focus_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/obscuring_overlay_tracker_provider.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/services/message_notification_sfx_gate.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';
import 'package:fluxer_app/features/settings/utils/sound/volume_utils.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fluxer_sfx_provider.g.dart';

bool _soundEffectAllowed(Ref ref, String soundType) {
  if (ref.read(streamerModeProvider).shouldDisableSounds) {
    return false;
  }
  return shouldPlaySoundEffect(
    notificationsEnabled: ref
        .read(notificationPreferencesProvider)
        .notificationsEnabled,
    soundPrefs: ref.read(soundPreferencesProvider),
    soundType: soundType,
  );
}

void _playConfiguredSfx(Ref ref, FluxerSfxClip clip) {
  if (ref.read(streamerModeProvider).shouldDisableSounds) {
    return;
  }
  unawaited(
    playFluxerSoundEffect(
      prefs: ref.read(soundPreferencesProvider),
      sfx: ref.read(fluxerSfxProvider),
      clip: clip,
      notificationsEnabled: ref
          .read(notificationPreferencesProvider)
          .notificationsEnabled,
    ),
  );
}

void _dropDisallowedPendingSfx(
  Ref ref,
  MessageNotificationSfxScheduler scheduler,
  NotificationSoundCooldownTracker cooldown,
) {
  final FluxerSfxClip? pending = scheduler.pendingClip;
  if (pending == null) {
    return;
  }
  final String? soundType = soundTypeForFluxerSfxClip(pending);
  if (soundType == null || !_soundEffectAllowed(ref, soundType)) {
    scheduler.dropPending();
    cooldown.dropPending();
  }
}

bool _messageSfxForeground(Ref ref) =>
    isFluxerDesktopOs || ref.read(appUiForegroundProvider);

FluxerSfxClip _clipForKind(MessageNotificationSfxClipKind kind) {
  return switch (kind) {
    MessageNotificationSfxClipKind.message => FluxerSfxClip.message,
    MessageNotificationSfxClipKind.directMessage => FluxerSfxClip.directMessage,
    MessageNotificationSfxClipKind.sameChannelMessage =>
      FluxerSfxClip.sameChannelMessage,
  };
}

void _scheduleMessageNotificationSfx({
  required Ref ref,
  required MessageNotificationSfxScheduler scheduler,
  required NotificationSoundCooldownTracker cooldown,
  required MessageNotificationSfxPlayRequest request,
  required String channelId,
  required bool mentionsCurrentUser,
}) {
  if (!_soundEffectAllowed(ref, request.clipKind.soundSettingsKey)) {
    return;
  }
  if (request.clipKind == MessageNotificationSfxClipKind.sameChannelMessage) {
    cooldown.reset(channelId);
  } else if (!cooldown.queue(
    channelId,
    nowMs: DateTime.now().millisecondsSinceEpoch,
    cooldownMs: mentionsCurrentUser
        ? 0
        : ref.read(notificationPreferencesProvider).soundCooldownMs,
  )) {
    return;
  }
  final FluxerSfxClip clip = _clipForKind(request.clipKind);
  scheduler.schedule(
    clip: clip,
    play: (FluxerSfxClip scheduledClip) {
      if (!_messageSfxForeground(ref)) {
        cooldown.dropPending();
        return;
      }
      cooldown.commitPending(nowMs: DateTime.now().millisecondsSinceEpoch);
      _playConfiguredSfx(ref, scheduledClip);
    },
  );
}

Future<void> _playBestEffortMessageSfxAfterCancellation({
  required Ref ref,
  required MessageCreated evt,
  required MessageNotificationSfxDeduper deduper,
  required MessageNotificationSfxScheduler scheduler,
  required NotificationSoundCooldownTracker cooldown,
}) async {
  final String? uid = ref.read(currentUserIdProvider);
  if (uid == null || !_messageSfxForeground(ref)) {
    return;
  }
  try {
    final MessageNotificationSfxPlayRequest? request =
        await FluxerMessageNotificationSfxEvaluator.evaluateFromSnapshot(
          message: evt.event.message,
          snapshot: evt.snapshot,
          currentUserId: uid,
          blockedUserIds: const <String>{},
          selfIsDnd: false,
          deduper: deduper,
          foreground: true,
          viewingChannel: false,
          hasObscuringOverlay: false,
        );
    if (request == null) {
      return;
    }
    _scheduleMessageNotificationSfx(
      ref: ref,
      scheduler: scheduler,
      cooldown: cooldown,
      request: request,
      channelId: evt.event.message.channelId,
      mentionsCurrentUser: evt.snapshot.mentionsCurrentUser,
    );
  } on CancellationException {
    // Ignore any errors
  }
}

@Riverpod(keepAlive: true)
FluxerSFX fluxerSfx(Ref ref) {
  final FluxerSFX sfx = FluxerSFX();
  ref.onDispose(() {
    unawaited(sfx.dispose());
  });
  return sfx;
}

@Riverpod(keepAlive: true)
void fluxerMessageSfxBinding(Ref ref) {
  final MessageNotificationSfxDeduper deduper = MessageNotificationSfxDeduper(
    capacity: 500,
  );
  final MessageNotificationSfxScheduler scheduler =
      MessageNotificationSfxScheduler(
        cooldownMsForClip: (FluxerSfxClip clip) {
          if (clip == FluxerSfxClip.sameChannelMessage) {
            return 2000;
          }
          return null;
        },
      );
  final NotificationSoundCooldownTracker cooldown =
      NotificationSoundCooldownTracker();
  ref.onDispose(scheduler.dispose);
  void refreshQueuedSfx() {
    _dropDisallowedPendingSfx(ref, scheduler, cooldown);
  }

  void resetViewedChannelCooldown() {
    if (!_messageSfxForeground(ref) ||
        (isFluxerDesktopOs && !isDesktopMainWindowFocused())) {
      return;
    }
    for (final String channelId
        in ref.read(chatPanesProvider.notifier).onScreenChannelIds) {
      cooldown.reset(channelId);
    }
  }

  ref
    ..listen(soundPreferencesProvider, (_, _) => refreshQueuedSfx())
    ..listen(notificationPreferencesProvider, (_, _) => refreshQueuedSfx())
    ..listen<bool>(appUiForegroundProvider, (_, bool foreground) {
      if (!foreground && !isFluxerDesktopOs) {
        scheduler.dropPending();
        cooldown.dropPending();
      }
      if (foreground) {
        resetViewedChannelCooldown();
      }
    })
    ..listen<String?>(
      activeChannelIdProvider,
      (_, _) => resetViewedChannelCooldown(),
    )
    ..listen<(String?, bool, bool)>(
      chatPanesProvider.select(
        (ChatPanesState state) =>
            (state.sideChannelId, state.sideHidden, state.mainHidden),
      ),
      (_, _) => resetViewedChannelCooldown(),
    );
  if (isFluxerDesktopOs) {
    ref.listen<bool>(desktopWindowFocusedProvider, (_, bool focused) {
      if (focused) {
        resetViewedChannelCooldown();
      }
    });
  }
  final StreamSubscription<MessageRealtimeEvent> sub = ref
      .read(messageRealtimeBusProvider)
      .stream
      .listen((MessageRealtimeEvent evt) async {
        if (evt is! MessageCreated) {
          return;
        }
        try {
          final String? uid = ref.read(currentUserIdProvider);
          if (uid == null) {
            return;
          }
          final bool selfDnd = isPresenceDoNotDisturb(
            ref.read(userSettingsStatusProvider)?.status,
          );
          final bool foreground = _messageSfxForeground(ref);
          final String? activeCh = ref
              .read(chatPanesProvider.notifier)
              .onScreenOrNull(evt.event.message.channelId);
          final MessageNotificationSfxPlayRequest? request =
              await FluxerMessageNotificationSfxEvaluator.evaluateFromSnapshot(
                message: evt.event.message,
                snapshot: evt.snapshot,
                currentUserId: uid,
                blockedUserIds: ref.read(blockedUserIdsProvider),
                selfIsDnd: selfDnd,
                deduper: deduper,
                foreground: foreground,
                viewingChannel:
                    activeCh != null &&
                    activeCh == evt.event.message.channelId &&
                    (!isFluxerDesktopOs || isDesktopMainWindowFocused()),
                hasObscuringOverlay: ref.read(hasObscuringOverlayProvider),
              );
          if (request == null) {
            return;
          }
          _scheduleMessageNotificationSfx(
            ref: ref,
            scheduler: scheduler,
            cooldown: cooldown,
            request: request,
            channelId: evt.event.message.channelId,
            mentionsCurrentUser: evt.snapshot.mentionsCurrentUser,
          );
        } on CancellationException {
          await _playBestEffortMessageSfxAfterCancellation(
            ref: ref,
            evt: evt,
            deduper: deduper,
            scheduler: scheduler,
            cooldown: cooldown,
          );
        }
      });
  ref.onDispose(sub.cancel);
}

@Riverpod(keepAlive: true)
void fluxerSfxIncomingRingBinding(Ref ref) {
  final FluxerSFX sfx = ref.read(fluxerSfxProvider);
  bool isIncomingRingPlaying = false;
  int incomingRingStarts = 0;
  final bool isNativeVoiceCallKitPlatform = isFluxerNativeMobileOs;
  void syncIncomingRingLoop() {
    final List<String> pending = ref.read(
      pendingIncomingVoiceChannelIdsProvider,
    );
    final bool isForeground = ref.read(appUiForegroundProvider);
    final bool shouldPlay = shouldPlayIncomingVoiceRingSfx(
      isNativeVoiceCallKitPlatform: isNativeVoiceCallKitPlatform,
      isForeground: isForeground,
      hasPendingIncoming: pending.isNotEmpty,
    );
    final SoundPreferencesState soundPrefs = ref.read(soundPreferencesProvider);
    final bool soundEnabled = shouldPlaySoundEffect(
      soundPrefs: soundPrefs,
      soundType: kSoundTypeIncomingRing,
    );
    if (shouldPlay && soundEnabled) {
      final double volume = computeEffectiveSfxVolume(
        prefs: soundPrefs,
        soundType: kSoundTypeIncomingRing,
      );
      incomingRingStarts++;
      unawaited(() async {
        final bool started = await sfx.startLoop(
          FluxerSfxClip.incomingRing,
          volume: volume,
        );
        incomingRingStarts--;
        if (started) {
          isIncomingRingPlaying = true;
        }
      }());
      return;
    }
    if (!isIncomingRingPlaying && incomingRingStarts == 0) {
      return;
    }
    isIncomingRingPlaying = false;
    unawaited(sfx.stopLoop());
  }

  ref
    ..listen<List<String>>(pendingIncomingVoiceChannelIdsProvider, (_, _) {
      syncIncomingRingLoop();
    }, fireImmediately: true)
    ..listen<bool>(appUiForegroundProvider, (_, _) {
      syncIncomingRingLoop();
    })
    ..listen(soundPreferencesProvider, (_, _) {
      syncIncomingRingLoop();
    });
}
