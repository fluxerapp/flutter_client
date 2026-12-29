import 'package:flutter/foundation.dart';
import 'package:fluxer_dart/export.dart';

const String kDefaultSoundsGuildId = '0';
const int kSoundNameMinLength = 2;
const int kSoundNameMaxLength = 32;
const int kSoundMaxBytes = 512 * 1024;
const Duration kSoundMaxDuration = Duration(milliseconds: 5200);
const Duration kSoundMinDuration = Duration(milliseconds: 100);
const Duration kSoundSendInterval = Duration(seconds: 2);

@immutable
class SoundboardSound {
  const SoundboardSound({
    required this.id,
    required this.name,
    this.volume = 1,
    this.emojiId,
    this.emojiName,
    this.guildId,
    this.available = true,
    this.userId,
    this.userName,
  });

  factory SoundboardSound.fromResponse(
    SoundboardSoundResponse response, {
    String? guildId,
  }) => SoundboardSound(
    id: response.soundId,
    name: response.name,
    volume: response.volume.toDouble(),
    emojiId: response.emojiId,
    emojiName: response.emojiName,
    guildId: response.guildId ?? guildId,
    available: response.available,
    userId: response.userId ?? response.user?.id,
    userName: response.user?.username,
  );

  final String id;
  final String name;
  final double volume;
  final String? emojiId;
  final String? emojiName;
  final String? guildId;
  final bool available;
  final String? userId;
  final String? userName;

  bool get hasEmoji => emojiId != null || emojiName != null;

  @override
  bool operator ==(Object other) =>
      other is SoundboardSound &&
      other.id == id &&
      other.name == name &&
      other.volume == volume &&
      other.emojiId == emojiId &&
      other.emojiName == emojiName &&
      other.guildId == guildId &&
      other.available == available &&
      other.userId == userId &&
      other.userName == userName;

  @override
  int get hashCode => Object.hash(
    id,
    name,
    volume,
    emojiId,
    emojiName,
    guildId,
    available,
    userId,
    userName,
  );
}
