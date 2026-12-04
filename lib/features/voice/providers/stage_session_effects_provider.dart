import 'dart:async';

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
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_requests.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_invite_dismissal_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_raise_hand_lines_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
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
StageSessionRequests? stageSessionRequests(Ref ref) {
  final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
  if (stage == null ||
      !ref.watch(stagePermissionsProvider(stage.channelId)).canManageSpeakers) {
    return null;
  }
  final StageAudienceList? list = ref.watch(
    stageAudienceListProvider(stage.channelId),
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

  LocalPushNotifications? _notifications;
  ({StageRole role, DateTime at})? _expectedSelfRole;
  String? _requestsChannelId;
  Set<String>? _requestingUserIds;
  StageAudience? _audience;
  ({String channelId, DateTime at})? _ended;

  @override
  void build() {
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
    if (next?.role != StageRole.invited ||
        previous?.channelId != next?.channelId) {
      ref.read(stageInviteDismissalProvider.notifier).clear();
    }
    if (next != null && previous?.channelId != next.channelId) {
      _audience?.resubscribe(next.channelId);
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
    if (!isFluxerDesktopOs) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: ref.read(appLocalizationsProvider).stageInvitedNotice,
            ),
          );
      return;
    }
    ref
        .read(voiceCallAnnouncerProvider.notifier)
        .announce(ref.read(appLocalizationsProvider).stageInvitedNotice);
    if (isDesktopMainWindowFocused()) {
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
