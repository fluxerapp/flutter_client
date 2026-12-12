import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';

@immutable
class StageWaitingMusic {
  const StageWaitingMusic({this.choice, this.connection, this.blocked});

  final bool? choice;
  final String? connection;
  final StageMusicBlock? blocked;

  bool get on => choice ?? true;

  bool get audible => connection != null && on && blocked == null;

  @override
  bool operator ==(Object other) =>
      other is StageWaitingMusic &&
      other.choice == choice &&
      other.connection == connection &&
      other.blocked == blocked;

  @override
  int get hashCode => Object.hash(choice, connection, blocked);
}
