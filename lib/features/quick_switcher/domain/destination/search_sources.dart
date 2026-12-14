import 'package:fluxer_app/features/quick_switcher/domain/destination/channel_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/group_dm_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/guild_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_weights.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/user_candidate.dart';

class DestinationSearchSources {
  const DestinationSearchSources({
    this.users = const <DestinationUserCandidate>[],
    this.groupDms = const <DestinationGroupDmCandidate>[],
    this.channels = const <DestinationChannelCandidate>[],
    this.guilds = const <DestinationGuildCandidate>[],
    this.weights = const DestinationSearchWeights(),
  });

  final List<DestinationUserCandidate> users;
  final List<DestinationGroupDmCandidate> groupDms;
  final List<DestinationChannelCandidate> channels;
  final List<DestinationGuildCandidate> guilds;
  final DestinationSearchWeights weights;
}
