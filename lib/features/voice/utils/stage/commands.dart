import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_moderation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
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

Future<void> showStageActionFailedDialog(Object error) async {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  await showErrorDialog(
    context,
    title: l10n.stageActionFailedTitle,
    body: resolveStageErrorMessage(l10n, ApiException.from(error).code),
  );
}

Future<bool> _runStageAction(
  String action,
  Future<void> Function() request,
) async {
  try {
    await request();
    return true;
  } on Object catch (error, stackTrace) {
    talker.warning('[Stage] $action failed: $error', error, stackTrace);
    await showStageActionFailedDialog(error);
    return false;
  }
}

class StageCommands {
  StageCommands(this._ref);

  final WidgetRef _ref;

  FluxerClient get _client => _ref.read(fluxerClientProvider);

  StageChannels get _stageChannels =>
      _ref.read(stageChannelsProvider(readAccountUserId(_ref)).notifier);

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

  Future<void> endStage(String channelId, {required bool disconnectAll}) {
    return _client.channels.deleteStageInstance(
      channelId: channelId,
      disconnectAll: disconnectAll ? 'true' : 'false',
    );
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

  Future<bool> requestToSpeak(String guildId, String channelId) {
    return _runStageAction(
      'raise',
      () => _patchSelf(
        guildId,
        VoiceStateUpdateSelfRequest(
          channelId: channelId,
          requestToSpeakTimestamp: JsonNullable<DateTime>.of(
            DateTime.now().toUtc(),
          ),
        ),
      ),
    );
  }

  Future<bool> cancelRequestToSpeak(String guildId, String channelId) {
    return _runStageAction(
      'lower',
      () => _patchSelf(
        guildId,
        VoiceStateUpdateSelfRequest(
          channelId: channelId,
          requestToSpeakTimestamp: const JsonNullable<DateTime>.of(null),
        ),
      ),
    );
  }

  Future<bool> acceptSpeakerInvite(String guildId, String channelId) {
    return _runStageAction(
      'accept',
      () => _patchSelf(
        guildId,
        VoiceStateUpdateSelfRequest(
          channelId: channelId,
          requestToSpeakTimestamp: const JsonNullable<DateTime>.of(null),
        ),
      ),
    );
  }

  Future<bool> declineSpeakerInvite(String guildId, String channelId) {
    return _runStageAction(
      'decline',
      () => _patchSelf(
        guildId,
        VoiceStateUpdateSelfRequest(channelId: channelId, suppress: true),
      ),
    );
  }

  Future<bool> moveSelfToAudience(String guildId, String channelId) {
    return _runStageAction(
      'demote-self',
      () => _patchSelf(
        guildId,
        VoiceStateUpdateSelfRequest(channelId: channelId, suppress: true),
      ),
    );
  }

  Future<bool> becomeSpeaker(String guildId, String channelId) {
    return _runStageAction(
      'promote-self',
      () => _patchSelf(
        guildId,
        VoiceStateUpdateSelfRequest(channelId: channelId, suppress: false),
      ),
    );
  }

  Future<bool> inviteToSpeak(String guildId, String channelId, String userId) {
    return _runStageAction(
      'invite',
      () => _patchMember(
        guildId,
        userId,
        VoiceStateUpdateUserRequest(channelId: channelId, suppress: false),
      ),
    );
  }

  Future<bool> moveToAudience(String guildId, String channelId, String userId) {
    return _runStageAction(
      'demote',
      () => _patchMember(
        guildId,
        userId,
        VoiceStateUpdateUserRequest(channelId: channelId, suppress: true),
      ),
    );
  }

  Future<bool> removeFromStage(String guildId, String userId) {
    return _runStageAction(
      'remove',
      () => _ref
          .read(fluxerDioProvider)
          .patch<void>(
            '/guilds/$guildId/members/$userId',
            data: buildDisconnectVoiceParticipantBody(),
          ),
    );
  }
}
