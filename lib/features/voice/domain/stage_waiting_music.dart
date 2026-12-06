import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';

@immutable
class StageWaitingMusic {
  const StageWaitingMusic({
    this.autoOn = false,
    this.choice,
    this.connection,
    this.blocked,
  });

  final bool autoOn;
  final bool? choice;
  final String? connection;
  final StageMusicBlock? blocked;

  bool get on => choice ?? autoOn;

  bool get audible => connection != null && on && blocked == null;

  @override
  bool operator ==(Object other) =>
      other is StageWaitingMusic &&
      other.autoOn == autoOn &&
      other.choice == choice &&
      other.connection == connection &&
      other.blocked == blocked;

  @override
  int get hashCode => Object.hash(autoOn, choice, connection, blocked);
}
