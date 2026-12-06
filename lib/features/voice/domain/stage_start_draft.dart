import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_held_listeners.dart';

@immutable
class StageStartDraft {
  const StageStartDraft({
    this.channelId,
    this.ownsConnection = false,
    this.confirming = false,
    this.revealed = false,
    this.heldListeners,
    this.heldSelfMute = false,
  });

  static const StageStartDraft idle = StageStartDraft();

  final String? channelId;
  final bool ownsConnection;
  final bool confirming;
  final bool revealed;
  final StageHeldListeners? heldListeners;
  final bool heldSelfMute;

  bool isDrafting(String? channelId) =>
      channelId != null && this.channelId == channelId;

  bool hidesStage(String? channelId) => !revealed && isDrafting(channelId);

  bool hidesConnection(String? channelId) =>
      ownsConnection && !revealed && isDrafting(channelId);

  bool get silencesVoice => ownsConnection;

  int listeners(String channelId, int count) {
    final StageHeldListeners? held = heldListeners;
    return held != null && held.channelId == channelId ? held.count : count;
  }

  @override
  bool operator ==(Object other) =>
      other is StageStartDraft &&
      other.channelId == channelId &&
      other.ownsConnection == ownsConnection &&
      other.confirming == confirming &&
      other.revealed == revealed &&
      other.heldListeners == heldListeners &&
      other.heldSelfMute == heldSelfMute;

  @override
  int get hashCode => Object.hash(
    channelId,
    ownsConnection,
    confirming,
    revealed,
    heldListeners,
    heldSelfMute,
  );
}
