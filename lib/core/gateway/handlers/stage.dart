import 'dart:async';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/context.dart';
import 'package:fluxer_app/core/gateway/stage_channel_index.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/gateway.dart';

class StageHandler {
  StageHandler(this._ctx);

  final HandlerContext _ctx;

  GatewayEventHandler get _gateway => _ctx.gateway;

  VoiceState storedStageVoiceState(VoiceState voiceState) {
    final StageChannelIndex? index = _gateway.stageChannelIndex;
    if (index == null) {
      return voiceState;
    }
    return index.storedVoiceState(voiceState, _ctx.selfUserId) ??
        voiceState.withChannelId(null);
  }

  Future<void> cacheStageAudienceUsers(
    StageAudienceListUpdateEvent event,
  ) async {
    final Map<String, GatewayStageAudienceRow> rows =
        <String, GatewayStageAudienceRow>{};
    for (final GatewayStageAudienceOp op in event.ops) {
      switch (op) {
        case GatewayStageAudienceSyncOp():
          for (final GatewayStageAudienceRow row in op.items) {
            if (row.user.username != null) {
              rows[row.userId] = row;
            }
          }
      }
    }
    if (rows.isEmpty) {
      return;
    }
    final Set<String> known = <String>{
      for (final db.User user in await _gateway.database.userDao.getUsersByIds(
        rows.keys.toList(),
      ))
        user.id,
    };
    final List<db.UsersCompanion> missing = <db.UsersCompanion>[
      for (final GatewayStageAudienceRow row in rows.values)
        if (!known.contains(row.userId))
          db.UsersCompanion.insert(
            id: row.userId,
            username: row.user.username!,
            discriminator: Value(row.user.discriminator ?? '0'),
            globalName: Value(row.user.globalName),
            avatar: Value(row.user.avatar),
            avatarColor: Value(row.user.avatarColor),
            bot: Value(row.user.bot),
            memberSince: Value(dateTimeFromUserSnowflakeOrNull(row.userId)),
          ),
    ];
    await _gateway.database.userDao.insertMissingUsers(missing);
  }

  void handleStageVoiceStatesSync(StageVoiceStatesSyncEvent event) {
    final String? selfUserId = _ctx.selfUserId;
    final List<VoiceState> synced = <VoiceState>[
      for (final VoiceState voiceState in event.voiceStates)
        if (voiceState.connectionId != null &&
            voiceState.userId != selfUserId &&
            voiceState.channelId == event.channelId)
          voiceState.withGuildId(voiceState.guildId ?? event.guildId),
    ];
    _ctx.emit(
      () => _gateway.onStageVoiceStatesSync?.call(
        event.guildId,
        event.channelId,
        synced,
      ),
    );
  }
}
