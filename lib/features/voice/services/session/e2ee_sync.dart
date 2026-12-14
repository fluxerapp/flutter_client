import 'dart:async';

import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/utils/connection/e2ee_runtime_sync.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class E2eeSync {
  E2eeSync(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  ChannelE2eeStatus? lastLoggedE2eeChannelStatus;

  bool? lastSyncedE2eeEnabled;

  Room? lastSyncedE2eeRoom;

  bool _guildHasVoiceE2ee(String? guildId) {
    if (guildId == null) {
      return true;
    }
    return ref
        .read(guildListViewModelProvider)
        .guilds
        .any((g) => g.id == guildId && g.hasVoiceE2ee);
  }

  void logVoiceE2eeSnapshot(
    String reason, {
    Room? room,
    String? channelId,
    String? guildId,
  }) {
    final Room? activeRoom = room ?? state.liveKitRoom;
    final String? resolvedChannelId = channelId ?? state.channelId;
    final String? resolvedGuildId = guildId ?? state.guildId;
    final bool hasServerKey =
        state.e2eeKey != null && state.e2eeKey!.isNotEmpty;
    final bool liveKitManagerReady = activeRoom?.e2eeManager != null;
    ChannelE2eeStatus? channelStatus;
    if (resolvedChannelId != null) {
      channelStatus = computeChannelE2eeStatus(
        voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
        guildId: resolvedGuildId,
        channelId: resolvedChannelId,
        guildHasVoiceE2ee: _guildHasVoiceE2ee(resolvedGuildId),
      );
    }
    talker.info(
      '[Voice][E2EE] $reason | '
      'serverKey=$hasServerKey '
      'liveKitManager=$liveKitManagerReady '
      'channelStatus=${channelStatus?.name ?? 'n/a'} '
      'connected=${state.isConnected} '
      'channelId=$resolvedChannelId',
    );
  }

  void syncE2eeFromVoiceStates() {
    if (!state.isConnected || state.channelId == null) {
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    final String channelId = state.channelId!;
    final String? guildId = state.guildId;
    final ChannelE2eeStatus status = computeChannelE2eeStatus(
      voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
      guildId: guildId,
      channelId: channelId,
      guildHasVoiceE2ee: _guildHasVoiceE2ee(guildId),
    );
    if (lastLoggedE2eeChannelStatus != status) {
      lastLoggedE2eeChannelStatus = status;
      switch (status) {
        case ChannelE2eeStatus.encrypted:
          talker.info(
            '[Voice][E2EE] Channel is fully E2EE-capable; '
            'ensuring LiveKit encryption stays on.',
          );
        case ChannelE2eeStatus.broken:
          talker.warning(
            '[Voice][E2EE] Mixed E2EE capability in channel; '
            'falling back to plaintext for interop.',
          );
        case ChannelE2eeStatus.none:
          talker.debug('[Voice][E2EE] Channel has no active E2EE mix.');
      }
    }
    final bool? desired = desiredRuntimeE2eeEnabled(
      status: status,
      hasE2eeKey: state.e2eeKey != null && state.e2eeKey!.isNotEmpty,
      guildHasVoiceE2ee: _guildHasVoiceE2ee(guildId),
    );
    if (desired == null) {
      return;
    }
    if (identical(lastSyncedE2eeRoom, room) &&
        lastSyncedE2eeEnabled == desired) {
      return;
    }
    lastSyncedE2eeRoom = room;
    lastSyncedE2eeEnabled = desired;
    if (desired) {
      unawaited(
        room
            .setE2EEEnabled(true)
            .then((_) {
              talker.info(
                '[Voice][E2EE] LiveKit encryption enabled (runtime sync).',
              );
            })
            .catchError((Object error) {
              lastSyncedE2eeEnabled = null;
              talker.warning(
                '[Voice][E2EE] Failed to enable LiveKit E2EE: $error',
              );
            }),
      );
    } else {
      unawaited(
        room
            .setE2EEEnabled(false)
            .then((_) {
              talker.info(
                '[Voice][E2EE] LiveKit encryption disabled (runtime sync).',
              );
            })
            .catchError((Object error) {
              lastSyncedE2eeEnabled = null;
              talker.warning(
                '[Voice][E2EE] Failed to disable LiveKit E2EE: $error',
              );
            }),
      );
    }
  }
}
