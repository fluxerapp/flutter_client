import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String? channelKindSemanticWord(FluxerLocalizations l10n, ChannelType type) =>
    switch (type) {
      ChannelType.guildText => l10n.channelA11yTextKind,
      ChannelType.guildVoice => l10n.channelA11yVoiceKind,
      ChannelType.guildStageVoice => l10n.channelA11yStageKind,
      ChannelType.guildAnnouncement => l10n.channelA11yAnnouncementKind,
      ChannelType.guildForum => l10n.channelA11yForumKind,
      ChannelType.guildMedia => l10n.channelA11yMediaKind,
      ChannelType.guildLink => l10n.channelA11yLinkKind,
      ChannelType.announcementThread ||
      ChannelType.publicThread => l10n.channelA11yThreadKind,
      ChannelType.privateThread => l10n.channelA11yPrivateThreadKind,
      _ => null,
    };

List<String> channelAccessSemanticWords(
  FluxerLocalizations l10n, {
  required ChannelIconAccessOverlay overlay,
  bool e2eeEncrypted = false,
}) => <String>[
  switch (overlay) {
    ChannelIconAccessOverlay.nsfw => l10n.channelA11yAgeRestricted,
    ChannelIconAccessOverlay.lock => l10n.channelA11yPrivate,
    ChannelIconAccessOverlay.noConnect => l10n.channelA11yCannotConnect,
    ChannelIconAccessOverlay.none => '',
  },
  if (e2eeEncrypted) l10n.channelA11yEncrypted,
].where((String word) => word.isNotEmpty).toList();

String? voiceOccupancySemanticWord(
  FluxerLocalizations l10n, {
  required int count,
  int? limit,
}) {
  if (count <= 0) {
    return null;
  }
  if (limit != null && limit > 0) {
    return l10n.channelA11yVoiceCountWithLimit(count, limit);
  }
  return l10n.channelA11yVoiceCount(count);
}
