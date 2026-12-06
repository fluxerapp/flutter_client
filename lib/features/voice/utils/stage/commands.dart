import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_optimistic_roles_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

String resolveStageErrorMessage(FluxerLocalizations l10n, String? code) {
  return switch (code) {
    'STAGE_SPEAKERS_FULL' => l10n.stageSpeakersFull,
    'STAGE_REQUEST_QUEUE_FULL' => l10n.stageRequestQueueFull,
    'UNKNOWN_STAGE_INSTANCE' => l10n.stageNotLive,
    'STAGE_CHANNELS_UNAVAILABLE' ||
    'STAGE_UNAVAILABLE' => l10n.stageUnavailable,
    'USER_NOT_IN_STAGE' || 'UNKNOWN_VOICE_STATE' => l10n.stageNotInStage,
    'REQUEST_TO_SPEAK_TIMESTAMP_INVALID' => l10n.stageRequestClock,
    'RATE_LIMITED' => l10n.chatRateLimitedMessage,
    _ => l10n.genericError,
  };
}

const Duration _kJoinWait = Duration(seconds: 15);
const Duration _kStartPromoteWait = Duration(seconds: 2);
const Duration _kStartListedWait = Duration(seconds: 2);
const Duration _kStartCountSettle = Duration(seconds: 4);
const Duration _kStartConfirmWait = Duration(seconds: 30);

typedef StageMoveTarget = ({
  String guildId,
  String channelId,
  String connectionId,
  String userId,
  StageRole role,
});

class StageCommands {
  StageCommands(WidgetRef ref)
    : _container = ref.container,
      _client = ref.read(fluxerClientProvider),
      _stageChannels = ref.read(
        stageChannelsProvider(readAccountUserId(ref)).notifier,
      ),
      _accountUserId = readAccountUserId(ref),
      _toasts = ref.read(toastProvider.notifier),
      _l10n = ref.read(appLocalizationsProvider);

  final ProviderContainer _container;
  final FluxerClient _client;
  final StageChannels _stageChannels;
  final String _accountUserId;
  final Toast _toasts;
  final FluxerLocalizations _l10n;

  void showError(Object error) {
    _toasts.show(
      FluxerToast(
        message: resolveStageErrorMessage(_l10n, ApiException.from(error).code),
        variant: FluxerToastVariant.danger,
      ),
    );
  }

  Future<bool> run(
    String action,
    Future<void> Function() request, {
    StageRole? expectedRole,
    StageMoveTarget? move,
  }) async {
    final StageSessionEffects? effects = expectedRole == null
        ? null
        : _container.read(stageSessionEffectsProvider.notifier);
    if (expectedRole != null) {
      effects?.expectSelfRole(expectedRole);
    }
    final StageOptimisticRoles roles = _container.read(
      stageOptimisticRolesProvider.notifier,
    );
    final int? token = move == null ? null : _begin(roles, move);
    try {
      await request();
      if (move != null && token != null) {
        roles.settleIfMatched(token, _targetVoiceState(move));
      }
      return true;
    } on Object catch (error, stackTrace) {
      effects?.clearExpectedSelfRole();
      if (token != null) {
        roles.release(token);
      }
      talker.warning('[Stage] $action failed: $error', error, stackTrace);
      showError(error);
      return false;
    }
  }

  int _begin(StageOptimisticRoles roles, StageMoveTarget move) => roles.begin(
    channelId: move.channelId,
    connectionId: move.connectionId,
    userId: move.userId,
    role: move.role,
  );

  VoiceState? _targetVoiceState(StageMoveTarget move) {
    for (final VoiceState state in _container.read(
      stageStoredVoiceStatesProvider(move.guildId, move.channelId),
    )) {
      if (state.connectionId == move.connectionId) {
        return state;
      }
    }
    return null;
  }

  StageMoveTarget? _ownMove(String guildId, String channelId, StageRole role) {
    final VoiceSessionState session = _container.read(voiceSessionProvider);
    final String? connectionId = session.activeConnectionId;
    if (connectionId == null || session.channelId != channelId) {
      return null;
    }
    return (
      guildId: guildId,
      channelId: channelId,
      connectionId: connectionId,
      userId: _accountUserId,
      role: role,
    );
  }

  StageMoveTarget? _memberMove(
    String guildId,
    String channelId,
    String userId,
    StageRole role,
  ) {
    for (final VoiceState state in _container.read(
      stageStoredVoiceStatesProvider(guildId, channelId),
    )) {
      final String? connectionId = state.connectionId;
      if (state.userId == userId && connectionId != null) {
        return (
          guildId: guildId,
          channelId: channelId,
          connectionId: connectionId,
          userId: userId,
          role: role,
        );
      }
    }
    for (final StageAudienceRow? row
        in _container.read(stageAudienceViewProvider(channelId))?.items ??
            const <StageAudienceRow?>[]) {
      if (row != null && row.userId == userId) {
        return (
          guildId: guildId,
          channelId: channelId,
          connectionId: row.connectionId,
          userId: userId,
          role: role,
        );
      }
    }
    return null;
  }

  Future<bool> _waitUntil(
    bool Function() predicate,
    List<ProviderListenable<Object?>> dependencies,
    Duration timeout,
  ) async {
    if (predicate()) {
      return true;
    }
    final Completer<bool> done = Completer<bool>();
    final List<ProviderSubscription<Object?>> subscriptions =
        <ProviderSubscription<Object?>>[
          for (final ProviderListenable<Object?> dependency in dependencies)
            _container.listen<Object?>(dependency, (_, _) {
              if (!done.isCompleted && predicate()) {
                done.complete(true);
              }
            }),
        ];
    try {
      return await done.future.timeout(timeout, onTimeout: () => false);
    } finally {
      for (final ProviderSubscription<Object?> subscription in subscriptions) {
        subscription.close();
      }
    }
  }

  bool _isInStageVoice(String channelId) {
    final VoiceSessionState session = _container.read(voiceSessionProvider);
    return session.isConnected &&
        session.channelId == channelId &&
        _container.read(activeSelfVoiceStateProvider)?.channelId == channelId;
  }

  bool _isSelfSpeaker() =>
      isStageSpeakerState(_container.read(activeSelfVoiceStateProvider));

  void _connect(String guildId, String channelId) {
    unawaited(
      _container
          .read(voiceSessionProvider.notifier)
          .connectToVoiceChannel(guildId: guildId, channelId: channelId),
    );
  }

  StageStartDraftState get _draft =>
      _container.read(stageStartDraftStateProvider.notifier);

  void beginStartDraft(String guildId, String channelId) {
    final VoiceSessionState session = _container.read(voiceSessionProvider);
    final bool idle = session.channelId == null && !session.isConnecting;
    _draft.begin(
      channelId,
      ownsConnection: idle,
      listeners: _container.read(stageListenerCountProvider(channelId)),
      selfMute: _container.read(localVoiceStateProvider).selfMute,
    );
    if (idle) {
      _connect(guildId, channelId);
    }
  }

  Future<void> cancelStartDraft(String channelId) async {
    if (!_container.read(stageStartDraftStateProvider).isDrafting(channelId)) {
      return;
    }
    await _waitUntil(
      () => !_container.read(stageStartDraftStateProvider).confirming,
      <ProviderListenable<Object?>>[stageStartDraftStateProvider],
      _kStartConfirmWait,
    );
    if (!_container.read(stageStartDraftStateProvider).isDrafting(channelId)) {
      return;
    }
    if (_container.read(stageStartDraftStateProvider).ownsConnection &&
        _container.read(voiceSessionProvider).channelId == channelId) {
      await _container.read(voiceSessionProvider.notifier).leaveVoice();
    }
    if (!_container.read(stageStartDraftStateProvider).isDrafting(channelId)) {
      return;
    }
    _draft.end();
    final int held = _container
        .read(stageStartDraftStateProvider)
        .listeners(channelId, 0);
    await _waitUntil(
      () => _container.read(stageListenerCountProvider(channelId)) <= held,
      <ProviderListenable<Object?>>[stageListenerCountProvider(channelId)],
      _kStartCountSettle,
    );
    _draft.releaseListeners(channelId);
  }

  Future<void> startStageFromDraft(
    String guildId,
    String channelId, {
    required String topic,
    required bool sendStartNotification,
  }) async {
    final bool ownsConnection = _container
        .read(stageStartDraftStateProvider)
        .hidesConnection(channelId);
    final VoiceSessionState session = _container.read(voiceSessionProvider);
    if (session.channelId != channelId ||
        (!session.isConnected &&
            !session.isConnecting &&
            !session.isReconnecting)) {
      _connect(guildId, channelId);
    }
    final List<ProviderListenable<Object?>> voice =
        <ProviderListenable<Object?>>[
          voiceSessionProvider,
          activeSelfVoiceStateProvider,
        ];
    if (!await _waitUntil(
      () => _isInStageVoice(channelId),
      voice,
      _kJoinWait,
    )) {
      throw TimeoutException('Stage connection timed out');
    }
    final String? connectionId = _container
        .read(voiceSessionProvider)
        .activeConnectionId;
    final StageAudience audience = _container.read(
      stageAudienceProvider(_accountUserId).notifier,
    );
    if (connectionId != null && !_isSelfSpeaker()) {
      await _waitUntil(
        () => audience.isListed(channelId, connectionId),
        <ProviderListenable<Object?>>[stageAudienceListProvider(channelId)],
        _kStartListedWait,
      );
    }
    final StageOptimisticRoles roles = _container.read(
      stageOptimisticRolesProvider.notifier,
    );
    final StageMoveTarget? move = _ownMove(
      guildId,
      channelId,
      StageRole.speaker,
    );
    final int? token = move == null ? null : _begin(roles, move);
    _draft.setConfirming(channelId, confirming: true);
    try {
      await startStage(
        channelId,
        topic: topic,
        sendStartNotification: sendStartNotification,
      );
    } on Object {
      _draft.setConfirming(channelId, confirming: false);
      if (token != null) {
        roles.release(token);
      }
      rethrow;
    }
    if (!await _waitUntil(_isSelfSpeaker, voice, _kStartPromoteWait)) {
      _container
          .read(stageSessionEffectsProvider.notifier)
          .expectSelfRole(StageRole.speaker);
      try {
        await _patchSelf(
          guildId,
          VoiceStateUpdateSelfRequest(channelId: channelId, suppress: false),
        );
      } on Object catch (error) {
        talker.warning('[Stage] start self promote failed: $error');
      }
      await _waitUntil(_isSelfSpeaker, voice, _kStartPromoteWait);
    }
    if (token != null) {
      roles.settleIfMatched(
        token,
        _container.read(activeSelfVoiceStateProvider),
      );
    }
    if (!_container.read(stageStartDraftStateProvider).isDrafting(channelId)) {
      return;
    }
    _draft
      ..end()
      ..releaseListeners(channelId);
    if (ownsConnection) {
      _container.read(voiceSessionProvider.notifier).playSelfJoinChime();
    }
  }

  void _upsert(StageInstanceResponse response) {
    _stageChannels.upsertInstance(
      GatewayStageInstance(
        id: response.id,
        guildId: response.guildId,
        channelId: response.channelId,
        topic: response.topic,
        privacyLevel:
            response.privacyLevel.json ?? StageLimits.guildOnlyPrivacyLevel,
      ),
    );
  }

  Future<void> startStage(
    String channelId, {
    required String topic,
    required bool sendStartNotification,
  }) async {
    final StageInstanceResponse response = await _client.channels
        .createStageInstance(
          body: StageInstanceCreateRequest(
            channelId: channelId,
            topic: topic.trim(),
            privacyLevel: StageInstancePrivacyLevelSchemaInput.guildOnly,
            sendStartNotification: sendStartNotification,
          ),
        );
    _upsert(response);
  }

  Future<void> updateTopic(String channelId, String topic) async {
    final StageInstanceResponse response = await _client.channels
        .updateStageInstance(
          channelId: channelId,
          body: StageInstanceUpdateRequest(topic: topic.trim()),
        );
    _upsert(response);
  }

  Future<bool> endStage(String channelId, {required bool disconnectAll}) {
    return run('end', () async {
      if (!disconnectAll) {
        _stageChannels.setEndingInPlace(channelId, ending: true);
      }
      try {
        await _client.channels.deleteStageInstance(
          channelId: channelId,
          disconnectAll: disconnectAll ? 'true' : 'false',
        );
      } finally {
        _stageChannels.setEndingInPlace(channelId, ending: false);
      }
    });
  }

  Future<void> _patchSelf(String guildId, VoiceStateUpdateSelfRequest body) {
    return _client.guilds.updateCurrentUserVoiceState(
      guildId: guildId,
      body: body,
    );
  }

  Future<void> _patchMember(
    String guildId,
    String userId,
    VoiceStateUpdateUserRequest body,
  ) {
    return _client.guilds.updateUserVoiceState(
      guildId: guildId,
      userId: userId,
      body: body,
    );
  }

  Future<bool> _self(
    String action,
    String guildId,
    VoiceStateUpdateSelfRequest body, {
    required StageRole moveRole,
    StageRole? expectedRole,
  }) {
    return run(
      action,
      () => _patchSelf(guildId, body),
      expectedRole: expectedRole,
      move: _ownMove(guildId, body.channelId, moveRole),
    );
  }

  Future<bool> raiseHand(String guildId, String channelId) {
    return _self(
      'raise',
      guildId,
      VoiceStateUpdateSelfRequest(
        channelId: channelId,
        requestToSpeakTimestamp: JsonNullable<DateTime>.of(
          DateTime.now().toUtc(),
        ),
      ),
      moveRole: StageRole.requesting,
    );
  }

  Future<bool> lowerHand(String guildId, String channelId) {
    return _self(
      'lower',
      guildId,
      VoiceStateUpdateSelfRequest(
        channelId: channelId,
        requestToSpeakTimestamp: const JsonNullable<DateTime>.of(null),
      ),
      moveRole: StageRole.audience,
      expectedRole: StageRole.audience,
    );
  }

  Future<bool> acceptSpeakerInvite(String guildId, String channelId) {
    return _self(
      'accept',
      guildId,
      VoiceStateUpdateSelfRequest(
        channelId: channelId,
        suppress: false,
        requestToSpeakTimestamp: const JsonNullable<DateTime>.of(null),
      ),
      moveRole: StageRole.speaker,
      expectedRole: StageRole.speaker,
    );
  }

  Future<bool> declineSpeakerInvite(String guildId, String channelId) {
    return _self(
      'decline',
      guildId,
      VoiceStateUpdateSelfRequest(
        channelId: channelId,
        suppress: true,
        requestToSpeakTimestamp: const JsonNullable<DateTime>.of(null),
      ),
      moveRole: StageRole.audience,
      expectedRole: StageRole.audience,
    );
  }

  Future<bool> moveSelfToAudience(
    String guildId,
    String channelId, {
    required String screenShareNotificationText,
  }) {
    final VoiceSession session = _container.read(voiceSessionProvider.notifier);
    return run(
      'demote-self',
      () async {
        await session.stopSelfMedia(
          screenShareNotificationText: screenShareNotificationText,
        );
        await _patchSelf(
          guildId,
          VoiceStateUpdateSelfRequest(channelId: channelId, suppress: true),
        );
      },
      expectedRole: StageRole.audience,
      move: _ownMove(guildId, channelId, StageRole.audience),
    );
  }

  Future<bool> speakOnStageOnceJoined(String guildId, String channelId) async {
    final Completer<VoiceState> joined = Completer<VoiceState>();
    final ProviderSubscription<VoiceState?> subscription = _container
        .listen<VoiceState?>(activeSelfVoiceStateProvider, (
          VoiceState? previous,
          VoiceState? next,
        ) {
          if (next != null &&
              next.channelId == channelId &&
              !joined.isCompleted) {
            joined.complete(next);
          }
        }, fireImmediately: true);
    try {
      final VoiceState self = await joined.future.timeout(_kJoinWait);
      if (isStageSpeakerState(self)) {
        return true;
      }
    } on TimeoutException {
      return false;
    } finally {
      subscription.close();
    }
    return await speakOnStage(guildId, channelId);
  }

  Future<bool> speakOnStage(String guildId, String channelId) {
    return _self(
      'promote-self',
      guildId,
      VoiceStateUpdateSelfRequest(channelId: channelId, suppress: false),
      moveRole: StageRole.speaker,
      expectedRole: StageRole.speaker,
    );
  }

  Future<bool> bringToStage(
    String guildId,
    String channelId,
    String userId, {
    bool bot = false,
  }) {
    return run(
      'invite',
      () => _patchMember(
        guildId,
        userId,
        VoiceStateUpdateUserRequest(channelId: channelId, suppress: false),
      ),
      move: _memberMove(
        guildId,
        channelId,
        userId,
        bot ? StageRole.speaker : StageRole.invited,
      ),
    );
  }

  Future<bool> moveToAudience(String guildId, String channelId, String userId) {
    return run(
      'demote',
      () => _patchMember(
        guildId,
        userId,
        VoiceStateUpdateUserRequest(channelId: channelId, suppress: true),
      ),
      move: _memberMove(guildId, channelId, userId, StageRole.audience),
    );
  }
}
