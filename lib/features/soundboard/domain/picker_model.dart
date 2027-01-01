import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';

enum SoundSendBlock { permission, voice }

@immutable
class SoundPickerEntry {
  const SoundPickerEntry({
    required this.sound,
    required this.playable,
    required this.coolingDown,
  });

  final SoundboardSound sound;
  final bool playable;
  final bool coolingDown;

  bool get sendable => playable && !coolingDown;
}

@immutable
class SoundPickerSection {
  const SoundPickerSection({required this.guildId, required this.entries});

  final String? guildId;
  final List<SoundPickerEntry> entries;
}

@immutable
class SoundPickerModel {
  const SoundPickerModel({required this.sections, this.sendBlock});

  final List<SoundPickerSection> sections;
  final SoundSendBlock? sendBlock;

  SoundPickerModel search(String query) {
    final String needle = query.trim();
    if (needle.isEmpty) {
      return this;
    }
    final String lower = needle.toLowerCase();
    return SoundPickerModel(
      sendBlock: sendBlock,
      sections: <SoundPickerSection>[
        for (final SoundPickerSection section in sections)
          if (section.entries
                  .where(
                    (SoundPickerEntry entry) =>
                        entry.sound.name.toLowerCase().contains(lower) ||
                        entry.sound.emojiName == needle,
                  )
                  .toList()
              case final List<SoundPickerEntry> found when found.isNotEmpty)
            SoundPickerSection(guildId: section.guildId, entries: found),
      ],
    );
  }
}

List<String> visibleSoundGuilds({
  required String? channelGuildId,
  required List<String> memberGuildIds,
  required bool hasGlobalExpressions,
}) => <String>[
  ?channelGuildId,
  if (hasGlobalExpressions)
    for (final String guildId in memberGuildIds)
      if (guildId != channelGuildId) guildId,
];

SoundPickerModel buildSoundPickerModel({
  required String? channelGuildId,
  required List<String> visibleGuildIds,
  required List<SoundboardSound> Function(String guildId) guildSounds,
  required List<SoundboardSound> defaultSounds,
  required bool canUseSoundboard,
  required bool canUseExternalSounds,
  required bool voiceBlocked,
  required bool coolingDown,
}) {
  final SoundSendBlock? sendBlock = !canUseSoundboard
      ? SoundSendBlock.permission
      : voiceBlocked
      ? SoundSendBlock.voice
      : null;

  SoundPickerSection section(
    String? guildId,
    List<SoundboardSound> sounds, {
    required bool allowed,
  }) => SoundPickerSection(
    guildId: guildId,
    entries: <SoundPickerEntry>[
      for (final SoundboardSound sound in sounds)
        SoundPickerEntry(
          sound: sound,
          playable: sendBlock == null && allowed && sound.available,
          coolingDown: sendBlock == null && coolingDown,
        ),
    ],
  );

  return SoundPickerModel(
    sendBlock: sendBlock,
    sections:
        <SoundPickerSection>[
              for (final String guildId in visibleGuildIds)
                section(
                  guildId,
                  guildSounds(guildId),
                  allowed:
                      guildId == channelGuildId ||
                      channelGuildId == null ||
                      canUseExternalSounds,
                ),
              section(null, defaultSounds, allowed: true),
            ]
            .where((SoundPickerSection section) => section.entries.isNotEmpty)
            .toList(),
  );
}
