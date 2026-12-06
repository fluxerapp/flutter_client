import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/tap_handler.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_invite_prompt.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_signal.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_requests.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_raise_hand_lines_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_welcome_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_session_effects_provider.g.dart';

@riverpod
StageSessionRole? stageSessionRole(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return null;
  }
  final VoiceState? self = ref.watch(
    stageSelfStateProvider(stage.guildId, stage.channelId),
  );
  return self == null
      ? null
      : (
          guildId: stage.guildId,
          channelId: stage.channelId,
          role: resolveStageRole(self),
        );
}

@riverpod
StageInvitePrompt? stageInvitePrompt(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return null;
  }
  final VoiceState? self = ref.watch(
    stageSelfStateProvider(stage.guildId, stage.channelId),
  );
  if (resolveStageRole(self) != StageRole.invited) {
    return null;
  }
  return (
    guildId: stage.guildId,
    channelId: stage.channelId,
    key: '${stage.channelId}:${self?.requestToSpeakTimestamp ?? ''}',
  );
}

@riverpod
StageMusicSignal stageMusicSignal(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  final int outputVolume = ref.watch(
    voiceSettingsProvider.select((VoiceSettingsState s) => s.outputVolume),
  );
  if (stage == null) {
    return (
      connection: null,
      live: false,
      speaking: false,
      role: null,
      blocked: null,
      outputVolume: outputVolume,
    );
  }
  final StageRole? role = ref.watch(
    stageSessionRoleProvider.select((StageSessionRole? r) => r?.role),
  );
  final EffectiveAudioState audio = effectiveAudioStateFromVoiceState(
    voiceState: ref.watch(activeSelfVoiceStateProvider),
    fallbackSelfMute: ref.watch(
      localVoiceStateProvider.select((LocalVoiceStateData s) => s.selfMute),
    ),
    fallbackSelfDeaf: ref.watch(
      localVoiceStateProvider.select((LocalVoiceStateData s) => s.selfDeaf),
    ),
  );
  final bool streamerSilenced = ref.watch(
    streamerModeProvider.select((StreamerModeState s) => s.shouldDisableSounds),
  );
  final StageMusicBlock? blocked = audio.effectiveDeaf
      ? StageMusicBlock.deafened
      : streamerSilenced
      ? StageMusicBlock.streamer
      : role == StageRole.speaker && !audio.effectiveMute
      ? StageMusicBlock.mic
      : null;
  return (
    connection: stage.channelId,
    live: ref.watch(stageLiveProvider(stage.channelId)),
    speaking: ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) => s.speakingKeys.isNotEmpty,
      ),
    ),
    role: role,
    blocked: blocked,
    outputVolume: outputVolume,
  );
}

@riverpod
StageSessionRequests? stageSessionRequests(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null ||
      !ref.watch(stagePermissionsProvider(stage.channelId)).canManageSpeakers) {
    return null;
  }
  final StageAudienceList? list = ref.watch(
    stageAudienceViewProvider(stage.channelId),
  );
  return (
    channelId: stage.channelId,
    loaded: list?.loaded ?? false,
    requesting: <StageAudienceRow>[
      for (final StageAudienceRow? row
          in list?.items ?? const <StageAudienceRow?>[])
        if (row != null && row.role == StageRole.requesting) row,
    ],
  );
}

@Riverpod(keepAlive: true)
class StageSessionEffects extends _$StageSessionEffects {
  static const Duration _kSelfActionWindow = Duration(seconds: 10);
  static const double _kMusicUnderVoice = 0.35;
  static const Duration _kMusicFullAfterQuiet = Duration(milliseconds: 3000);
  static const Duration _kMusicDefaultSettle = Duration(milliseconds: 4000);

  LocalPushNotifications? _notifications;
  ({StageRole role, DateTime at})? _expectedSelfRole;
  String? _requestsChannelId;
  Set<String>? _requestingUserIds;
  StageAudience? _audience;
  ({String channelId, DateTime at})? _ended;
  String? _musicKey;
  bool _musicOn = false;
  bool _musicSettled = false;
  bool _recentlySpeaking = false;
  Timer? _musicSettleTimer;
  Timer? _quietTimer;

  @override
  void build() {
    final StageWaitingMusicState music = ref.read(
      stageWaitingMusicStateProvider.notifier,
    );
    ref.onDispose(() {
      _musicSettleTimer?.cancel();
      _quietTimer?.cancel();
      music.sync(wanted: false, outputVolumePercent: 0);
    });
    scheduleMicrotask(() {
      if (ref.mounted) {
        _onMusicSignal(null, ref.read(stageMusicSignalProvider));
      }
    });
    ref
      ..listen<StageSessionChannel?>(
        stageSessionChannelProvider,
        (_, StageSessionChannel? next) => _onStageChanged(next),
        fireImmediately: true,
      )
      ..listen<VoiceCallStageStatus?>(
        voiceCallStageStatusProvider,
        _onStageStatusChanged,
      )
      ..listen<StageSessionRole?>(stageSessionRoleProvider, _onRoleChanged)
      ..listen<StageSessionRequests?>(
        stageSessionRequestsProvider,
        (_, StageSessionRequests? next) => _onRequestsChanged(next),
        fireImmediately: true,
      )
      ..listen<StageMusicSignal>(stageMusicSignalProvider, _onMusicSignal)
      ..listen<bool>(
        stageWaitingMusicStateProvider.select(
          (StageWaitingMusic s) => s.audible,
        ),
        (_, _) => _syncMusic(ref.read(stageMusicSignalProvider)),
      );
  }

  void _onMusicSignal(StageMusicSignal? previous, StageMusicSignal next) {
    final String? key = next.connection == null
        ? null
        : '${next.connection}:${next.live}';
    if (key != _musicKey) {
      _musicKey = key;
      _musicOn = !next.live || !next.speaking;
      _musicSettled = false;
      _musicSettleTimer?.cancel();
      _musicSettleTimer = Timer(_kMusicDefaultSettle, () {
        _musicSettled = true;
      });
    }
    if (next.live && next.speaking && _musicOn && !_musicSettled) {
      _musicOn = false;
    }
    if (next.speaking) {
      _quietTimer?.cancel();
      _quietTimer = null;
      _recentlySpeaking = true;
    } else if (_recentlySpeaking &&
        (previous?.speaking ?? false) &&
        _quietTimer == null) {
      _quietTimer = Timer(_kMusicFullAfterQuiet, () {
        _quietTimer = null;
        _recentlySpeaking = false;
        if (ref.mounted) {
          _onMusicSignal(null, ref.read(stageMusicSignalProvider));
        }
      });
    }
    final StageWaitingMusicState music = ref.read(
      stageWaitingMusicStateProvider.notifier,
    );
    final StageWaitingMusic current = ref.read(stageWaitingMusicStateProvider);
    if (current.connection != next.connection ||
        current.autoOn != _musicOn ||
        current.blocked != next.blocked) {
      music.setConnection(
        next.connection,
        autoOn: _musicOn,
        blocked: next.blocked,
      );
    }
    _syncMusic(next);
  }

  void _syncMusic(StageMusicSignal signal) {
    ref
        .read(stageWaitingMusicStateProvider.notifier)
        .sync(
          wanted:
              signal.role != null &&
              ref.read(stageWaitingMusicStateProvider).audible,
          outputVolumePercent:
              (signal.outputVolume *
                      (_recentlySpeaking ? _kMusicUnderVoice : 1))
                  .round(),
        );
  }

  void _onStageChanged(StageSessionChannel? next) {
    final StageAudience audience = ref.read(
      stageAudienceProvider(readAccountUserId(ref)).notifier,
    );
    final StageAudience? previous = _audience;
    if (previous != null && previous != audience) {
      previous.reset();
    }
    _audience = audience;
    audience.setJoinedStage(next?.guildId, next?.channelId);
  }

  void _onStageStatusChanged(
    VoiceCallStageStatus? previous,
    VoiceCallStageStatus? next,
  ) {
    if (previous != null &&
        next != null &&
        previous.channelId == next.channelId &&
        previous.live &&
        !next.live) {
      _ended = (channelId: next.channelId, at: DateTime.now());
    }
  }

  bool _endedRecently(String channelId) {
    final ({String channelId, DateTime at})? ended = _ended;
    return ended != null &&
        ended.channelId == channelId &&
        DateTime.now().difference(ended.at) <= _kSelfActionWindow;
  }

  void expectSelfRole(StageRole role) {
    _expectedSelfRole = (role: role, at: DateTime.now());
  }

  void clearExpectedSelfRole() => _expectedSelfRole = null;

  bool _consumeSelfTransition(StageRole role) {
    final ({StageRole role, DateTime at})? expected = _expectedSelfRole;
    if (expected == null) {
      return false;
    }
    if (DateTime.now().difference(expected.at) > _kSelfActionWindow) {
      _expectedSelfRole = null;
      return false;
    }
    if (expected.role != role) {
      return false;
    }
    _expectedSelfRole = null;
    return true;
  }

  void _onRoleChanged(StageSessionRole? previous, StageSessionRole? next) {
    if (next != null && previous?.channelId != next.channelId) {
      _audience?.resubscribe(next.channelId);
      if (next.role == StageRole.audience &&
          !ref
              .read(stagePermissionsProvider(next.channelId))
              .canManageSpeakers &&
          !ref.read(stageStartDraftStateProvider).isDrafting(next.channelId)) {
        ref.read(stageWelcomePromptProvider.notifier).request();
      }
    }
    if (previous == null ||
        next == null ||
        previous.channelId != next.channelId ||
        previous.role == next.role) {
      return;
    }
    final bool selfInitiated = _consumeSelfTransition(next.role);
    if (next.role == StageRole.invited) {
      unawaited(_announceInvite(next));
      return;
    }
    if (previous.role == StageRole.speaker &&
        next.role == StageRole.audience &&
        !selfInitiated &&
        ref.read(stageLiveProvider(next.channelId))) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: ref
                  .read(appLocalizationsProvider)
                  .stageMovedToAudienceToast,
            ),
          );
      return;
    }
    if (previous.role == StageRole.speaker &&
        next.role == StageRole.audience &&
        !selfInitiated &&
        _endedRecently(next.channelId)) {
      return;
    }
    final String? message = _roleChangeMessage(
      ref.read(appLocalizationsProvider),
      previous.role,
      next.role,
      selfInitiated: selfInitiated,
    );
    if (message != null) {
      ref.read(voiceCallAnnouncerProvider.notifier).announce(message);
    }
  }

  String? _roleChangeMessage(
    FluxerLocalizations l10n,
    StageRole previous,
    StageRole next, {
    required bool selfInitiated,
  }) {
    return switch ((previous, next)) {
      (_, StageRole.speaker) => l10n.stageA11yNowSpeaker,
      (StageRole.speaker, StageRole.audience) => l10n.stageA11yNowAudience,
      (StageRole.invited, StageRole.audience) =>
        selfInitiated
            ? l10n.stageA11yInviteDeclined
            : l10n.stageA11yInviteWithdrawn,
      (StageRole.requesting, StageRole.audience) =>
        selfInitiated
            ? l10n.stageA11yHandLowered
            : l10n.stageA11yRequestDeclined,
      (StageRole.audience, StageRole.requesting) => l10n.stageRoleHandRaised,
      _ => null,
    };
  }

  Future<void> _announceInvite(StageSessionRole stage) async {
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: FluxerSfxClip.unmute,
      ),
    );
    if (!isFluxerDesktopOs || isDesktopMainWindowFocused()) {
      return;
    }
    final Channel? channel = await ref.read(
      channelByIdProvider(stage.channelId).future,
    );
    if (!ref.mounted || channel == null) {
      return;
    }
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final StageInstance? instance = ref.read(
      stageInstanceProvider(stage.channelId),
    );
    final String topic = instance?.topic.trim() ?? '';
    final LocalPushNotifications notifications = _notifications ??=
        LocalPushNotifications();
    final bool ready = await notifications.ensureInitialized(
      onNotificationTap: ref
          .read(pushNotificationTapHandlerProvider.notifier)
          .handlePayloadJson,
    );
    final String? userId = accountUserIdOrNull(ref);
    if (!ready || !ref.mounted || userId == null) {
      return;
    }
    await notifications.showDesktopMessage(
      id: stage.channelId.hashCode & 0x7fffffff,
      title: channel.name,
      body: topic.isEmpty
          ? l10n.stageInvitedNotificationNoTopic(channel.name)
          : l10n.stageInvitedNotification(channel.name, topic),
      payload: <String, String>{
        'channel_id': stage.channelId,
        'guild_id': stage.guildId,
        'target_user_id': userId,
      },
      l10n: l10n,
    );
  }

  void _onRequestsChanged(StageSessionRequests? next) {
    final StageRaiseHandLines lines = ref.read(
      stageRaiseHandLinesProvider.notifier,
    );
    if (next == null) {
      _requestsChannelId = null;
      _requestingUserIds = null;
      lines.retire(null, const <String>{});
      return;
    }
    if (!next.loaded) {
      if (_requestsChannelId != next.channelId) {
        _requestsChannelId = null;
        _requestingUserIds = null;
        lines.retire(next.channelId, const <String>{});
      }
      return;
    }
    final Set<String> now = <String>{
      for (final StageAudienceRow row in next.requesting) row.userId,
    };
    final Set<String>? before = _requestsChannelId == next.channelId
        ? _requestingUserIds
        : null;
    if (before != null) {
      final String selfId = readAccountUserId(ref);
      final List<StageAudienceRow> raised = <StageAudienceRow>[];
      for (final StageAudienceRow row in next.requesting) {
        if (!before.contains(row.userId)) {
          lines.post(next.channelId, row);
          if (row.userId != selfId) {
            raised.add(row);
          }
        }
      }
      _announceRaisedHands(raised);
    }
    _requestsChannelId = next.channelId;
    _requestingUserIds = now;
    lines.retire(next.channelId, now);
  }

  void _announceRaisedHands(List<StageAudienceRow> raised) {
    if (raised.isEmpty) {
      return;
    }
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final String name = raised.first.displayName;
    ref
        .read(voiceCallAnnouncerProvider.notifier)
        .announce(
          raised.length == 1 && name.isNotEmpty
              ? l10n.stageA11yRaisedHand(name)
              : l10n.stageA11yRaisedHands(raised.length),
        );
  }
}
