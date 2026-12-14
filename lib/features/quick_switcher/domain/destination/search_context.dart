import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_sources.dart';

class DestinationSearchContext {
  const DestinationSearchContext({
    required this.sets,
    required this.sources,
    this.confusables = const <String, String>{},
    this.currentUserId,
    this.currentGuildId,
  });

  final QuickSwitcherCandidateSets sets;
  final DestinationSearchSources sources;
  final Map<String, String> confusables;
  final String? currentUserId;
  final String? currentGuildId;

  Set<String> get userBlacklist => <String>{?currentUserId};

  Set<String> get guildBlacklist => <String>{?currentGuildId};
}
