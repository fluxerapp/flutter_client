import 'package:flutter/foundation.dart';

@immutable
class StageInstance {
  const StageInstance({
    required this.id,
    required this.guildId,
    required this.channelId,
    required this.topic,
  });

  final String id;
  final String guildId;
  final String channelId;
  final String topic;

  @override
  bool operator ==(Object other) =>
      other is StageInstance &&
      other.id == id &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.topic == topic;

  @override
  int get hashCode => Object.hash(id, guildId, channelId, topic);
}
