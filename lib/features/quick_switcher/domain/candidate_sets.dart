import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';

class QuickSwitcherCandidateSets {
  QuickSwitcherCandidateSets({
    required this.users,
    required this.groupDms,
    required this.textChannels,
    required this.voiceChannels,
    required this.guilds,
    required this.virtualGuilds,
    required this.settings,
    this.threads = const <QuickSwitcherChannelCandidate>[],
    this.guildMemberIds = const <String>{},
  });

  late final Map<String, QuickSwitcherChannelCandidate> channelById =
      <String, QuickSwitcherChannelCandidate>{
        for (final QuickSwitcherChannelCandidate candidate
            in <QuickSwitcherChannelCandidate>[
              ...textChannels,
              ...threads,
              ...voiceChannels,
            ])
          candidate.channelId: candidate,
      };

  late final Map<String, QuickSwitcherUserCandidate> userById =
      <String, QuickSwitcherUserCandidate>{
        for (final QuickSwitcherUserCandidate candidate in users)
          candidate.userId: candidate,
      };

  late final Map<String, QuickSwitcherUserCandidate> userByChannelId =
      <String, QuickSwitcherUserCandidate>{
        for (final QuickSwitcherUserCandidate candidate in users)
          if (candidate.dmChannelId != null) candidate.dmChannelId!: candidate,
      };

  late final Map<String, QuickSwitcherGroupDmCandidate> groupDmByChannelId =
      <String, QuickSwitcherGroupDmCandidate>{
        for (final QuickSwitcherGroupDmCandidate candidate in groupDms)
          candidate.channelId: candidate,
      };

  late final Map<String, QuickSwitcherGuildCandidate> guildById =
      <String, QuickSwitcherGuildCandidate>{
        for (final QuickSwitcherGuildCandidate candidate in guilds)
          candidate.guild.id: candidate,
      };

  final List<QuickSwitcherUserCandidate> users;
  final List<QuickSwitcherGroupDmCandidate> groupDms;
  final List<QuickSwitcherChannelCandidate> textChannels;
  final List<QuickSwitcherChannelCandidate> threads;
  final List<QuickSwitcherChannelCandidate> voiceChannels;
  final List<QuickSwitcherGuildCandidate> guilds;
  final List<QuickSwitcherVirtualGuildCandidate> virtualGuilds;
  final List<QuickSwitcherSettingsCandidate> settings;
  final Set<String> guildMemberIds;
}
