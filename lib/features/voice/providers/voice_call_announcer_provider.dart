import 'dart:async';
import 'dart:ui' show FlutterView, PlatformDispatcher, TextDirection;

import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:intl/intl.dart' show Bidi;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_call_announcer_provider.g.dart';

const Duration kVoiceCallAnnouncementBatchWindow = Duration(milliseconds: 1500);
const Duration kVoiceCallAnnouncementSettleDelay = Duration(seconds: 2);
const Duration kVoiceCallLiveRegionClearDelay = Duration(seconds: 4);
const Duration kVoiceCallLiveRegionRepeatGap = Duration(milliseconds: 150);
const Duration kVoiceCallPoorConnectionCooldown = Duration(seconds: 30);

class VoiceCallParticipantRoster {
  const VoiceCallParticipantRoster({
    this.key,
    this.namesByUserId = const <String, String>{},
    this.quietUserIds = const <String>{},
    this.videoUserIds = const <String>{},
    this.streamUserIds = const <String>{},
  });

  final String? key;
  final Map<String, String> namesByUserId;
  final Set<String> quietUserIds;
  final Set<String> videoUserIds;
  final Set<String> streamUserIds;
}

@riverpod
VoiceCallParticipantRoster voiceCallParticipantRoster(Ref ref) {
  if (!ref.watch(screenReaderActiveProvider)) {
    return const VoiceCallParticipantRoster();
  }
  final String? key = ref.watch(
    voiceSessionProvider.select(voiceSessionParticipantsKey),
  );
  if (key == null) {
    return const VoiceCallParticipantRoster();
  }
  final String? currentUserId = ref.watch(currentUserIdProvider);
  final List<VoiceChannelParticipantData> participants = ref.watch(
    voiceChannelParticipantsProvider(key),
  );
  final String? guildId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
  );
  final Map<String, String> guildNames = guildId == null || guildId.isEmpty
      ? const <String, String>{}
      : <String, String>{
          for (final VoiceSidebarParticipant p in ref.watch(
            voiceChannelSidebarParticipantsProvider(key),
          ))
            if (p.displayName.isNotEmpty) p.userId: p.displayName,
        };
  final bool stage = ref.watch(stageSessionChannelProvider) != null;
  final Map<String, String> names = <String, String>{};
  final Set<String> onStage = <String>{};
  final Set<String> video = <String>{};
  final Set<String> stream = <String>{};
  for (final VoiceChannelParticipantData participant in participants) {
    final String userId = participant.userId;
    if (userId == currentUserId) {
      continue;
    }
    names[userId] =
        guildNames[userId] ??
        participant.user?.globalName ??
        participant.user?.username ??
        '';
    if (!participant.voice.suppress) {
      onStage.add(userId);
    }
    if (participant.voice.selfVideo) {
      video.add(userId);
    }
    if (participant.voice.selfStream) {
      stream.add(userId);
    }
  }
  return VoiceCallParticipantRoster(
    key: key,
    namesByUserId: names,
    quietUserIds: stage
        ? <String>{
            for (final String userId in names.keys)
              if (!onStage.contains(userId)) userId,
          }
        : const <String>{},
    videoUserIds: video,
    streamUserIds: stream,
  );
}

typedef VoiceCallServerFlags = ({bool mute, bool deaf});

@riverpod
VoiceCallServerFlags? voiceCallOwnServerFlags(Ref ref) {
  final String? connectionId = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => s.isConnected ? s.activeConnectionId : null,
    ),
  );
  if (connectionId == null) {
    return null;
  }
  final VoiceState? voice = ref.watch(
    voiceStateForConnectionProvider(connectionId),
  );
  if (voice == null) {
    return null;
  }
  final bool stage = ref.watch(stageSessionChannelProvider) != null;
  return (mute: voice.mute || (!stage && voice.suppress), deaf: voice.deaf);
}

typedef VoiceCallStageStatus = ({String channelId, bool live, String topic});

@riverpod
VoiceCallStageStatus? voiceCallStageStatus(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null) {
    return null;
  }
  final StageInstance? instance = ref.watch(
    stageInstanceProvider(stage.channelId),
  );
  return (
    channelId: stage.channelId,
    live: instance != null,
    topic: instance?.topic.trim() ?? '',
  );
}

@riverpod
bool voiceCallPoorConnection(Ref ref) {
  if (!ref.watch(screenReaderActiveProvider)) {
    return false;
  }
  final bool connected = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => s.isConnected && !s.isReconnecting,
    ),
  );
  if (!connected) {
    return false;
  }
  return ref.watch(
    voiceConnectionStatsProvider.select(
      (VoiceConnectionStats s) =>
          voiceLatencySignalTone(latencyMs: s.currentLatencyMs) ==
          VoiceLatencySignalTone.red,
    ),
  );
}

@Riverpod(keepAlive: true)
class VoiceCallAnnouncer extends _$VoiceCallAnnouncer {
  final Map<String, String> _pendingJoins = <String, String>{};
  final Map<String, String> _pendingLeaves = <String, String>{};
  final List<String> _pendingMedia = <String>[];
  Timer? _batchTimer;
  Timer? _settleTimer;
  Timer? _clearTimer;
  Timer? _repeatTimer;
  bool _settling = true;
  String? _rosterKey;
  VoiceCallParticipantRoster _roster = const VoiceCallParticipantRoster();
  bool _poorAnnounced = false;
  DateTime? _poorAnnouncedAt;

  @override
  String? build() {
    ref
      ..onDispose(() {
        _batchTimer?.cancel();
        _settleTimer?.cancel();
        _clearTimer?.cancel();
        _repeatTimer?.cancel();
      })
      ..listen<VoiceSessionState>(voiceSessionProvider, _onSessionChanged)
      ..listen<VoiceCallServerFlags?>(
        voiceCallOwnServerFlagsProvider,
        _onOwnServerFlagsChanged,
        fireImmediately: true,
      )
      ..listen<VoiceCallParticipantRoster>(
        voiceCallParticipantRosterProvider,
        (_, VoiceCallParticipantRoster next) => _onRosterChanged(next),
        fireImmediately: true,
      )
      ..listen<VoiceCallStageStatus?>(
        voiceCallStageStatusProvider,
        _onStageStatusChanged,
      )
      ..listen<bool>(voiceCallPoorConnectionProvider, _onPoorConnectionChanged);
    return null;
  }

  bool get _screenReaderActive => ref.read(screenReaderActiveProvider);

  FluxerLocalizations get _l10n => ref.read(appLocalizationsProvider);

  void announce(String message) {
    if (message.isEmpty || !_screenReaderActive) {
      return;
    }
    final PlatformDispatcher dispatcher =
        WidgetsBinding.instance.platformDispatcher;
    if (dispatcher.accessibilityFeatures.supportsAnnounce) {
      final FlutterView? view = dispatcher.implicitView;
      if (view != null) {
        final TextDirection direction = Bidi.isRtlLanguage(_l10n.localeName)
            ? TextDirection.rtl
            : TextDirection.ltr;
        unawaited(SemanticsService.sendAnnouncement(view, message, direction));
      }
      return;
    }
    _clearTimer?.cancel();
    _repeatTimer?.cancel();
    if (state == message) {
      state = null;
      _repeatTimer = Timer(kVoiceCallLiveRegionRepeatGap, () {
        if (ref.mounted) {
          _showLiveRegion(message);
        }
      });
      return;
    }
    _showLiveRegion(message);
  }

  void announceSelfMute() {
    if (!ref.read(voiceSessionProvider).isInVoice) {
      return;
    }
    final FluxerLocalizations l10n = _l10n;
    announce(
      ref.read(localVoiceStateProvider).selfMute
          ? l10n.voiceAnnounceMicMuted
          : l10n.voiceAnnounceMicUnmuted,
    );
  }

  void announceSelfDeafen() {
    if (!ref.read(voiceSessionProvider).isInVoice) {
      return;
    }
    final FluxerLocalizations l10n = _l10n;
    announce(
      ref.read(localVoiceStateProvider).selfDeaf
          ? l10n.voiceA11yAnnounceDeafened
          : l10n.voiceA11yAnnounceUndeafened,
    );
  }

  void _showLiveRegion(String message) {
    state = message;
    _clearTimer = Timer(kVoiceCallLiveRegionClearDelay, () {
      if (ref.mounted) {
        state = null;
      }
    });
  }

  void _onSessionChanged(VoiceSessionState? previous, VoiceSessionState next) {
    final VoiceSessionState prev = previous ?? const VoiceSessionState();
    final FluxerLocalizations l10n = _l10n;
    if (!prev.isReconnecting && next.isReconnecting) {
      _beginSettling();
      announce(l10n.voiceAnnounceReconnecting);
    } else if (prev.isReconnecting &&
        next.isConnected &&
        !next.isReconnecting) {
      _beginSettling();
      announce(l10n.voiceAnnounceReconnected);
    } else if (!prev.isConnected && next.isConnected) {
      _beginSettling();
      announce(l10n.voiceAnnounceConnected);
    } else if (!prev.isConnecting &&
        next.isConnecting &&
        !next.isConnected &&
        !next.isReconnecting) {
      announce(l10n.voiceA11yAnnounceConnecting);
    }
    if (prev.isConnected &&
        next.isConnected &&
        prev.channelId != null &&
        next.channelId != null &&
        prev.channelId != next.channelId) {
      _beginSettling();
      announce(l10n.voiceAnnounceMoved);
    }
    final String? error = next.errorMessage;
    if (error != null && error != prev.errorMessage) {
      announce(resolveVoiceSessionErrorMessage(error, l10n));
    }
    if (prev.isInVoice && !next.isInVoice) {
      _resetBatch();
      _poorAnnounced = false;
      announce(l10n.voiceAnnounceDisconnected);
    }
  }

  void _onOwnServerFlagsChanged(
    VoiceCallServerFlags? previous,
    VoiceCallServerFlags? next,
  ) {
    if (previous == null || next == null) {
      return;
    }
    final FluxerLocalizations l10n = _l10n;
    if (previous.mute != next.mute) {
      announce(
        next.mute
            ? l10n.voiceAnnounceServerMuted
            : l10n.voiceAnnounceServerUnmuted,
      );
    }
    if (previous.deaf != next.deaf) {
      announce(
        next.deaf
            ? l10n.voiceAnnounceServerDeafened
            : l10n.voiceAnnounceServerUndeafened,
      );
    }
  }

  void _onStageStatusChanged(
    VoiceCallStageStatus? previous,
    VoiceCallStageStatus? next,
  ) {
    if (previous == null ||
        next == null ||
        previous.channelId != next.channelId) {
      return;
    }
    final FluxerLocalizations l10n = _l10n;
    if (!previous.live && next.live) {
      announce(
        next.topic.isEmpty
            ? l10n.stageA11yNowLive
            : l10n.stageA11yLive(next.topic),
      );
    } else if (previous.live && !next.live) {
      announce(l10n.stageEnded);
    } else if (next.live &&
        next.topic.isNotEmpty &&
        previous.topic != next.topic) {
      announce(l10n.stageA11yTopicChanged(next.topic));
    }
  }

  void _onPoorConnectionChanged(bool? previous, bool next) {
    if (next == (previous ?? false)) {
      return;
    }
    if (next) {
      final DateTime now = DateTime.now();
      final DateTime? last = _poorAnnouncedAt;
      if (last != null &&
          now.difference(last) < kVoiceCallPoorConnectionCooldown) {
        return;
      }
      _poorAnnounced = true;
      _poorAnnouncedAt = now;
      announce(_l10n.voiceA11yAnnouncePoorConnection);
      return;
    }
    final VoiceSessionState session = ref.read(voiceSessionProvider);
    if (_poorAnnounced && session.isConnected && !session.isReconnecting) {
      _poorAnnounced = false;
      announce(_l10n.voiceA11yAnnounceConnectionRecovered);
    }
  }

  void _beginSettling() {
    _settling = true;
    _resetBatch();
    _settleTimer?.cancel();
    _settleTimer = Timer(kVoiceCallAnnouncementSettleDelay, () {
      _settling = false;
    });
  }

  void _resetBatch() {
    _batchTimer?.cancel();
    _batchTimer = null;
    _pendingJoins.clear();
    _pendingLeaves.clear();
    _pendingMedia.clear();
  }

  String _nameFor(String userId, VoiceCallParticipantRoster roster) {
    final String name = roster.namesByUserId[userId] ?? '';
    return name.isNotEmpty ? name : _l10n.voiceAnnounceSomeone;
  }

  void _collectMediaChanges(
    VoiceCallParticipantRoster previous,
    VoiceCallParticipantRoster next,
  ) {
    final FluxerLocalizations l10n = _l10n;
    for (final String userId in next.namesByUserId.keys) {
      if (!previous.namesByUserId.containsKey(userId)) {
        continue;
      }
      final bool videoBefore = previous.videoUserIds.contains(userId);
      final bool videoNow = next.videoUserIds.contains(userId);
      if (videoBefore != videoNow) {
        final String name = _nameFor(userId, next);
        _pendingMedia.add(
          videoNow
              ? l10n.voiceA11yAnnounceCameraOn(name)
              : l10n.voiceA11yAnnounceCameraOff(name),
        );
      }
      final bool streamBefore = previous.streamUserIds.contains(userId);
      final bool streamNow = next.streamUserIds.contains(userId);
      if (streamBefore != streamNow) {
        final String name = _nameFor(userId, next);
        _pendingMedia.add(
          streamNow
              ? l10n.voiceA11yAnnounceScreenShareStarted(name)
              : l10n.voiceA11yAnnounceScreenShareStopped(name),
        );
      }
    }
  }

  void _onRosterChanged(VoiceCallParticipantRoster next) {
    final VoiceCallParticipantRoster previous = _roster;
    final bool sameCall = next.key != null && next.key == _rosterKey;
    _rosterKey = next.key;
    _roster = next;
    if (!sameCall) {
      _beginSettling();
      return;
    }
    if (_settling ||
        !ref.read(voiceSessionProvider).isConnected ||
        !_screenReaderActive) {
      return;
    }
    if (ref.read(
      appearancePreferencesProvider.select(
        (state) => state.announceCallJoinsAndLeaves,
      ),
    )) {
      _collectMediaChanges(previous, next);
      for (final MapEntry<String, String> entry in next.namesByUserId.entries) {
        if (!previous.namesByUserId.containsKey(entry.key) &&
            !next.quietUserIds.contains(entry.key)) {
          if (_pendingLeaves.remove(entry.key) == null) {
            _pendingJoins[entry.key] = entry.value;
          }
        }
      }
      for (final MapEntry<String, String> entry
          in previous.namesByUserId.entries) {
        if (!next.namesByUserId.containsKey(entry.key) &&
            !previous.quietUserIds.contains(entry.key)) {
          if (_pendingJoins.remove(entry.key) == null) {
            _pendingLeaves[entry.key] = entry.value;
          }
        }
      }
    }
    if (_pendingJoins.isEmpty &&
        _pendingLeaves.isEmpty &&
        _pendingMedia.isEmpty) {
      return;
    }
    _batchTimer ??= Timer(kVoiceCallAnnouncementBatchWindow, _flushBatch);
  }

  void _flushBatch() {
    _batchTimer = null;
    final FluxerLocalizations l10n = _l10n;
    final List<String> parts = <String>[
      ?_describe(
        _pendingJoins,
        single: l10n.voiceAnnounceUserJoined,
        many: l10n.voiceAnnounceUsersJoined,
      ),
      ?_describe(
        _pendingLeaves,
        single: l10n.voiceAnnounceUserLeft,
        many: l10n.voiceAnnounceUsersLeft,
      ),
      ..._pendingMedia,
    ];
    _pendingJoins.clear();
    _pendingLeaves.clear();
    _pendingMedia.clear();
    if (parts.isNotEmpty) {
      announce(parts.join('. '));
    }
  }

  String? _describe(
    Map<String, String> pending, {
    required String Function(String name) single,
    required String Function(int count) many,
  }) {
    if (pending.isEmpty) {
      return null;
    }
    if (pending.length == 1) {
      final String latest = _roster.namesByUserId[pending.keys.first] ?? '';
      final String name = latest.isNotEmpty ? latest : pending.values.first;
      return single(name.isNotEmpty ? name : _l10n.voiceAnnounceSomeone);
    }
    return many(pending.length);
  }
}
