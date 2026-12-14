import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/handlers/channels.dart';
import 'package:fluxer_app/core/gateway/handlers/guilds.dart';
import 'package:fluxer_app/core/gateway/handlers/members.dart';
import 'package:fluxer_app/core/gateway/handlers/messages.dart';
import 'package:fluxer_app/core/gateway/handlers/reactions.dart';
import 'package:fluxer_app/core/gateway/handlers/read_state.dart';
import 'package:fluxer_app/core/gateway/handlers/ready.dart';
import 'package:fluxer_app/core/gateway/handlers/stage.dart';
import 'package:fluxer_app/core/gateway/handlers/user.dart';
import 'package:fluxer_app/core/gateway/presence_update_batcher.dart';
import 'package:fluxer_app/core/talker.dart';

void logGatewayDebug(void Function() log) {
  assert(() {
    log();
    return true;
  }(), 'gateway debug logging');
}

class HandlerContext {
  HandlerContext(this.gateway);

  final GatewayEventHandler gateway;

  late final PresenceUpdateBatcher presenceUpdateBatcher =
      PresenceUpdateBatcher(
        database: gateway.database,
        currentUserId: gateway.currentUserId,
      );

  String? sessionUserId;

  String? lastReadyUserId;

  bool hasCommittedReady = false;

  bool disposed = false;

  final Map<String, int> guildAvailabilityGenerations = <String, int>{};

  String? get selfUserId => sessionUserId ?? gateway.currentUserId;

  void emit(void Function()? callback) {
    if (disposed) {
      return;
    }
    try {
      callback?.call();
    } on Object catch (error, stackTrace) {
      talker.error('[Gateway] Event listener failed', error, stackTrace);
    }
  }

  late final ReadyHandler ready = ReadyHandler(this);
  late final UserHandler user = UserHandler(this);
  late final MessageHandler messages = MessageHandler(this);
  late final ReadStateHandler readState = ReadStateHandler(this);
  late final MemberHandler members = MemberHandler(this);
  late final ChannelHandler channels = ChannelHandler(this);
  late final GuildHandler guilds = GuildHandler(this);
  late final ReactionHandler reactions = ReactionHandler(this);
  late final StageHandler stage = StageHandler(this);
}
