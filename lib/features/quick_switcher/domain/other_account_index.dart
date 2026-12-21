import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_sources.dart';

class QuickSwitcherOtherAccountIndex {
  const QuickSwitcherOtherAccountIndex({
    required this.account,
    required this.sets,
    required this.sources,
  });

  final StoredAccount account;
  final QuickSwitcherCandidateSets sets;
  final DestinationSearchSources sources;
}
